#!/bin/sh
# Copyright (C) 2026 Junjun Zhang <dev@tailcoop.uk>
# SPDX-License-Identifier: Apache-2.0
# TailCoop generic rpc proxy: the software center page calls it once per command to hand one
# rpc to the daemon's CLI.
# Invoked by the router's /_api/: $1 request id, $2 rpc command, $3 base64(JSON argument, optional),
# $4 the language of the page (optional): "en" is English, anything else is Chinese.
#
# Why the argument is base64: httpdb splices the script name and params into one command line
# that /bin/sh executes, so an argument holding quotes, spaces or $ is torn apart by the shell
# (sign-in passes an email address, a token, a code). The page encodes the whole JSON as
# base64url (A-Z a-z 0-9 - _ only); the padding is restored here and it is decoded.
#
# The commands are a whitelist: the page's buttons only use these; any other name is rejected
# here instead of being passed to the CLI as is.
TC=${TAILCOOP_BIN:-/jffs/tailcoop/tailcoop}
START=${TAILCOOP_START:-/jffs/tailcoop/start.sh}

# The software center's httpdb wraps a reply as {"result": "%s"} verbatim, so what is handed
# back must be "the content of a JSON string": backslashes and quotes are escaped first, and
# the page parses it.
json_str() {
	printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}
respond() {
	if [ -n "$1" ]; then
		curl -s -m 10 -X POST -d "$2" "http://127.0.0.1:3030/_resp/$1" >/dev/null 2>&1
	else
		echo "{\"result\": \"$2\"}" # manual debugging over SSH: print what the page would receive
	fi
}
b64d() {
	b=$(printf '%s' "$1" | sed 's/-/+/g; s/_/\//g')
	case $((${#b} % 4)) in
	2) b="$b==" ;;
	3) b="$b=" ;;
	esac
	printf '%s' "$b" | base64 -d 2>/dev/null
}

CMD=$2
# The language of the page ($4): the daemon is told the same one inside the rpc argument (the page puts
# it there) and words its answer in it; what this script says on its own behalf follows $4, so that an
# English page never shows one of these failures in Chinese.
case "$4" in
en)
	BUSY='{"ok":false,"error":"The backend is busy, please try again shortly"}'
	NOANSWER='{"ok":false,"error":"The backend did not answer and was stopped, please try again later"}'
	CRASHED='{"ok":false,"error":"The action failed: the backend could not run (possibly out of memory), please try again later"}'
	NOTINSTALLED='{"ok":false,"error":"The program is not installed"}'
	UNKNOWN='{"ok":false,"error":"Unknown action"}'
	;;
*)
	BUSY='{"ok":false,"error":"后台正忙，请稍后再试"}'
	NOANSWER='{"ok":false,"error":"后台程序没有响应，已中止，请稍后重试"}'
	CRASHED='{"ok":false,"error":"操作失败：后台程序没能运行（可能是内存不足），请稍后重试"}'
	NOTINSTALLED='{"ok":false,"error":"程序未安装"}'
	UNKNOWN='{"ok":false,"error":"未知操作"}'
	;;
esac
# Only one tailcoop command runs at a time. On a small-memory Merlin router (RT-AX58U: 512 MB,
# the kernel forbids memory overcommit) one rpc process takes about 40 MB; two at once and one
# of them runs out of memory, printing nothing before it exits.
# mkdir is atomic; when the holder is gone (killed, left behind by a power loss) the lock is
# removed and the wait goes on.
LOCK=${TAILCOOP_LOCK_DIR:-/var/run/tailcoop/ksp.lock}
mkdir -p "${LOCK%/*}" 2>/dev/null
lock() {
	[ -d "${LOCK%/*}" ] && [ -w "${LOCK%/*}" ] || return 2 # no room for the lock on this machine: do not wait
	n=0
	while ! mkdir "$LOCK" 2>/dev/null; do
		p=$(cat "$LOCK/pid" 2>/dev/null)
		if [ -n "$p" ] && ! kill -0 "$p" 2>/dev/null && [ ! -d "/proc/$p" ]; then rm -rf "$LOCK"; continue; fi
		n=$((n + 1))
		if [ $n -ge 40 ]; then return 1; fi
		if usleep 250000 2>/dev/null; then :; else sleep 1; n=$((n + 3)); fi # no usleep: 1-second steps, still about 10 seconds at most
	done
	echo $$ >"$LOCK/pid"
}
unlock() { rm -rf "$LOCK"; }

# A CLI call has a time limit as well. The firmware has no `timeout` applet, and a process can
# hang for good: seen on a router - nvram show, which the CLI runs when it starts, got no
# answer once. Without a limit that one call would hold the lock forever, and every later one
# would answer that the backend is busy. The limit is above the page's own request timeout, so
# a slow answer still reaches the page. TAILCOOP_LIMIT is for the test bench.
LIMIT=${TAILCOOP_LIMIT:-60}
WORK=/tmp/tailcoop-rpc.$$
# One step of the waits below: a quarter of a second where usleep exists (the router) or sleep
# takes fractions (the test bench); else a second, which the caller counts as four.
pause() {
	usleep 250000 2>/dev/null && return 0
	sleep 0.25 2>/dev/null && return 0
	sleep 1
	return 1
}
# run_limited <seconds> <command...>: the output goes to $WORK/out (in a pipe the command would
# block once nobody reads). Returns the command's status, or 124 when it was still running at
# the limit and was stopped, together with what it had started.
run_limited() {
	limit=$1
	shift
	"$@" >"$WORK/out" 2>/dev/null &
	p=$!
	n=0
	while kill -0 "$p" 2>/dev/null && ! grep -q ") Z " "/proc/$p/stat" 2>/dev/null && [ $n -lt $((limit * 4)) ]; do
		pause || n=$((n + 3))
		n=$((n + 1))
	done
	if kill -0 "$p" 2>/dev/null && ! grep -q ") Z " "/proc/$p/stat" 2>/dev/null; then
		for d in /proc/[0-9]*; do # what the command started goes first, then the command
			[ "$(awk '{print $4}' "$d/stat" 2>/dev/null)" = "$p" ] && kill "${d#/proc/}" 2>/dev/null
		done
		kill "$p" 2>/dev/null
		wait "$p" 2>/dev/null
		return 124
	fi
	wait "$p"
}
# Run one CLI command under the lock and the time limit; when the lock cannot be had (about 10
# seconds) answer that the backend is busy. The answer ends up in OUT: the CLI's, or one that
# says why there is none (CRASHED: the CLI printed nothing, which is what running out of memory
# looks like on a router with little of it).
ask() {
	OUT=""
	mkdir -p "$WORK" 2>/dev/null
	lock
	case $? in
	0)
		run_limited "$LIMIT" "$@"
		r=$?
		unlock
		;;
	2) run_limited "$LIMIT" "$@"; r=$? ;; # no room for the lock on this machine: run all the same
	*) OUT=$BUSY; return 0 ;;
	esac
	[ "$r" = 124 ] && OUT=$NOANSWER
	[ -n "$OUT" ] || OUT=$(tr -d '\n' <"$WORK/out" 2>/dev/null)
	[ -n "$OUT" ] || OUT=$CRASHED
	rm -rf "$WORK"
}
case "$CMD" in
status | regions | region | up | down | usage | redeem | pay | logs | events | doctor | version | logout \
	| login-email-request | login-email-verify | login-device-start | login-device-poll | login-activate) ;;
start)
	# Start the service (without connecting). When the daemon is down this is the page's only
	# available button.
	lock
	HELD=$?
	mkdir -p "$WORK" 2>/dev/null
	run_limited 30 sh "$START"
	i=0
	while [ $i -lt 4 ]; do
		run_limited 5 "$TC" rpc version
		[ $? = 0 ] && break
		sleep 1
		i=$((i + 1))
	done
	rm -rf "$WORK"
	[ "$HELD" = 0 ] && unlock
	respond "$1" "$(json_str '{"ok":true}')"
	exit 0
	;;
*)
	respond "$1" "$(json_str "$UNKNOWN")"
	exit 0
	;;
esac

ARG=""
[ -n "$3" ] && ARG=$(b64d "$3" | tr -d '\r\n')
[ -n "$ARG" ] || ARG='{}'
OUT=""
if [ -x "$TC" ]; then
	ask "$TC" rpc "$CMD" "$ARG"
else
	OUT=$NOTINSTALLED
fi
respond "$1" "$(json_str "$OUT")"

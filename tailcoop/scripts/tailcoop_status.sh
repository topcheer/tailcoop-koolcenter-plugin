#!/bin/sh
# Copyright (C) 2026 Junjun Zhang <dev@tailcoop.uk>
# SPDX-License-Identifier: Apache-2.0
# TailCoop status: the software center page polls it, and it returns {status, console}.
# Invoked by the router's /_api/: $1 is the request id and $2 (optional) the language of the page
# ("en" / "zh-cn"); the result must be handed back in one HTTP reply.
# It only reads the local daemon (no Internet access), so it is safe to poll often.
# TAILCOOP_BIN / TAILCOOP_STATE_DIR point the script at another binary or state directory (the
# local test bench makes use of them); they are not set on a router.
TC=${TAILCOOP_BIN:-/jffs/tailcoop/tailcoop}
STATE=${TAILCOOP_STATE_DIR:-/jffs/tailcoop}
DBUS=$(which dbus 2>/dev/null)
[ -n "$DBUS" ] || DBUS=/usr/bin/dbus

# The language of the page ($2): "en" or "zh-cn" is handed to the daemon inside the rpc argument and it
# words its answer in it (the names of the exits, its errors); "en" also makes the failures reported
# here English, so that an English page never shows one of them in Chinese.
PAGE_LANG=$2
case "$PAGE_LANG" in
en)
	BUSY='{"ok":false,"error":"The backend is busy, please try again shortly"}'
	NOANSWER='{"ok":false,"error":"The backend did not answer and was stopped, please try again later"}'
	CRASHED='{"ok":false,"error":"The backend could not run (possibly out of memory), please try again later"}'
	NOTINSTALLED='{"ok":false,"error":"The program is not installed"}'
	;;
*)
	BUSY='{"ok":false,"error":"后台正忙，请稍后再试"}'
	NOANSWER='{"ok":false,"error":"后台程序没有响应，已中止，请稍后重试"}'
	CRASHED='{"ok":false,"error":"后台程序没能运行（可能是内存不足），请稍后重试"}'
	NOTINSTALLED='{"ok":false,"error":"程序未安装"}'
	;;
esac

# The software center's httpdb wraps a reply as {"result": "%s"} verbatim, so what is handed
# back must be "the content of a JSON string": backslashes and quotes are escaped first, and
# the page parses it.
json_str() {
	printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}
respond() {
	if [ -n "$1" ]; then
		curl -s -m 5 -X POST -d "$2" "http://127.0.0.1:3030/_resp/$1" >/dev/null 2>&1
	else
		echo "{\"result\": \"$2\"}" # manual debugging over SSH: print what the page would receive
	fi
}

# Only one tailcoop command runs at a time (on a small-memory Merlin router two rpc processes
# at once run out of memory); the how and why are in tailcoop_rpc.sh.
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

# A CLI call has a time limit as well: the firmware has no `timeout` applet, and a process can
# hang for good (seen on a router: nvram show, run when the CLI starts, got no answer once); a
# poll that never returns would hold the lock forever. The how and why are in tailcoop_rpc.sh.
LIMIT=${TAILCOOP_LIMIT:-60}
WORK=/tmp/tailcoop-status.$$
pause() {
	usleep 250000 2>/dev/null && return 0
	sleep 0.25 2>/dev/null && return 0
	sleep 1
	return 1
}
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
		for d in /proc/[0-9]*; do
			[ "$(awk '{print $4}' "$d/stat" 2>/dev/null)" = "$p" ] && kill "${d#/proc/}" 2>/dev/null
		done
		kill "$p" 2>/dev/null
		wait "$p" 2>/dev/null
		return 124
	fi
	wait "$p"
}
# One CLI command under the lock and the time limit; the answer ends up in OUT (the CLI's, or
# one that says why there is none: the backend is busy, it did not answer in time, or it printed
# nothing - which is what running out of memory looks like on a router with little of it).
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
	2) run_limited "$LIMIT" "$@"; r=$? ;;
	*) OUT=$BUSY; return 0 ;;
	esac
	[ "$r" = 124 ] && OUT=$NOANSWER
	[ -n "$OUT" ] || OUT=$(tr -d '\n' <"$WORK/out" 2>/dev/null)
	[ -n "$OUT" ] || OUT=$CRASHED
	rm -rf "$WORK"
}

# The rpc argument is the JSON text the CLI takes (the rpc proxy script decodes what the page sends it
# down to exactly this form before it hands it on). It carries the page's language only; without a
# known language the daemon is asked as before.
ARG=""
case "$PAGE_LANG" in
en | zh-cn) ARG="{\"lang\":\"$PAGE_LANG\"}" ;;
esac
S=""
if [ -x "$TC" ]; then
	if [ -n "$ARG" ]; then
		ask "$TC" rpc status "$ARG"
	else
		ask "$TC" rpc status
	fi
	S=$OUT
else
	S=$NOTINSTALLED
fi

# The software center's "enabled" mark: while the tunnel is on (connected, or set to connect at
# boot) the plugin must not be uninstalled outright.
# Only the top-level enabled counts (preceded by a comma); the web object has a field of the same name.
case "$S" in
*',"enabled":true'*) EN=1 ;;
*) EN=0 ;;
esac
[ "$($DBUS get tailcoop_enable 2>/dev/null)" = "$EN" ] || $DBUS set "tailcoop_enable=$EN"

# Console address (with the access key): given only while the daemon's web console really listens.
CONSOLE=""
case "$S" in
*'"web":{"enabled":true'*)
	KEY=""
	[ -f "$STATE/web_key" ] && KEY=$(tr -d '\n' <"$STATE/web_key")
	PORT=""
	# The "no such file" error comes from the shell's redirection, which the 2>/dev/null on
	# tr does not catch: read the file only when it exists.
	[ -f "$STATE/web_bound" ] && PORT=$(tr -d '\n' <"$STATE/web_bound")
	if [ -z "$PORT" ] && [ -f "$STATE/web_port" ]; then PORT=$(tr -d '\n' <"$STATE/web_port"); fi
	[ -n "$PORT" ] || PORT=7788
	IP=$(nvram get lan_ipaddr 2>/dev/null)
	[ -n "$IP" ] || IP=127.0.0.1
	CONSOLE="http://${IP}:${PORT}/?key=${KEY}"
	;;
esac

# The JSON is assembled with plain assignments first and handed to json_str afterwards: the
# nested form "escaped quotes inside double quotes inside $(...)" is not used, as old bash
# (3.2) misparses it (dropping leading characters).
PAYLOAD="{\"status\":$S,\"console\":\"$CONSOLE\"}"
respond "$1" "$(json_str "$PAYLOAD")"

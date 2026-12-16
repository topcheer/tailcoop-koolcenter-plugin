#!/bin/sh
# Copyright (C) 2026 Junjun Zhang <dev@tailcoop.uk>
# SPDX-License-Identifier: Apache-2.0
# TailCoop plugin install script for the KoolCenter software center (ASUSWrt-Merlin 388).
# The software center unpacks the offline package under /tmp/<package>/ and runs this file;
# what it prints goes into the log of the offline-install page.
DIR=$(cd "$(dirname "$0")" && pwd)
# The KoolCenter builder stages the client binary under the name it has in the released
# tarball (tailcoop-arm); mkpkg ksp packs it as bin/tailcoop. Either name installs.
TC="$DIR/bin/tailcoop"
[ -x "$TC" ] || TC="$DIR/bin/tailcoop-arm"
LIVE=/jffs/tailcoop/tailcoop
DBUS=$(which dbus 2>/dev/null)
[ -n "$DBUS" ] || DBUS=/usr/bin/dbus # on this firmware dbus sits in the system path, not under /koolshare/bin

log() { echo "【TailCoop】 $*"; }
# The running tunnel daemons: processes of the program whose command line is tunneld, zombies
# left out. (pidof tailcoop alone also lists the short-lived rpc commands the page runs.)
daemon_pids() {
	for p in $(pidof tailcoop 2>/dev/null); do
		grep -q tunneld /proc/$p/cmdline 2>/dev/null && ! grep -q ") Z " /proc/$p/stat 2>/dev/null && echo "$p"
	done
}

# 0. Refuse what cannot work, as the packages of the official repository do: the plugin needs
#    the koolshare software center (/koolshare, skipd) and a 4.1 kernel, i.e. the hnd/axhnd/
#    axhnd.675x platforms; and the package itself must be built for them (.valid names the platform).
KERN=$(uname -r | awk -F"." '{print $1 $2}')
if [ -d /koolshare ] && [ -f /usr/bin/skipd ] && [ "$KERN" -ge 41 ] 2>/dev/null; then
	:
else
	log "本插件适用于 koolshare 梅林改/官改 hnd/axhnd/axhnd.675x 固件平台，当前固件不能安装！"
	exit 1
fi
case "$(cat "$DIR/.valid" 2>/dev/null)" in
*hnd*) ;;
*)
	log "这个安装包不是给 hnd/axhnd/axhnd.675x 平台的，请下载对应平台的离线安装包！"
	exit 1
	;;
esac

# 1. The program must run on this machine: a package for another platform (an hnd package on
#    an mtk model, say) fails here, with a clear message, before anything is touched
if [ ! -x "$TC" ]; then
	chmod 755 "$TC" 2>/dev/null
fi
if ! VER=$("$TC" version 2>&1); then
	log "程序无法在本机运行（架构 $(uname -m)），请下载对应平台的离线安装包！"
	exit 1
fi
log "程序版本：$VER"

# 2. Install through the client's own installer: program + start script + boot hook, and the
#    service is started at once.
#    Upgrades: tailcoop install does not restart a service that is already running (it only
#    starts what is down), so the old daemon would keep running until the next reboot. The
#    running process is therefore noted first, and the service is restarted after installing.
#    When to restart: when the running program differs from the one being installed (another
#    version, or an earlier upgrade that failed to replace the old process).
#    `rpc version` reports the version of the command line program, not of the daemon, so it
#    cannot decide this.
OLD=$($LIVE version 2>/dev/null | tr -d ' \n')
RUNPID=$(daemon_pids | tr '\n' ' ')
RUNPID=${RUNPID% }
RUNSUM=""
NEWSUM=$(md5sum "$TC" 2>/dev/null | cut -c1-32)
UPGRADE=0
WHY=""
if [ -n "$RUNPID" ] && [ -S /var/run/tailcoop/tunneld.sock ]; then
	if [ "$OLD" != "$VER" ]; then UPGRADE=1; WHY="ver"; fi
	# The content of the running program (/proc/<pid>/exe still reads a file that was
	# replaced): restart only when it differs from the one being installed. A same-version
	# reinstall has the same binary, and a tunnel in use need not be interrupted. Without
	# md5sum fall back to the version.
	RUNSUM=$(md5sum /proc/$RUNPID/exe 2>/dev/null | cut -c1-32)
	if [ -n "$RUNSUM" ] && [ -n "$NEWSUM" ] && [ "$RUNSUM" != "$NEWSUM" ]; then
		UPGRADE=1
		[ "$WHY" = "ver" ] || WHY="exe"
	fi
fi
if ! "$TC" install >/tmp/tailcoop-install.log 2>&1; then
	sed 's/^/    /' /tmp/tailcoop-install.log
	rm -f /tmp/tailcoop-install.log
	log "安装失败：请确认已在 系统管理 → 系统设置 里开启 JFFS 自定义脚本与配置。"
	exit 1
fi
sed 's/^/    /' /tmp/tailcoop-install.log
rm -f /tmp/tailcoop-install.log
if [ "$UPGRADE" = 1 ]; then
	if [ "$WHY" != "ver" ]; then
		log "后台服务还在跑上次升级前换下来的旧程序，重启它以启用 $VER 版…"
	elif [ -n "$OLD" ]; then
		log "后台服务正运行 $OLD 版，重启它以启用 $VER 版…"
	else
		log "后台服务还在运行，但程序文件已不在，重启它以换上 $VER 版…"
	fi
	# The old daemon is stopped here and not through start.sh's restart: whether that script
	# finds a daemon that has no pid file (started by hand, or left by an interrupted restart)
	# depends on the version of the client that wrote it. SIGTERM to the daemon named by the pid
	# file and to every daemon found by its command line, then wait until it is really gone:
	# tearing routes, DNS and NAT down takes a while on a slow router, and the new daemon must
	# not be started next to the old one.
	for p in $(cat /var/run/tailcoop/tunneld.pid 2>/dev/null) $(daemon_pids); do
		grep -q tunneld /proc/$p/cmdline 2>/dev/null && kill "$p" 2>/dev/null
	done
	i=0
	while [ $i -lt 60 ] && [ -n "$(daemon_pids)" ]; do
		usleep 500000 2>/dev/null || sleep 1
		i=$((i + 1))
	done
	rm -f /var/run/tailcoop/tunneld.pid
	sh /jffs/tailcoop/start.sh >/dev/null 2>&1
	# Make sure it really was replaced: the old process is gone, one daemon runs, it answers, and
	# it is the program just installed (compared by content; when that is not possible it must at
	# least not be marked deleted).
	OK=0
	i=0
	while [ $i -lt 20 ]; do
		LIST=$(daemon_pids | tr '\n' ' ')
		LIST=${LIST% }
		NEWPID=${LIST%% *}
		if [ -n "$NEWPID" ] && [ "$LIST" = "$NEWPID" ] && [ "$NEWPID" != "$RUNPID" ] && \
			"$LIVE" rpc version >/dev/null 2>&1; then
			OK=1
			if [ -n "$NEWSUM" ]; then
				[ "$(md5sum /proc/$NEWPID/exe 2>/dev/null | cut -c1-32)" = "$NEWSUM" ] || OK=0
			else
				case "$(readlink /proc/$NEWPID/exe 2>/dev/null)" in *"(deleted)") OK=0 ;; esac
			fi
			[ "$OK" = 1 ] && break
		fi
		sleep 1
		i=$((i + 1))
	done
	if [ "$OK" = 1 ]; then
		log "后台服务已换成 $VER 版。"
	else
		log "警告：后台服务没有换成新版本，仍在运行旧的。请重启路由器，或把这个包重新安装一次。"
	fi
fi

# 3. The page files go into the software center (/koolshare points to /jffs/.koolshare on this
#    firmware and survives a reboot). The action script of 0.1.0 (a few fixed operations only)
#    was replaced by the generic rpc proxy; the old file is removed along the way.
cp -f "$DIR"/scripts/tailcoop_status.sh "$DIR"/scripts/tailcoop_rpc.sh /koolshare/scripts/ 2>/dev/null
rm -f /koolshare/scripts/tailcoop_action.sh
cp -f "$DIR"/uninstall.sh /koolshare/scripts/uninstall_tailcoop.sh
cp -f "$DIR"/webs/Module_tailcoop.asp /koolshare/webs/Module_tailcoop.asp
mkdir -p /koolshare/res
cp -f "$DIR"/res/icon-tailcoop.png /koolshare/res/icon-tailcoop.png
chmod 755 /koolshare/scripts/tailcoop_status.sh /koolshare/scripts/tailcoop_rpc.sh \
	/koolshare/scripts/uninstall_tailcoop.sh

# 4. The entry of the plugin in the software center's list. The packages of the KoolCenter
#    builder carry no description file: fall back to the same text mkpkg ksp writes.
DESC=''
[ -f "$DIR/description" ] && DESC=$(tr -d '\n' <"$DIR/description")
[ -n "$DESC" ] || DESC='路由器VPN客户端：页面内登录、一键连接、切换出口、流量与套餐、激活码兑换'
PKGVER=''
[ -f "$DIR/version" ] && PKGVER=$(tr -d '\n' <"$DIR/version")
[ -n "$PKGVER" ] || PKGVER=$VER
$DBUS set softcenter_module_tailcoop_name=tailcoop
$DBUS set softcenter_module_tailcoop_title=TailCoop
$DBUS set "softcenter_module_tailcoop_version=$PKGVER"
$DBUS set "softcenter_module_tailcoop_description=$DESC"
$DBUS set softcenter_module_tailcoop_install=1
$DBUS set softcenter_module_tailcoop_home_url=Module_tailcoop.asp

# 5. The software center's "enabled" mark: while the tunnel is connected, or set to connect at
#    boot, the plugin must not be uninstalled outright (only the top-level enabled counts; the
#    web object has a field of the same name)
S=$("$LIVE" rpc status 2>/dev/null | tr -d '\n')
case "$S" in
*',"enabled":true'*) $DBUS set tailcoop_enable=1 ;;
*) $DBUS set tailcoop_enable=0 ;;
esac
sync
log "安装完成：在软件中心里打开 TailCoop 即可使用。"
exit 0

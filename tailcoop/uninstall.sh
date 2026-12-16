#!/bin/sh
# Copyright (C) 2026 Junjun Zhang <dev@tailcoop.uk>
# SPDX-License-Identifier: Apache-2.0
# TailCoop plugin uninstall script, run when Uninstall is clicked in the software center.
# Order: disconnect and stop the service (it restores DNS / routes / firewall rules itself)
# -> remove the program and the boot hook -> remove the page.
TC=/jffs/tailcoop/tailcoop
DBUS=$(which dbus 2>/dev/null)
[ -n "$DBUS" ] || DBUS=/usr/bin/dbus

log() { echo "【TailCoop】 $*"; }

# The running tunnel daemons: processes of the program whose command line is tunneld, zombies
# left out. (pidof tailcoop alone also lists the short-lived rpc commands the page runs.)
daemon_pids() {
	for p in $(pidof tailcoop 2>/dev/null); do
		grep -q tunneld /proc/$p/cmdline 2>/dev/null && ! grep -q ") Z " /proc/$p/stat 2>/dev/null && echo "$p"
	done
}

# The daemon is stopped here and not only by the client's uninstaller below: that one finds it
# through the pid file, and the pid file can be stale (a second start that found the daemon
# already running leaves one behind). With a stale file the daemon kept running after the
# uninstall, from a deleted program, its web console still listening. SIGTERM to the daemon
# named by the pid file and to every daemon found by its command line, then wait until it is
# gone: it restores DNS / routes / firewall rules itself while going down.
for p in $(cat /var/run/tailcoop/tunneld.pid 2>/dev/null) $(daemon_pids); do
	grep -q tunneld /proc/$p/cmdline 2>/dev/null && kill "$p" 2>/dev/null
done
rm -f /var/run/tailcoop/tunneld.pid
i=0
while [ $i -lt 60 ] && [ -n "$(daemon_pids)" ]; do
	usleep 500000 2>/dev/null || sleep 1
	i=$((i + 1))
done
[ -z "$(daemon_pids)" ] || log "警告：后台服务没有按时退出，请重启路由器。"

if [ -x "$TC" ]; then
	"$TC" install --uninstall 2>&1 | sed 's/^/    /'
fi
rm -f /koolshare/webs/Module_tailcoop.asp
rm -f /koolshare/res/icon-tailcoop.png
rm -f /koolshare/scripts/tailcoop_status.sh /koolshare/scripts/tailcoop_rpc.sh
rm -f /koolshare/scripts/tailcoop_action.sh # left behind by 0.1.0 and earlier
# The plugin's own DBus keys: the "enabled" mark, and its entry in the software center's list
# (the software center removes that entry itself when it uninstalls; home_url is not on its list,
# and a direct run of this script over SSH would leave the whole entry behind).
for key in tailcoop_enable softcenter_module_tailcoop_name softcenter_module_tailcoop_title \
	softcenter_module_tailcoop_description softcenter_module_tailcoop_version \
	softcenter_module_tailcoop_install softcenter_module_tailcoop_home_url; do
	$DBUS remove "$key" 2>/dev/null
done
sync
log "已移除程序、开机自启与界面（登录态保留在 /jffs/tailcoop/state.json，下次安装不用重新登录）。"
# Removed last: the software center runs this very copy
rm -f /koolshare/scripts/uninstall_tailcoop.sh
exit 0

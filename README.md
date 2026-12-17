# TailCoop plugin for the KoolCenter software center

Source code of the TailCoop plugin for Asus routers that run koolshare's ASUSWrt-Merlin 388
firmware: the page the plugin adds to the router's web interface, the scripts the page calls,
the install and uninstall scripts, and `config.json.js`, the metadata the KoolCenter software
center builds the package from. [中文说明](README.zh-cn.md)

The plugin puts TailCoop into the router's admin UI: sign in (e-mail code, device code or
token), connect and disconnect, switch the exit, traffic usage, plans and activation codes, a
self-check with recent events and the raw log - on one page, in the firmware's own look. Under
the hood it is the same `tailcoop` client and the same `tailcoop rpc` interface as the OpenWrt
package and its LuCI app. Product information: <https://tailcoop.uk>.

## What is in this repository

| Path | Contents |
| --- | --- |
| `tailcoop/install.sh` | Run by the software center once it has unpacked the package: installs the client with the client's own installer, restarts the service when an upgrade changed the program, copies the page files and registers the plugin. Refuses other firmware and packages of other platforms |
| `tailcoop/uninstall.sh` | Stops the service and removes the program, the boot hook and the page, and the plugin's entry in the software center's list; the sign-in is kept |
| `tailcoop/webs/Module_tailcoop.asp` | The plugin page (`/Module_tailcoop.asp`). It only talks to the software center's `/_api/` |
| `tailcoop/scripts/tailcoop_status.sh` | Called by every poll of the page: reads the daemon's state and answers `{status, console}` |
| `tailcoop/scripts/tailcoop_rpc.sh` | Called once per action: hands one command of a whitelist to `tailcoop rpc`; `start` starts the service |
| `tailcoop/res/icon-tailcoop.png` | The icon of the plugin |
| `tailcoop/.valid` | The platform the package is built for by default (`hnd`) |
| `config.json.js` | Module name, version, description, supported platforms, and the client tarball the binary comes from |
| `README.zh-cn.md` | This file in Chinese |

Everything here is Apache-2.0 (see `LICENSE`).

The client binary is not in this repository. It is the `tailcoop` client for 32-bit ARM
(GPL-2.0-only), published as source in
[tailcoopdev/tailcoop-openwrt-client](https://github.com/tailcoopdev/tailcoop-openwrt-client).
The package takes it from that repository's release, and `config.json.js` pins the SHA-256 of
the release tarball: a build stops when the tarball is not the one that was reviewed.

## Supported firmware

koolshare's ASUSWrt-Merlin 388 builds for the Broadcom platforms `hnd`, `axhnd` and
`axhnd.675x` (software center, API generation 1.5).

Verified on an ASUS RT-AX58U (`axhnd.675x`, ARMv7, 512 MB) with ASUSWrt-Merlin 388.11
(koolshare build, software center 1.9.66): first install, upgrade and uninstall, the two
scripts under four concurrent requests, the page against the router's real scripts and
daemon, and what the scripts do when the CLI stops answering. The page's own theming was
checked for the ASUSWRT, ROG, TUF and TS skins on a local bench that serves the firmware's style
sheets; other models were not tested.

## Building the package

Requirements: Python 3 and `build.py`, the builder of the KoolCenter software center. `build.py`
is not part of this repository: copy it from the root of
[koolshare/rogsoft](https://github.com/koolshare/rogsoft), whose development guide describes the
layout this repository follows.

    cp /path/to/rogsoft/build.py .
    python3 build.py

`build.py` downloads `tailcoop-<version>-bin.tar.gz` from the client's release over HTTPS,
checks it against `binary_sha256`, takes `tailcoop-arm` out of it and writes `tailcoop.tar.gz`,
the package for offline installation, together with `version`; it also fills the `md5` and
`build_date` fields of `config.json.js`. Git ignores the first two.

`mkpkg`, the packaging tool of the client's source repository, packs the same tree once
`tailcoop-arm` has been taken out of the release tarball:

    go run github.com/tailcoopdev/tailcoop-openwrt-client/mkpkg@v<version> ksp \
        -version <version> -platform hnd -bin tailcoop-arm -src tailcoop -out tailcoop.tar.gz

## Installing

In the router's web interface: Software center, Offline install, choose `tailcoop.tar.gz`,
upload and install. JFFS custom scripts and configuration have to be enabled (Administration,
System). An upgrade is the same step with the package of the new version; the sign-in is kept.
The plugin is uninstalled from its card in the software center.

A package from this repository reaches a router through offline install. The software center of
this firmware lists the plugins of its official repository; getting listed there is a separate
step.

Each release of this repository carries `tailcoop.tar.gz`, built from the tagged tree with the
builder above; its SHA-256 is in the release notes.

## How it works

- The page never talks to the daemon itself. Every value goes through `/_api/`, which runs
  `/koolshare/scripts/tailcoop_status.sh` or `tailcoop_rpc.sh`, and these call `tailcoop rpc`.
- The page follows the language of the firmware's interface: English when the firmware's
  `preferred_lang` starts with `EN`, Chinese otherwise. The page's own texts are looked up in a
  dictionary, and every call names the language, so the daemon words what it answers - the names
  of the exits and the plans, events, errors - and the mail with the sign-in code in it; the two
  scripts word their own failures (backend busy, no answer, program not installed) in it as well.
- The software center's `httpdb` splices the script name and the parameters into one command
  line that `/bin/sh` executes, so an rpc argument travels as base64url and is decoded in
  `tailcoop_rpc.sh`. The commands are a whitelist. The reply is a JSON string with backslashes
  and quotes escaped.
- Only one `tailcoop` command runs at a time. On a router with little memory one rpc process
  takes about 40 MB (RT-AX58U: 512 MB, and the kernel does not allow overcommit); two at once
  end with one of them dying without any output. The two scripts queue each other with a `mkdir`
  lock and answer that the backend is busy after about ten seconds.
- Every call of the CLI has a time limit (60 seconds, above the page's own request timeout of
  45). The CLI runs `nvram show` when it starts, and on the test router that got no answer once:
  the process never returned. Without the limit one such call holds the lock for good and the
  page answers that the backend is busy until the next reboot. The script stops the CLI and what
  it started, and answers that the backend did not respond.
- `install.sh` and `uninstall.sh` stop the daemon themselves - SIGTERM to the daemon named by
  the pid file and to every daemon found by its command line, then a wait until it is gone - and
  do not leave it to the client's own scripts. Whether a client finds a daemon behind a stale pid
  file depends on its version: the client of this release (0.1.6) does; with 0.1.3 its uninstaller
  left the daemon running in that case. The scripts of the plugin work with a client of either
  version.
- `install.sh` installs the client with the client's own installer, which puts the program under
  `/jffs/tailcoop` and creates the boot hook. An upgrade restarts the service only when the
  running program differs from the one being installed (compared by content), then checks that
  the new one is what runs.
- The page keeps its last state when one read fails, drops poll replies that predate an action,
  and repaints the sign-in card without losing what was typed.

## Security

The plugin holds nothing but what the client holds: the user's own session token. If you
believe you have found a vulnerability, please write to <dev@tailcoop.uk> before publishing it.

## Contributing

Issues and pull requests are welcome. By contributing you agree that your contributions are
licensed under Apache-2.0.

## Maintainer

Junjun Zhang <dev@tailcoop.uk>

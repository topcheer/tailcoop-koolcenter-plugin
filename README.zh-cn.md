# TailCoop 软件中心插件（KoolCenter / 梅林 388）

TailCoop 插件的开源部分，适用于运行 koolshare 华硕梅林 388 固件的路由器：插件加进路由器后台的页面、
页面调用的脚本、安装与卸载脚本，以及软件中心打包用的元数据 `config.json.js`。
[English](README.md)

插件把 TailCoop 装进路由器后台：登录（邮箱验证码、设备码或令牌）、连接与断开、切换出口、流量、套餐与
激活码兑换、自检与最近事件和原始日志，都在一页里完成，界面沿用固件自己的风格。底层是同一个 `tailcoop`
客户端、同一套 `tailcoop rpc` 接口，和 OpenWrt 软件包及其 LuCI 插件一致。产品信息：<https://tailcoop.uk>。

## 仓库内容

| 路径 | 内容 |
| --- | --- |
| `tailcoop/install.sh` | 软件中心解包后执行：用客户端自带的安装流程装好程序，升级时程序变了才重启后台服务，放好页面文件并登记插件。别的固件、别的平台的安装包会被拒绝 |
| `tailcoop/uninstall.sh` | 停掉服务，移除程序、开机自启、页面和插件在软件中心列表里的条目；登录态保留 |
| `tailcoop/webs/Module_tailcoop.asp` | 插件页面（`/Module_tailcoop.asp`），只跟软件中心的 `/_api/` 通信 |
| `tailcoop/scripts/tailcoop_status.sh` | 页面每次轮询调用：读守护进程状态，交回 `{status, console}` |
| `tailcoop/scripts/tailcoop_rpc.sh` | 页面每个操作调用一次：把一条白名单内的命令交给 `tailcoop rpc`；`start` 负责启动服务 |
| `tailcoop/res/icon-tailcoop.png` | 插件图标 |
| `tailcoop/.valid` | 默认打包目标平台（`hnd`） |
| `config.json.js` | 模块名、版本、简介、支持的平台，以及客户端二进制包的来源 |
| `README.md` | 英文说明 |

本仓库全部内容采用 Apache-2.0 许可证（见 `LICENSE`）。

客户端二进制不在本仓库里。它是 32 位 ARM 的 `tailcoop` 客户端（GPL-2.0-only），源码公开在
[tailcoopdev/tailcoop-openwrt-client](https://github.com/tailcoopdev/tailcoop-openwrt-client)。
打包时从该仓库的发布页下载，`config.json.js` 里固定了发布包的 SHA-256：下载到的不是审核过的那一份，
打包就会停下。

## 支持的固件

koolshare 华硕梅林 388 固件的博通平台：`hnd`、`axhnd`、`axhnd.675x`（软件中心 1.5 代接口）。

已在 ASUS RT-AX58U（`axhnd.675x`，ARMv7，512 MB）、华硕梅林 388.11（koolshare 改版，软件中心 1.9.66）
上验证：首次安装、升级、卸载，两个脚本在 4 个并发请求下，页面对接路由器上真实的脚本和守护进程，以及 CLI
不回应时脚本的表现。页面自身在 ASUSWRT、ROG、TUF、TS 四种皮肤下的配色，在提供固件样式表的本地测试台上检查过；
其它机型没有实测。

## 打包

需要 Python 3 和 `build.py`（KoolCenter 软件中心的打包器）。`build.py` 不在本仓库里：从
[koolshare/rogsoft](https://github.com/koolshare/rogsoft) 仓库根目录复制，它的开发指南说明了本仓库遵循的目录布局。

    cp /path/to/rogsoft/build.py .
    python3 build.py

`build.py` 通过 HTTPS 从客户端的发布页下载 `tailcoop-<版本>-bin.tar.gz`，对照 `binary_sha256` 校验，
取出其中的 `tailcoop-arm`，生成离线安装包 `tailcoop.tar.gz` 和 `version`，并在 `config.json.js` 里填上 `md5`
和 `build_date`。前两个产物被 git 忽略。

客户端源码仓库的打包工具 `mkpkg` 也能打同一棵目录树，前提是先从发布包里取出 `tailcoop-arm`：

    go run github.com/tailcoopdev/tailcoop-openwrt-client/mkpkg@v<版本> ksp \
        -version <版本> -platform hnd -bin tailcoop-arm -src tailcoop -out tailcoop.tar.gz

## 安装

在路由器后台：软件中心，离线安装，选择 `tailcoop.tar.gz`，上传并安装。需要先开启 JFFS 自定义脚本与配置
（系统管理，系统设置）。升级是同样的步骤，换成新版本的包；登录态保留。卸载在软件中心里插件的卡片上进行。

本仓库的包通过离线安装到达路由器。这个固件的软件中心列出的是它官方仓库里的插件；要上架是另外一步。

本仓库每个发布页都附有 `tailcoop.tar.gz`：用上面的打包器从打标签的那份代码构建，SHA-256 写在发布说明里。

## 工作方式

- 页面不直接访问守护进程。所有数据经 `/_api/` 取得，它调起 `/koolshare/scripts/tailcoop_status.sh` 或
  `tailcoop_rpc.sh`，再由这两个脚本调用 `tailcoop rpc`。
- 页面语言跟固件界面语言走：固件的 `preferred_lang` 以 `EN` 开头是英文，其余（包括标记没展开）是中文。页面自己的文字查词典；
  每次调用都带上语言，守护进程按它给出口名、套餐名、事件和报错，验证码邮件也是这个语言；两个脚本自己报的失败
  （后台正忙、没有响应、程序未安装）同样跟着变。
- 软件中心的 `httpdb` 把脚本名和参数拼成一条经 `/bin/sh` 执行的命令行，所以 rpc 的参数以 base64url 传递，
  在 `tailcoop_rpc.sh` 里解码。命令是白名单。交回的内容是转义了反斜杠和引号的 JSON 字符串。
- 同一时刻只跑一个 `tailcoop` 命令。内存小的路由器上一个 rpc 进程约占 40 MB（RT-AX58U：512 MB，内核不许
  内存超额承诺），两个一起跑必有一个什么都不输出就退出。两个脚本用 `mkdir` 锁互相排队，等不到约 10 秒就
  回答后台正忙。
- 每次调用 CLI 都有时限（60 秒，比页面自己的 45 秒请求超时长）。CLI 启动时会跑 `nvram show`，测试路由器上出现过一次
  它没有回应：进程再也不返回。没有时限的话，这样一次调用会永远占着锁，页面从此一直回答后台正忙，直到重启路由器。
  脚本到时限就停掉 CLI 和它拉起的进程，回答后台没有响应。
- `install.sh` 和 `uninstall.sh` 自己停守护进程：向进程号文件里记的那个、以及按命令行找到的每一个发 SIGTERM，再等它真正
  退出；不交给客户端自己的脚本去做。客户端在进程号文件失效时能不能找到守护进程，取决于它的版本：这次发布的客户端（0.1.6）
  能找到；0.1.3 的卸载流程在这种情况下会让守护进程继续运行。插件的脚本对两个版本的客户端都适用。
- `install.sh` 用客户端自带的安装流程装程序：程序放在 `/jffs/tailcoop`，开机自启一并建好。升级时只有运行中的
  程序和这次要装的不一样（比内容）才重启服务，并核对运行的确实是新程序。
- 页面在一次读取失败时保留上次的状态，丢弃比操作更早发出的轮询回应，重画登录卡时不丢已填的内容。

## 安全

插件持有的不比客户端多：只有用户自己的会话令牌。发现漏洞请先写信到 <dev@tailcoop.uk>，再公开。

## 参与

欢迎提 issue 和 pull request。提交即表示你同意贡献内容采用 Apache-2.0 许可证。

## 维护者

Junjun Zhang <dev@tailcoop.uk>

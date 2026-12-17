<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "https://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<!-- Copyright (C) 2026 Junjun Zhang <dev@tailcoop.uk> - SPDX-License-Identifier: Apache-2.0 -->
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta HTTP-EQUIV="Pragma" CONTENT="no-cache"/>
<meta HTTP-EQUIV="Expires" CONTENT="-1"/>
<title data-tc="软件中心 - TailCoop">软件中心 - TailCoop</title>
<link rel="stylesheet" type="text/css" href="index_style.css"/>
<link rel="stylesheet" type="text/css" href="form_style.css"/>
<link rel="stylesheet" type="text/css" href="/res/softcenter.css">
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/help.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<script type="text/javascript" src="/general.js"></script>
<style>
/* TailCoop software-center page: it keeps the dark background of the router's admin UI and only adds its own card system. */
.tc{
	font:13px/1.65 Arial,Verdana,"Microsoft Yahei UI",sans-serif;color:#edf2f7;min-height:320px;
	--a1:#2f6bff;--a2:#7aa5ff;--ok:#34d399;--warn:#fbbf24;--err:#f87171;
	--line:rgba(255,255,255,.10);--line2:rgba(255,255,255,.24);--mut:#a3b1bf;
	--glass:linear-gradient(180deg,rgba(255,255,255,.065),rgba(255,255,255,.018));
}
#app[skin="ROG"] .tc{--a1:#e10a3f;--a2:#ff6a88}
#app[skin="TUF"] .tc{--a1:#e09b00;--a2:#ffc63a}
#app[skin="TS"] .tc{--a1:#2ed9c3;--a2:#8ff2e4}
/* the TS accent is light: dark text on it stays readable */
#app[skin="TS"] .tc-btn.pri,#app[skin="TS"] .tc-tile.cur em{color:#06332e}
.tc *,.tc *:before,.tc *:after{box-sizing:border-box}
.tc button,.tc input{font-family:inherit}
.tc b{color:inherit;font-weight:bold} /* the firmware paints every b bright green; bold text in the plugin follows the body colour */
.tc-h1{font-size:22px;font-weight:bold;line-height:1.3;margin:10px 0 4px;word-break:break-all}
.tc-sub{color:var(--mut);font-size:12px;word-break:break-all}
.tc-mono{font-family:Consolas,Menlo,monospace;font-size:12px}
.tc-card{background:var(--glass);border:1px solid var(--line);border-radius:12px;padding:16px 18px;margin-top:14px}
.tc-card h3{margin:0 0 12px;font-size:13px;font-weight:bold;color:#fff;letter-spacing:.5px;display:flex;align-items:center;gap:8px}
.tc-card h3:before{content:"";width:3px;height:14px;border-radius:2px;background:linear-gradient(180deg,var(--a2),var(--a1))}
.tc-hero{position:relative;overflow:hidden;background:var(--glass);border:1px solid var(--line);border-radius:14px;padding:20px 22px;display:flex;flex-wrap:wrap;align-items:center;gap:16px 28px}
.tc-hero:after{content:"";position:absolute;right:-90px;top:-140px;width:340px;height:340px;border-radius:50%;background:radial-gradient(circle,var(--a1) 0%,transparent 70%);opacity:.24;pointer-events:none}
.tc-hero>*{position:relative;z-index:1;min-width:0}
.tc-hero-l{flex:1 1 300px}
.tc-hero-r{flex:0 1 auto;text-align:right}
.tc-pill{display:inline-flex;align-items:center;gap:8px;padding:3px 12px;border-radius:999px;font-size:12px;font-weight:bold;border:1px solid var(--line2);background:rgba(255,255,255,.05);color:#fff}
.tc-dot{width:8px;height:8px;border-radius:50%;background:var(--mut);box-shadow:0 0 0 3px rgba(255,255,255,.06)}
.tc-pill.ok{border-color:rgba(52,211,153,.45);background:rgba(52,211,153,.12);color:#cffbe8}
.tc-pill.ok .tc-dot{background:var(--ok);box-shadow:0 0 10px var(--ok);animation:tcPulse 2.4s ease-in-out infinite}
.tc-pill.warn{border-color:rgba(251,191,36,.45);background:rgba(251,191,36,.12);color:#fff0c2}
.tc-pill.warn .tc-dot{background:var(--warn)}
.tc-pill.err{border-color:rgba(248,113,113,.45);background:rgba(248,113,113,.12);color:#ffd9db}
.tc-pill.err .tc-dot{background:var(--err)}
@keyframes tcPulse{0%,100%{opacity:1}50%{opacity:.4}}
.tc-rates{display:flex;gap:22px;justify-content:flex-end}
.tc-rate b{display:block;font-size:22px;line-height:1.25;font-variant-numeric:tabular-nums;white-space:nowrap}
.tc-rate span{color:var(--mut);font-size:12px}
.tc-rate i{font-style:normal;font-weight:bold}
.tc-down i{color:var(--ok)}
.tc-up i{color:var(--a2)}
.tc-bar{display:flex;flex-wrap:wrap;align-items:center;gap:10px;margin-top:14px}
.tc-bar.tight{margin-top:6px}
.tc-btn{display:inline-flex;align-items:center;gap:6px;height:36px;padding:0 18px;border-radius:10px;border:1px solid var(--line2);background:rgba(255,255,255,.06);color:#fff;font-size:13px;font-weight:bold;cursor:pointer;transition:background .15s,border-color .15s,filter .15s;user-select:none;text-decoration:none;white-space:nowrap}
.tc-btn:hover{border-color:rgba(255,255,255,.45);background:rgba(255,255,255,.11);color:#fff}
.tc-btn:disabled{opacity:.5;cursor:default}
.tc-btn.pri{border-color:transparent;background:linear-gradient(135deg,var(--a1),var(--a2));box-shadow:0 8px 20px -8px var(--a2)}
.tc-btn.pri:hover{filter:brightness(1.12);background:linear-gradient(135deg,var(--a1),var(--a2))}
.tc-btn.stop{border-color:rgba(248,113,113,.55);background:rgba(248,113,113,.12);color:#ffd9db}
.tc-btn.stop:hover{border-color:var(--err);background:rgba(248,113,113,.22)}
.tc-spacer{flex:1}
.tc-tiles{display:grid;grid-template-columns:repeat(auto-fill,minmax(136px,1fr));gap:8px}
.tc-tile{position:relative;text-align:left;padding:10px 12px;border-radius:10px;border:1px solid var(--line);background:rgba(255,255,255,.03);color:#fff;font:inherit;cursor:pointer;transition:background .15s,border-color .15s,transform .15s;min-width:0;overflow:hidden}
.tc-tile:hover{border-color:var(--line2);background:rgba(255,255,255,.08);transform:translateY(-1px)}
.tc-tile b{display:block;font-size:13px;color:#fff;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.tc-tile span{color:var(--mut);font-size:11px;font-family:Consolas,Menlo,monospace}
.tc-tile.cur{border-color:var(--a2);background:rgba(255,255,255,.09);box-shadow:inset 0 0 0 1px var(--a2)}
.tc-tile.cur em{position:absolute;top:0;right:0;font-style:normal;font-size:10px;line-height:1;padding:3px 7px;border-radius:0 9px 0 8px;background:linear-gradient(135deg,var(--a1),var(--a2));color:#fff}
.tc-tile:disabled{opacity:.55;cursor:default;transform:none}
.tc-usage{display:flex;flex-wrap:wrap;gap:14px 28px;align-items:flex-start}
.tc-usage-l{flex:1 1 300px;min-width:0}
.tc-usage-r{flex:1 1 240px;min-width:0}
.tc-usage b{color:var(--a2)} /* the firmware paints b bright green; here it takes the theme colour */
.tc-track{height:8px;border-radius:99px;background:rgba(255,255,255,.08);overflow:hidden;margin:8px 0 6px}
.tc-fill{height:100%;width:0;border-radius:99px;background:linear-gradient(90deg,var(--a1),var(--a2));transition:width .6s}
.tc-fill.warn{background:linear-gradient(90deg,#d98b00,#ffc63a)}
.tc-fill.err{background:linear-gradient(90deg,#c02626,#f87171)}
.tc-kv{width:100%;border-collapse:collapse;margin-top:6px}
.tc-kv td{padding:5px 0;border-bottom:1px dashed rgba(255,255,255,.07);vertical-align:top}
.tc-kv tr:last-child td{border-bottom:0}
.tc-kv td:first-child{color:var(--mut);white-space:nowrap;padding-right:14px;width:1%}
.tc-kv td:last-child{text-align:right;word-break:break-all}
/* ---- forms: sign-in, activation code ---- */
.tc-hint{margin:0 0 10px}
.tc-tabs{display:flex;flex-wrap:wrap;gap:6px;margin:0 0 12px;padding-bottom:8px;border-bottom:1px solid var(--line)}
.tc-tab{font:inherit;font-weight:bold;color:var(--mut);background:transparent;border:1px solid transparent;border-radius:9px;padding:7px 14px;cursor:pointer;transition:background .15s,color .15s}
.tc-tab:hover{color:#fff;background:rgba(255,255,255,.06)}
.tc-tab.on{color:#fff;border-color:var(--line2);background:rgba(255,255,255,.09);box-shadow:inset 0 -2px 0 var(--a2)}
.tc-row{display:flex;flex-wrap:wrap;align-items:center;gap:8px 14px;padding:7px 0;border-bottom:1px dashed rgba(255,255,255,.07)}
.tc-row:last-of-type{border-bottom:0}
.tc-row-l{flex:0 0 76px;color:var(--mut);font-size:12px}
.tc-row-r{flex:1 1 260px;display:flex;flex-wrap:wrap;align-items:center;gap:8px;min-width:0}
.tc-in{font-size:13px;color:#fff;background:rgba(0,0,0,.28);border:1px solid var(--line2);border-radius:9px;height:36px;padding:0 12px;min-width:0;flex:1 1 200px;outline:none}
.tc-in:focus{border-color:var(--a2);box-shadow:0 0 0 3px rgba(122,165,255,.18)}
.tc-in::placeholder{color:rgba(163,177,191,.75)}
.tc-in-s{flex:0 1 150px}
.tc-check{display:inline-flex;align-items:center;gap:8px;cursor:pointer;user-select:none}
.tc-check input{width:16px;height:16px;margin:0;accent-color:var(--a1)}
.tc-terms{display:flex;flex-wrap:wrap;align-items:center;gap:6px 12px;margin-top:12px;font-size:12px;color:var(--mut)}
.tc-terms a{color:var(--a2);text-decoration:none}
.tc-terms a:hover{text-decoration:underline}
.tc-code{font:bold 22px/1.2 Consolas,Menlo,monospace;letter-spacing:3px;color:#fff;word-break:break-all}
/* ---- notes, tags, tables, logs ---- */
.tc-note{display:none;padding:9px 14px;border-radius:10px;margin-top:10px;font-weight:bold;border:1px solid;word-break:break-all}
.tc-note.ok{display:block;background:rgba(52,211,153,.14);border-color:rgba(52,211,153,.45);color:#d9ffef}
.tc-note.warn{display:block;background:rgba(251,191,36,.14);border-color:rgba(251,191,36,.45);color:#fff0c2}
.tc-note.err{display:block;background:rgba(248,113,113,.14);border-color:rgba(248,113,113,.45);color:#ffd9db}
.tc-msg{position:sticky;top:8px;z-index:9;display:none;padding:9px 14px;border-radius:10px;margin-bottom:12px;font-weight:bold;border:1px solid}
.tc-msg.ok{display:block;background:rgba(52,211,153,.14);border-color:rgba(52,211,153,.45);color:#d9ffef}
.tc-msg.err{display:block;background:rgba(248,113,113,.14);border-color:rgba(248,113,113,.45);color:#ffd9db}
.tc-tag{display:inline-block;padding:1px 9px;border-radius:999px;font-size:12px;font-weight:bold;border:1px solid;white-space:nowrap}
.tc-tag.ok{border-color:rgba(52,211,153,.45);background:rgba(52,211,153,.12);color:#cffbe8}
.tc-tag.bad{border-color:rgba(248,113,113,.5);background:rgba(248,113,113,.14);color:#ffd9db}
.tc-table{width:100%;border-collapse:collapse;margin:4px 0}
.tc-table th{color:var(--mut);font-weight:normal;text-align:left;font-size:12px;padding:5px 10px 5px 0;border-bottom:1px solid var(--line);white-space:nowrap}
.tc-table td{padding:6px 10px 6px 0;border-bottom:1px dashed rgba(255,255,255,.07);vertical-align:top;word-break:break-all}
.tc-table tr:last-child td{border-bottom:0}
.tc-table th.num,.tc-table td.num{text-align:right;white-space:nowrap;font-variant-numeric:tabular-nums}
.tc-table td:last-child,.tc-table th:last-child{padding-right:0}
.tc-tagcell{white-space:nowrap;width:1%}
.tc-sub-h{margin:14px 0 2px;font-size:12px;font-weight:bold;color:#fff}
.tc-pre{margin:8px 0 0;padding:10px 12px;border-radius:10px;border:1px solid var(--line);background:rgba(0,0,0,.26);font:12px/1.55 Consolas,Menlo,monospace;white-space:pre-wrap;word-break:break-all;max-height:260px;overflow:auto;color:#dfe8f2}
.tc-details{margin-top:10px}
.tc-details summary{cursor:pointer;color:var(--a2);font-size:12px;user-select:none;outline:none}
.tc-spin{display:inline-block;width:14px;height:14px;border:2px solid rgba(255,255,255,.25);border-top-color:#fff;border-radius:50%;animation:tcSpin .8s linear infinite;vertical-align:-2px;margin-right:8px}
@keyframes tcSpin{to{transform:rotate(360deg)}}
.tc-brand{display:flex;align-items:center;gap:14px}
.tc-brand img{width:52px;height:52px;border-radius:12px;box-shadow:0 6px 18px -6px rgba(0,0,0,.8);flex:0 0 auto}
.tc-brand b{font-size:16px}
.tc-foot{color:var(--mut);font-size:12px;margin-top:14px;display:flex;flex-wrap:wrap;gap:6px 16px;align-items:center}
@media (max-width:640px){.tc-hero-r{text-align:left}.tc-row-l{flex-basis:100%}}
</style>
<script>
var tailcoopPage = (function () {
	var $j = jQuery; // no noConflict(): the firmware's own scripts keep using the global $
	// The page's language is the firmware's interface language (NVRAM preferred_lang: EN, CN, TW, ...): a value
	// that starts with EN makes the page English, anything else - a template tag left as it is included - keeps
	// Chinese. Every text of the page itself goes through tr(); what the daemon answers (events, self-check, exit
	// and plan names, errors) is worded by the daemon in the language every rpc names (rpcLang), and the sign-in
	// e-mail follows that language too.
	var pageLang = '<% nvram_get("preferred_lang"); %>';
	var english = /^\s*en/i.test(String(pageLang || ''));
	var rpcLang = english ? 'en' : 'zh-cn'; // what LuCI names the same languages
	// EN: the English of each Chinese text the page is written in (the key is the Chinese itself).
	var EN = {
		'软件中心': 'Software Center',
		'尚未握手': 'No handshake yet',
		' 秒前': 's ago',
		' 分钟前': ' min ago',
		' 小时前': ' h ago',
		'（账号服务没有给出条款链接）': '(the account service sent no links to the terms)',
		'免费档': 'Free tier',
		' · 流量额度较小，购买或兑换激活码后升级': ' · a small data allowance; buy a plan or redeem an activation code to upgrade',
		' · 有效至 ': ' · valid until ',
		'支付宝': 'Alipay',
		'微信支付': 'WeChat Pay',
		'支付方式：': 'Payment methods: ',
		'软件中心接口返回 HTTP ': 'The software center API answered HTTP ',
		'软件中心接口错误：': 'The software center API failed: ',
		'接口返回内容无法解析：': 'What the API answered could not be parsed: ',
		'软件中心接口返回错误码 ': 'The software center API answered with error code ',
		'读取状态失败': 'Could not read the status',
		'读取状态失败：': 'Could not read the status: ',
		'，稍后自动重试': '; it is tried again shortly',
		'无法连接软件中心接口': 'Cannot reach the software center API',
		'无法读取状态：': 'Cannot read the status: ',
		'重试': 'Retry',
		'服务未运行': 'Service not running',
		'后台服务没有运行': 'The background service is not running',
		'点一下启动；如果反复失败，请看下方「诊断」里的最近事件与原始日志。': 'Click to start it; if it keeps failing, see Recent events and the raw log under Diagnostics below.',
		'启动服务': 'Start service',
		'路由器上的 VPN 出口：全家设备共用，按出口切换，流量一目了然。': 'The VPN exit on your router: every device at home shares it, exits switch with a click, and the usage is plain to see.',
		'账号下还没有可用出口，请点「刷新」重新读取，或联系客服。': 'This account has no exit yet. Click "Refresh" to read the list again, or contact support.',
		'下载': 'Download',
		'上传': 'Upload',
		'连接': 'Connect',
		'打开控制台 ↗': 'Open console ↗',
		'出口节点': 'Switch exit',
		'刷新': 'Refresh',
		'流量': 'Usage',
		'读取中…': 'Loading…',
		'登录 TailCoop': 'Sign in to TailCoop',
		'邮箱验证码': 'Email code',
		'母鸡账号': 'Account device code',
		'令牌': 'Token',
		'我已阅读并同意': 'I have read and agree to',
		'输入邮箱接收 6 位验证码（10 分钟有效）。首次登录的邮箱自动注册。': 'Enter your email address to receive a 6-digit code (valid for 10 minutes). New addresses are registered on first sign-in.',
		'邮箱': 'Email',
		'邮箱地址': 'Email address',
		'发送验证码': 'Send code',
		'验证码': 'Code',
		'6 位验证码': '6-digit code',
		'登录并激活': 'Sign in and activate',
		'在任意设备的浏览器打开链接，用母鸡账号登录后回到此页。': 'Open the link in a browser on any device, sign in with your account, then come back to this page.',
		'设备码登录': 'Device code sign-in',
		'开始登录': 'Start sign-in',
		'备用：粘贴账号令牌（g_…）与订单号激活。': 'Fallback: paste an account token (g_…) and an order number to activate.',
		'g_… 账号令牌': 'g_… account token',
		'订单': 'Order',
		'订单号（可留空 = 免费档）': 'Order number (leave empty for the free tier)',
		'激活': 'Activate',
		'套餐与激活码': 'Plans and activation codes',
		'当前套餐': 'Current plan',
		'套餐目录': 'Plan catalogue',
		'购买': 'Purchase',
		'获取购买方式…': 'Fetching purchase options…',
		'激活码': 'Activation code',
		'激活码（Telegram 购买后收到）': 'Activation code (sent after the Telegram purchase)',
		'兑换': 'Redeem',
		'账号': 'Account',
		'设备': 'Device',
		'版本': 'Version',
		'退出登录': 'Log out',
		'退出会清除本机的登录凭据并断开隧道。': 'Logging out erases the credentials kept on this router and disconnects the tunnel.',
		'诊断': 'Diagnostics',
		'重新检查': 'Check again',
		'验证码已发送至 ': 'Code sent to ',
		'，请查收邮件': '. Please check your inbox.',
		'已连接': 'Connected',
		'端点 ': 'Endpoint ',
		'握手 ': 'Handshake ',
		'混淆 ': 'Obfuscation: ',
		'开': 'On',
		'关': 'Off',
		'自 ': 'Since ',
		'连接中…': 'Connecting…',
		'正在连接 ': 'Connecting to ',
		'正在连接…': 'Connecting…',
		'最近错误：': 'Last error: ',
		'等待首个握手…': 'Waiting for the first handshake…',
		'连接失败': 'Connect failed',
		'未连接': 'Not connected',
		'出口：': 'Exit: ',
		'选一个出口': 'Choose an exit',
		'开机自连已开启，等待连接。': 'Auto-connect is on and waiting to connect.',
		'点「连接」建立隧道。': 'Click "Connect" to bring the tunnel up.',
		'本次 ↓ ': 'This session ↓ ',
		'断开': 'Disconnect',
		'取消连接': 'Disconnect',
		'开机自连：': 'Auto-connect: ',
		'当前': 'Current',
		'点其它节点立即切换。': 'Click another exit to switch to it at once.',
		'点节点设为出口，再点「连接」。': 'Click an exit to make it the exit, then click "Connect".',
		'用量读取失败：': 'Could not read the usage: ',
		'未知错误': 'unknown error',
		'本周期': 'This period',
		'周期至': 'Period ends',
		'各设备用量': 'Usage by device',
		'最近 7 天': 'Last 7 days',
		'周期': 'Period',
		'合计': 'Total',
		'套餐目录读取失败：': 'Could not read the plan catalogue: ',
		'购买方式读取失败：': 'Could not read the purchase options: ',
		'套餐': 'Plan',
		'流量 / 周期': 'Data / period',
		'价格': 'Price',
		'暂无可购买的套餐': 'No plans available to purchase',
		'去 Telegram 购买': 'Buy on Telegram',
		'购买步骤': 'Purchase steps',
		'购买入口暂未开放，请使用激活码。': 'Online purchase is not open yet, please use an activation code.',
		'自检': 'Self-test',
		'检查中…': 'Checking…',
		'正常': 'OK',
		'异常': 'Failed',
		'结果': 'Result',
		'检查项': 'Check',
		'说明': 'Details',
		'没有拿到自检结果。': 'No self-test result came back.',
		'最近事件': 'Recent events',
		'原始日志（守护进程的原样输出，未翻译）': 'Raw log (daemon output, not translated)',
		'（共 ': ' (',
		' 次）': ' times)',
		'最近事件读取失败：': 'Could not read the recent events: ',
		'（暂无事件）': '(no events yet)',
		'（暂无日志）': '(no log entries yet)',
		'检查于 ': 'Checked at ',
		' 项异常': ' failed',
		' · 全部正常': ' · all OK',
		'请先勾选同意服务条款': 'Please tick the box to accept the terms of service',
		' 秒后可重发': 's until you can resend',
		'请输入邮箱地址': 'Please enter an email address',
		'发送中…': 'Sending…',
		'，': ', valid for ',
		' 分钟内有效': ' minutes',
		'请先发送验证码': 'Please request the code first',
		'请输入邮件中的验证码': 'Please enter the code from the email',
		'登录中…': 'Signing in…',
		'登录成功': 'Signed in',
		'请稍候…': 'Please wait…',
		'等待完成登录…': 'Waiting for the sign-in to complete…',
		'第一步': 'Step 1',
		'点此在浏览器打开登录页（或复制到手机）': 'Open the sign-in page in a browser (or copy the link to your phone)',
		'第二步': 'Step 2',
		'输入验证码：': 'Enter this code: ',
		'复制': 'Copy',
		'状态': 'Status',
		'已超时，请重新开始': 'Timed out, please start again',
		'请输入令牌': 'Please enter the token',
		'激活中…': 'Activating…',
		'激活成功': 'Activated',
		'请输入激活码': 'Please enter the activation code',
		'兑换中…': 'Redeeming…',
		'兑换成功：': 'Redeemed: ',
		'（': ' (',
		' 天）': ' days)',
		'。': '. ',
		'确定退出登录？设备凭据将被清除，隧道断开。': 'Log out? The device credentials are erased and the tunnel is disconnected.',
		'退出中…': 'Logging out…',
		'已退出登录': 'Logged out',
		'退出失败：': 'Log out failed: ',
		'验证码已复制': 'Code copied',
		'请先登录 TailCoop 账号': 'Sign in to TailCoop first',
		'出口列表已刷新': 'Exit list refreshed',
		'启动中…': 'Starting…',
		'正在断开…': 'Disconnecting…',
		'正在切换…': 'Switching…',
		'后台服务已启动': 'The background service started',
		'操作失败': 'The action failed',
		'出口已切换': 'Exit switched',
		'已断开': 'Disconnected',
		'软件中心 - TailCoop': 'Software Center - TailCoop',
		'正在读取 TailCoop 状态…': 'Reading the TailCoop status…',
		'TailCoop 路由器客户端': 'TailCoop router client',
		'登录、连接、套餐与诊断都在本页完成；数据来自本机守护进程，状态每几秒自动刷新。': 'Sign in, connect, plans and diagnostics are all done on this page; the data comes from the daemon on this router and refreshes every few seconds.',
	};
	function tr(zh) {
		return (english && EN[zh]) ? EN[zh] : zh;
	}
	// applyStaticTexts: the four texts written into the page's own HTML (the title, the first "reading" line,
	// the footer); they carry data-tc="<Chinese>".
	function applyStaticTexts() {
		if (!english) { return; }
		$j('[data-tc]').each(function () { $j(this).text(tr($j(this).attr('data-tc'))); });
	}
	var S = null; // last state read: {status: <rpc status>, console: <address of the web console, access key included>}
	var U = null; // last usage read (rpc usage)
	var P = null; // last plans and purchase info (rpc pay)
	var D = null; // last diagnostics: {loading | checks, events, logs, at}
	var sig = ''; // signature of the structure on screen; when it is unchanged only the text is refreshed and the DOM is not rebuilt (typed input survives)
	var timer = null;
	var auxTimer = null;
	var toastTimer = null;
	var resendTimer = null;
	var devTimer = null;
	var lastErr = '';
	var loaded = false; // the first state has been read; the first load does not depend on tab visibility
	var refreshing = null; // the refresh in flight, so that timer, event and post-action refreshes do not pile up
	var seq = 0; // state sequence: bumped by every read started and every state adopted; a late reply is dropped by it
	var lastMode = ''; // the mode the page was in when it was last rendered (signed out / signed in / service down / API error)
	var auxBusy = false;
	var diagBusy = false;
	var busy = false; // a connect / disconnect / exit switch is in progress
	var tab = 'email'; // sign-in tab: email | device | token
	var accepted = true; // the "I have read and agree" checkbox
	var emailSentTo = ''; // address the code was sent to (empty = not sent yet)
	var resendLeft = 0; // resend countdown (seconds)
	var device = null; // device-code sign-in in progress: {deviceCode, userCode, verificationUrl, interval, deadline}
	var flash = null; // notice kept for the rebuilt page after a successful redemption
	var prev = { rx: -1, tx: -1, at: 0, down: 0, up: 0 };
	var PLAN = {}; // planId -> name (filled once rpc pay delivers the catalogue)

	function menu_hook() {
		tabtitle[tabtitle.length - 1] = new Array("", tr('软件中心'), "TailCoop");
		tablink[tablink.length - 1] = new Array("", "Module_Softcenter.asp", "Module_tailcoop.asp");
	}
	function set_skin() {
		var s = '<% nvram_get("sc_skin"); %>';
		// The template tag was not expanded (an offline preview): keep the default skin.
		if (!s || s.indexOf('<') === 0) { return; }
		s = $j.trim(s).toUpperCase();
		if (s === 'TX') { s = 'TS'; } // older software centers call the TS skin TX
		// Only the four skins of the software center are set; anything else keeps the ASUSWRT
		// default of <body>.
		if (s === 'ASUSWRT' || s === 'ROG' || s === 'TS' || s === 'TUF') {
			$j('#app').attr('skin', s);
		}
	}
	function init() {
		try {
			applyStaticTexts(); // the language of the texts written into the page's own HTML
			set_skin(); // the skin first: it does not depend on the menu framework, while show_menu throws when the framework is broken
			show_menu(menu_hook); // the firmware's menu and footer framework; its failure must not stop the data from loading
		} catch (e) {
			if (window.console && console.warn) { console.warn('menu:', e); }
		}
		$j('#tc').on('click', '[data-act]', onAct);
		$j('#tc').on('change', '#tc_accept', function () { accepted = this.checked; });
		$j('#tc').on('keydown', '.tc-in[data-enter]', function (ev) { // Enter in an input clicks the primary button of the same row
			if (ev.keyCode !== 13) { return; }
			ev.preventDefault();
			$j('#tc').find('[data-act="' + $j(this).attr('data-enter') + '"]').not(':disabled').trigger('click');
		});
		$j(document).on('visibilitychange', function () {
			if (!document.hidden) { refresh(); loadAux(); loadDiag(); }
		});
		refresh();
		loadDiag();
		auxLoop();
	}

	/* ---------- small helpers ---------- */
	function esc(s) {
		return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}
	function fmtBytes(n) {
		n = Number(n) || 0;
		var u = ['B', 'KB', 'MB', 'GB', 'TB'], i = 0;
		while (n >= 1024 && i < u.length - 1) { n /= 1024; i++; }
		return (n >= 100 || i === 0 ? Math.round(n) : n.toFixed(1)) + ' ' + u[i];
	}
	function fmtRate(n) {
		n = Number(n) || 0;
		if (n < 10) { return Math.round(n) + ' B/s'; }
		return fmtBytes(n) + '/s';
	}
	function ago(sec) {
		if (sec == null || sec < 0) { return tr('尚未握手'); }
		if (sec < 60) { return sec + tr(' 秒前'); }
		if (sec < 3600) { return Math.floor(sec / 60) + tr(' 分钟前'); }
		return Math.floor(sec / 3600) + tr(' 小时前');
	}
	function two(n) { return (n < 10 ? '0' : '') + n; }
	function fmtTime(iso) {
		var d = new Date(iso);
		if (isNaN(d.getTime())) { return iso || ''; }
		return two(d.getMonth() + 1) + '-' + two(d.getDate()) + ' ' + two(d.getHours()) + ':' + two(d.getMinutes());
	}
	function stamp(sec) {
		var d = new Date(Number(sec) * 1000);
		if (isNaN(d.getTime())) { return ''; }
		return two(d.getMonth() + 1) + '-' + two(d.getDate()) + ' ' + two(d.getHours()) + ':' + two(d.getMinutes());
	}
	function toast(kind, text) {
		var box = $j('#tc_msg');
		box.attr('class', 'tc-msg ' + kind).text(text);
		clearTimeout(toastTimer);
		toastTimer = setTimeout(function () { box.attr('class', 'tc-msg'); }, kind === 'ok' ? 3500 : 8000);
	}
	// note: one notice inside a card (the sign-in card, the plans card); an empty kind collapses it.
	function note(sel, kind, text) {
		var box = $j(sel);
		if (!box.length) { return; }
		box.attr('class', 'tc-note' + (kind ? ' ' + kind : '')).text(text || '');
	}
	function setBusy(sel, on, text) {
		var b = $j(sel);
		b.prop('disabled', on);
		if (text != null) { b.text(text); }
	}
	// safeURL: only an http(s) link delivered by the account service becomes a clickable <a>. Anything else (javascript:, data:,
	// with control characters or credentials) is shown as plain text: in an href such a value runs script in the admin's session as soon as it is clicked.
	// The daemon's rpc already rejected these before sending (safeURL in rpc.go); this is the same rule on the page side.
	function safeURL(url) {
		if (typeof url !== 'string' || url === '' || /[\x00-\x20\x7f]/.test(url)) { return ''; }
		if (!/^(https?:\/\/|\/\/)[^\s\/?#]+/i.test(url)) { return ''; }
		if (/^(?:https?:)?\/\/[^\/?#]*@/i.test(url)) { return ''; }
		return url;
	}
	// link: a URL becomes a link only through here; a rejected one stays in the text (with its original value, so the admin sees what the service sent).
	function link(url, label) {
		var u = safeURL(url);
		if (!u) { return esc(label ? label + ' (' + url + ')' : url); }
		return '<a href="' + esc(u) + '" target="_blank" rel="noopener noreferrer">' + esc(label || u) + '</a>';
	}
	function legalLinks() {
		var ls = (S && S.status && S.status.legal) || [], h = [], i;
		for (i = 0; i < ls.length; i++) {
			if (i) { h.push('<span>/</span>'); }
			h.push(link(ls[i].url, ls[i].label));
		}
		return h.join(' ') || '<span>' + tr('（账号服务没有给出条款链接）') + '</span>';
	}
	function copyText(text) {
		var fallback = function () {
			var ta = $j('<textarea>').css({ position: 'fixed', left: '-9999px' }).val(text).appendTo('body')[0];
			ta.select();
			try { document.execCommand('copy'); } catch (e) {}
			$j(ta).remove();
		};
		if (navigator.clipboard && navigator.clipboard.writeText) {
			return navigator.clipboard.writeText(text).catch(fallback);
		}
		fallback();
	}
	function planName(id) {
		return PLAN[id] || (id === 'free' ? tr('免费档') : id || '—');
	}
	function planLine(st) {
		var id = st.planId || 'free';
		if (id === 'free') { return planName(id) + tr(' · 流量额度较小，购买或兑换激活码后升级'); }
		var until = String(st.planUntil || '').slice(0, 10);
		return planName(id) + (until ? tr(' · 有效至 ') + until : '');
	}
	function payMethods(t) {
		var names = { alipay: tr('支付宝'), wechat: tr('微信支付'), paypal: 'PayPal', usdt: 'USDT-TRC20', usdt_eth: 'USDT-ERC20' };
		var ms = (t && t.methods) || [], out = [], i;
		for (i = 0; i < ms.length; i++) { out.push(names[ms[i]] || ms[i]); }
		return out.length ? tr('支付方式：') + out.join(' / ') : '';
	}
	// table: a table inside a card. align gives the alignment per column (l left, r right), for example "lrrr".
	function table(head, rows, align) {
		var h = '<table class="tc-table"><thead><tr>', i;
		for (i = 0; i < head.length; i++) {
			h += '<th' + (align && align.charAt(i) === 'r' ? ' class="num"' : '') + '>' + head[i] + '</th>';
		}
		return h + '</tr></thead><tbody>' + rows + '</tbody></table>';
	}

	/* ---------- talking to the router's software center ---------- */
	// The page never talks to the daemon itself: every value is fetched through /_api/ by /koolshare/scripts/tailcoop_*.sh.
	// One call returns the JSON object the script handed back; an error reported by the daemon (ok:false) becomes an exception here.
	function ks(method, params, timeoutMs) {
		return new Promise(function (resolve, reject) {
			var id = Math.floor(Math.random() * 100000000);
			var ctrl = (typeof AbortController !== 'undefined') ? new AbortController() : null;
			var t = setTimeout(function () { if (ctrl) { ctrl.abort(); } }, timeoutMs || 45000);
			fetch('/_api/', {
				method: 'POST',
				headers: { 'Content-Type': 'application/json' },
				body: JSON.stringify({ id: id, method: method, params: params || [], fields: {} }),
				signal: ctrl ? ctrl.signal : undefined
			}).then(function (r) {
				if (!r.ok) { throw new Error(tr('软件中心接口返回 HTTP ') + r.status); }
				return r.json();
			}).then(function (j) {
				clearTimeout(t);
				if (j && j.error !== null && typeof j.error !== 'undefined') {
					throw new Error(tr('软件中心接口错误：') + JSON.stringify(j.error));
				}
				var res = j ? j.result : null;
				if (Object.prototype.toString.call(res) === '[object Array]') { res = res.length ? res[0] : null; }
				if (typeof res === 'string') {
					try { res = JSON.parse(res); } catch (e) { throw new Error(tr('接口返回内容无法解析：') + res.slice(0, 80)); }
				}
				if (typeof res === 'number' && res < 0) { throw new Error(tr('软件中心接口返回错误码 ') + res); }
				if (res === null || typeof res === 'undefined') { res = (j && j.status) ? j : {}; }
				if (res && res.ok === false && res.error) { throw new Error(res.error); }
				resolve(res);
			}).catch(function (e) {
				clearTimeout(t);
				reject(e);
			});
		});
	}
	// rpc: one daemon command. The whole JSON argument travels as base64url: the software center's httpdb splices params into a
	// command line run through /bin/sh, where quotes, spaces and $ are torn apart by the shell (see tailcoop_rpc.sh).
	function b64(s) {
		var bin = encodeURIComponent(s).replace(/%([0-9A-F]{2})/g, function (_, h) { return String.fromCharCode(parseInt(h, 16)); });
		return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
	}
	function rpc(cmd, args, timeoutMs) {
		// Every command names the page's language twice: inside the arguments (the daemon words its answer
		// in it) and as the script's last parameter (what the script says on its own behalf follows it).
		var a = args || {};
		a.lang = rpcLang;
		return ks('tailcoop_rpc.sh', [cmd, b64(JSON.stringify(a)), rpcLang], timeoutMs);
	}
	function curStatus() { return (S && S.status) ? S.status : {}; }
	function curCode() { var s = curStatus(); return s.regionCode || s.regionLabel || ''; }
	// readable name of an exit: the label delivered by the service, or the region code when there is none.
	function labelFor(code) {
		var rs = curStatus().regions || [];
		for (var i = 0; i < rs.length; i++) { if (rs[i].code === code) { return rs[i].label || rs[i].code; } }
		return '';
	}
	function tunnel() { return curStatus().tunnel || {}; }
	function uiMode() {
		if (!S) { return 'err'; }
		var s = curStatus();
		if (!s.daemonUp) { return 'down'; }
		if (!s.loggedIn) { return 'guest'; }
		return 'user';
	}

	/* ---------- polling ---------- */
	function schedule(ms) {
		clearTimeout(timer);
		timer = setTimeout(refresh, ms);
	}
	function refresh(force) {
		if (refreshing) { return force ? refreshing.then(refresh, refresh) : refreshing; } // a refresh after an action does not reuse old data: it queues behind the one in flight and reads again
		if (loaded && document.hidden) { schedule(5000); return; } // a background tab only waits; visibilitychange triggers the read when the tab is back in front
		// Clear the in-flight marker whether or not this round succeeded, or one rendering exception would stop every later refresh.
		refreshing = pull().then(function () { refreshing = null; }, function (e) {
			refreshing = null;
			if (window.console && console.warn) { console.warn('tailcoop refresh:', e); }
		});
		return refreshing;
	}
	async function pull() {
		var my = ++seq;
		var st = null;
		var err = '';
		try {
			st = await ks('tailcoop_status.sh', [rpcLang]); // the status read names the page's language as well
			if (st && st.status && st.status.ok === false) { // no state came back (the script queued for too long, the command did not run): this round read nothing
				err = String(st.status.error || tr('读取状态失败'));
				st = null;
			}
		} catch (e) {
			err = e.message || String(e);
		}
		loaded = true;
		// When an action adopted a newer state while this read was out (adopt bumped the sequence), this reply predates the action: drop it.
		// Otherwise a stale poll reply arriving after a successful sign-in would put the sign-in card back until the next poll.
		if (my === seq) {
			// Nothing read: keep the previous state and the page as it is, say so in the notice bar, and retry on the next round.
			// The error card is only for a page that has never read a state (just opened). A stopped daemon is not a failed read: status still answers daemonUp:false.
			if (st) {
				S = st;
				lastErr = '';
			} else {
				lastErr = err;
				if (S) { toast('err', tr('读取状态失败：') + err + tr('，稍后自动重试')); }
			}
			try {
				render();
				paint();
			} catch (e) { // one rendering exception must not stop the polling: record it and refresh as usual next round
				if (window.console && console.warn) { console.warn('tailcoop render:', e); }
			}
			modeChanged();
			if (!U && curStatus().loggedIn && !document.hidden) { loadAux(); } // the state has arrived, so read the usage now instead of waiting for the 60-second timer
		}
		var state = tunnel().state || 'stopped';
		schedule(state === 'connecting' ? 3000 : (curStatus().enabled ? 8000 : 15000));
	}
	// The page moved from one mode to another (the service stopped, sign-in succeeded): the diagnostics card still holds the previous result, so run it again.
	function modeChanged() {
		var m = uiMode();
		if (m === lastMode) { return; }
		lastMode = m;
		loadDiag();
	}
	function auxLoop() {
		clearTimeout(auxTimer);
		auxTimer = setTimeout(function () { loadAux(); loadDiag(); auxLoop(); }, 60000);
	}
	// adopt: an rpc handed back the new state itself (sign-in, sign-out, connect, switch); repaint from it without waiting for the next poll.
	function adopt(st) {
		if (!st || typeof st !== 'object') { return; }
		seq++; // every poll reply in flight was sent before this state
		S = { status: st, console: (S && S.console) || '' };
		sig = '';
		render();
		paint();
		loadAux();
		loadDiag();
	}

	/* ---------- rendering ---------- */
	function render() {
		var m = uiMode(), s = curStatus();
		var next = [m, regionsKey(), (S && S.console) ? '1' : '0', s.version || '', (s.web && s.web.port) || '', m === 'guest' ? tab : ''].join('|');
		if (next === sig) { return; }
		// The sign-in card is repainted (the signature in the state changed: the exit list empties after sign-out, the console port changes, ...): what the user has typed,
		// the notice on screen and the input focus are put back as they were; a half-filled form must not be wiped.
		keepLogin = (m === 'guest' && sig.indexOf('guest|') === 0) ? loginForm() : null;
		sig = next;
		var html = '';
		if (m === 'err') {
			html = '<div class="tc-card"><div class="tc-h1">' + tr('无法连接软件中心接口') + '</div>' +
				'<div class="tc-sub">' + tr('无法读取状态：') + '<span id="tc_err">' + esc(lastErr) + '</span></div>' +
				'<div class="tc-bar"><button type="button" class="tc-btn pri" data-act="retry">' + tr('重试') + '</button></div></div>';
		} else if (m === 'down') {
			html = '<div class="tc-hero"><div class="tc-hero-l">' +
				'<div class="tc-pill err"><i class="tc-dot"></i><span>' + tr('服务未运行') + '</span></div>' +
				'<div class="tc-h1">' + tr('后台服务没有运行') + '</div>' +
				'<div class="tc-sub">' + tr('点一下启动；如果反复失败，请看下方「诊断」里的最近事件与原始日志。') + '</div></div></div>' +
				'<div class="tc-bar"><button type="button" class="tc-btn pri" data-act="start" id="tc_start">' + tr('启动服务') + '</button></div>';
		} else if (m === 'guest') {
			html = '<div class="tc-hero"><div class="tc-brand">' +
				'<img src="/res/icon-tailcoop.png" alt="TailCoop">' +
				'<div><b>TailCoop VPN</b><div class="tc-sub">' + tr('路由器上的 VPN 出口：全家设备共用，按出口切换，流量一目了然。') + '</div></div></div></div>' +
				loginCard();
		} else {
			var tiles = '', rs = s.regions || [], k;
			for (k = 0; k < rs.length; k++) {
				tiles += '<button type="button" class="tc-tile" data-act="region" data-code="' + esc(rs[k].code) + '"><b>' + esc(rs[k].label || rs[k].code) + '</b><span>' + esc(rs[k].code) + '</span></button>';
			}
			if (!tiles) { tiles = '<span class="tc-sub">' + tr('账号下还没有可用出口，请点「刷新」重新读取，或联系客服。') + '</span>'; }
			html = '<div class="tc-hero">' +
				'<div class="tc-hero-l"><div id="t_pill" class="tc-pill"><i class="tc-dot"></i><span id="t_pill_t">—</span></div>' +
				'<div class="tc-h1" id="t_h1">—</div><div class="tc-sub" id="t_sub">&nbsp;</div></div>' +
				'<div class="tc-hero-r"><div class="tc-rates">' +
				'<div class="tc-rate tc-down"><span><i>↓</i> ' + tr('下载') + '</span><b id="t_rxr">—</b></div>' +
				'<div class="tc-rate tc-up"><span><i>↑</i> ' + tr('上传') + '</span><b id="t_txr">—</b></div></div>' +
				'<div class="tc-sub" id="t_tot">&nbsp;</div></div></div>' +
				'<div class="tc-bar">' +
				'<button type="button" class="tc-btn pri" id="t_main" data-act="up">' + tr('连接') + '</button>' +
				(S.console ? '<button type="button" class="tc-btn" data-act="console">' + tr('打开控制台 ↗') + '</button>' : '') +
				'<span class="tc-spacer"></span><span class="tc-sub" id="t_auto"></span></div>' +
				'<div class="tc-card"><h3>' + tr('出口节点') + '</h3><div class="tc-tiles">' + tiles + '</div>' +
				'<div class="tc-bar tight"><span class="tc-sub" id="t_tiles_hint"></span><span class="tc-spacer"></span>' +
				'<button type="button" class="tc-btn" data-act="refreshexits" id="tc_exits">' + tr('刷新') + '</button></div></div>' +
				'<div class="tc-card"><h3>' + tr('流量') + '</h3><div class="tc-usage">' +
				'<div class="tc-usage-l" id="t_usage"><span class="tc-sub">' + tr('读取中…') + '</span></div>' +
				'<div class="tc-usage-r" id="t_devices"></div></div><div id="t_history"></div>' +
				'<div class="tc-bar tight"><span class="tc-spacer"></span><button type="button" class="tc-btn" data-act="usagerefresh" id="tc_usage">' + tr('刷新') + '</button></div></div>' +
				plansCard() + accountCard();
		}
		html += diagCard();
		$j('#tc_body').html(html);
		afterRender();
	}
	function regionsKey() {
		var rs = curStatus().regions || [], out = [], i;
		for (i = 0; i < rs.length; i++) { out.push(rs[i].code); }
		return out.join(',');
	}
	function loginCard() {
		return '<div class="tc-card"><h3>' + tr('登录 TailCoop') + '</h3>' +
			'<div class="tc-tabs">' +
			'<button type="button" class="tc-tab" data-act="tab" data-tab="email">' + tr('邮箱验证码') + '</button>' +
			'<button type="button" class="tc-tab" data-act="tab" data-tab="device">' + tr('母鸡账号') + '</button>' +
			'<button type="button" class="tc-tab" data-act="tab" data-tab="token">' + tr('令牌') + '</button></div>' +
			'<div id="tc_login">' + loginBody() + '</div>' +
			'<div class="tc-terms"><label class="tc-check"><input type="checkbox" id="tc_accept"> ' + tr('我已阅读并同意') + '</label>' +
			'<span id="tc_legal">' + legalLinks() + '</span></div></div>';
	}
	function loginBody() {
		if (tab === 'email') {
			return '<div class="tc-sub tc-hint">' + tr('输入邮箱接收 6 位验证码（10 分钟有效）。首次登录的邮箱自动注册。') + '</div>' +
				'<div class="tc-row"><div class="tc-row-l">' + tr('邮箱') + '</div><div class="tc-row-r">' +
				'<input class="tc-in" id="tc_email" type="email" placeholder="' + tr('邮箱地址') + '" autocomplete="off" data-enter="send">' +
				'<button type="button" class="tc-btn" data-act="send" id="tc_send">' + tr('发送验证码') + '</button></div></div>' +
				'<div class="tc-row" id="tc_code_row" style="display:none"><div class="tc-row-l">' + tr('验证码') + '</div><div class="tc-row-r">' +
				'<input class="tc-in tc-in-s" id="tc_code" type="text" inputmode="numeric" maxlength="6" placeholder="' + tr('6 位验证码') + '" autocomplete="one-time-code" data-enter="login">' +
				'<button type="button" class="tc-btn pri" data-act="login" id="tc_login_btn">' + tr('登录并激活') + '</button></div></div>' +
				'<div id="tc_login_msg"></div>';
		}
		if (tab === 'device') {
			return '<div class="tc-sub tc-hint">' + tr('在任意设备的浏览器打开链接，用母鸡账号登录后回到此页。') + '</div>' +
				'<div class="tc-row"><div class="tc-row-l">' + tr('设备码登录') + '</div><div class="tc-row-r">' +
				'<button type="button" class="tc-btn pri" data-act="devstart" id="tc_devstart">' + tr('开始登录') + '</button></div></div>' +
				'<div id="tc_dev_info"></div><div id="tc_login_msg"></div>';
		}
		return '<div class="tc-sub tc-hint">' + tr('备用：粘贴账号令牌（g_…）与订单号激活。') + '</div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('令牌') + '</div><div class="tc-row-r">' +
			'<input class="tc-in" id="tc_token" type="password" placeholder="' + tr('g_… 账号令牌') + '" autocomplete="off" data-enter="activate"></div></div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('订单') + '</div><div class="tc-row-r">' +
			'<input class="tc-in" id="tc_order" type="text" placeholder="' + tr('订单号（可留空 = 免费档）') + '" autocomplete="off">' +
			'<button type="button" class="tc-btn pri" data-act="activate" id="tc_activate">' + tr('激活') + '</button></div></div>' +
			'<div id="tc_login_msg"></div>';
	}
	function plansCard() {
		return '<div class="tc-card"><h3>' + tr('套餐与激活码') + '</h3>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('当前套餐') + '</div><div class="tc-row-r" id="t_plan"><span class="tc-sub">' + tr('读取中…') + '</span></div></div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('套餐目录') + '</div><div class="tc-row-r" id="t_cat"><span class="tc-sub">' + tr('读取中…') + '</span></div></div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('购买') + '</div><div class="tc-row-r" id="t_buy"><span class="tc-sub">' + tr('获取购买方式…') + '</span></div></div>' +
			'<pre class="tc-pre" id="t_guide" style="display:none"></pre>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('激活码') + '</div><div class="tc-row-r">' +
			'<input class="tc-in" id="tc_redeem" type="text" placeholder="' + tr('激活码（Telegram 购买后收到）') + '" autocomplete="off" data-enter="redeem">' +
			'<button type="button" class="tc-btn pri" data-act="redeem" id="tc_redeem_btn">' + tr('兑换') + '</button></div></div>' +
			'<div id="t_plan_msg"></div></div>';
	}
	function accountCard() {
		var s = curStatus();
		return '<div class="tc-card"><h3>' + tr('账号') + '</h3><table class="tc-kv">' +
			'<tr><td>' + tr('账号') + '</td><td>' + esc(s.label || s.deviceId || '—') + '</td></tr>' +
			'<tr><td>' + tr('设备') + '</td><td>' + esc(s.deviceName || '') + ' <span class="tc-mono">' + esc(s.deviceId || '') + '</span></td></tr>' +
			'<tr><td>' + tr('版本') + '</td><td>TailCoop ' + esc(s.version || '') + ' · ' + esc(s.platform || '') + '</td></tr>' +
			'</table><div class="tc-bar"><button type="button" class="tc-btn stop" data-act="logout" id="tc_logout">' + tr('退出登录') + '</button>' +
			'<span class="tc-sub">' + tr('退出会清除本机的登录凭据并断开隧道。') + '</span></div></div>';
	}
	function diagCard() {
		return '<div class="tc-card"><h3>' + tr('诊断') + '</h3>' +
			'<div class="tc-bar tight" style="margin-bottom:10px"><button type="button" class="tc-btn" data-act="recheck" id="tc_recheck">' + tr('重新检查') + '</button>' +
			'<span class="tc-sub" id="t_diag_at"></span></div><div id="t_diag"></div></div>';
	}
	// afterRender: after a full repaint restore the state other than input (tab, checkbox, countdown, device-code sign-in in progress) and fill in the data already read.
	function afterRender() {
		$j('#tc').find('.tc-tab').each(function () { $j(this).toggleClass('on', $j(this).attr('data-tab') === tab); });
		var cb = $j('#tc_accept');
		if (cb.length) { cb.prop('checked', accepted); }
		if (uiMode() === 'guest') {
			if (tab === 'email' && emailSentTo) {
				$j('#tc_code_row').show();
				note('#tc_login_msg', 'ok', tr('验证码已发送至 ') + emailSentTo + tr('，请查收邮件'));
			}
			if (tab === 'email' && resendLeft > 0) { resendTick(); }
			if (tab === 'device' && device) { drawDevice(true); }
		}
		paint();
		paintUsage();
		paintPlans();
		paintDiag();
		if (flash) { // redemption succeeded: keep the result in the plans card after the page is rebuilt
			note('#t_plan_msg', flash.kind, flash.text);
			flash = null;
		}
		if (keepLogin && uiMode() === 'guest') {
			restoreLogin(keepLogin);
		}
		keepLogin = null;
	}
	// loginForm / restoreLogin: remember the form before the sign-in card is repainted and put it back afterwards (see render).
	var keepLogin = null;
	function loginForm() {
		var ae = document.activeElement, box = $j('#tc_login_msg');
		return {
			values: ['#tc_email', '#tc_code', '#tc_token', '#tc_order'].map(function (sel) { return [sel, String($j(sel).val() || '')]; }),
			focus: (ae && ae.id && $j('#tc_login').find('#' + ae.id).length) ? ae.id : '',
			kind: box.length ? String(box.attr('class') || '').replace('tc-note', '').trim() : '',
			text: box.length ? String(box.text() || '') : ''
		};
	}
	function restoreLogin(k) {
		var i, e;
		for (i = 0; i < k.values.length; i++) {
			e = $j(k.values[i][0]);
			if (e.length && k.values[i][1]) { e.val(k.values[i][1]); }
		}
		if (k.text) { note('#tc_login_msg', k.kind, k.text); }
		if (k.focus) {
			e = document.getElementById(k.focus);
			if (e) {
				e.focus();
				try { e.setSelectionRange(e.value.length, e.value.length); } catch (x) { /* an old jQuery or an input type without selection support: the focus alone is enough */ }
			}
		}
	}

	function paint() {
		var m = uiMode(), s = curStatus(), t = tunnel();
		if (m !== 'user') { return; }
		var st = t.state || 'stopped';
		var pill = $j('#t_pill');
		if (!pill.length) { return; }
		var name = labelFor(curCode()) || t.region || s.regionLabel || s.regionCode || '';
		pill.attr('class', 'tc-pill');
		if (st === 'connected') {
			pill.addClass('ok');
			$j('#t_pill_t').text(tr('已连接'));
			$j('#t_h1').text(name || tr('已连接'));
			var parts = [];
			if (t.candidate) { parts.push(tr('端点 ') + t.candidate); }
			parts.push(tr('握手 ') + ago(t.handshakeAgeSec));
			parts.push(tr('混淆 ') + (t.obfs ? tr('开') : tr('关')));
			if (t.since) { parts.push(tr('自 ') + fmtTime(t.since)); }
			$j('#t_sub').text(parts.join(' · '));
		} else if (st === 'connecting') {
			pill.addClass('warn');
			$j('#t_pill_t').text(tr('连接中…'));
			$j('#t_h1').text(name ? tr('正在连接 ') + name : tr('正在连接…'));
			$j('#t_sub').text(t.lastError ? tr('最近错误：') + t.lastError : tr('等待首个握手…'));
		} else {
			if (t.lastError) { pill.addClass('err'); }
			$j('#t_pill_t').text(t.lastError ? tr('连接失败') : tr('未连接'));
			$j('#t_h1').text(name ? tr('出口：') + name : tr('选一个出口'));
			$j('#t_sub').text(t.lastError ? tr('最近错误：') + t.lastError : (s.enabled ? tr('开机自连已开启，等待连接。') : tr('点「连接」建立隧道。')));
		}

		// live rates: bytes received and sent between two consecutive polls
		var now = Date.now();
		if (st === 'connected' && prev.rx >= 0 && now > prev.at && t.rxBytes >= prev.rx && t.txBytes >= prev.tx) {
			var dt = (now - prev.at) / 1000;
			prev.down = prev.down * 0.4 + ((t.rxBytes - prev.rx) / dt) * 0.6;
			prev.up = prev.up * 0.4 + ((t.txBytes - prev.tx) / dt) * 0.6;
		} else if (st !== 'connected') {
			prev.down = 0;
			prev.up = 0;
			prev.rx = -1;
			prev.tx = -1;
		}
		if (st === 'connected') { prev.rx = t.rxBytes || 0; prev.tx = t.txBytes || 0; prev.at = now; }
		$j('#t_rxr').text(st === 'connected' ? fmtRate(prev.down) : '—');
		$j('#t_txr').text(st === 'connected' ? fmtRate(prev.up) : '—');
		$j('#t_tot').text(st === 'connected' ? tr('本次 ↓ ') + fmtBytes(t.rxBytes) + ' · ↑ ' + fmtBytes(t.txBytes) : '');

		var main = $j('#t_main');
		if (st === 'connected') {
			main.attr('class', 'tc-btn stop').attr('data-act', 'down').text(tr('断开'));
		} else if (st === 'connecting') {
			main.attr('class', 'tc-btn').attr('data-act', 'down').text(tr('取消连接'));
		} else {
			main.attr('class', 'tc-btn pri').attr('data-act', 'up').text(tr('连接'));
		}
		if (!main.data('pending')) { main.prop('disabled', busy); }
		$j('#t_auto').text(tr('开机自连：') + (s.enabled ? tr('开') : tr('关')));
		var cur = curCode();
		$j('#tc_body .tc-tile').each(function () {
			var isCur = $j(this).attr('data-code') === cur;
			$j(this).toggleClass('cur', isCur);
			$j(this).prop('disabled', busy);
			if (isCur && !$j(this).find('em').length) { $j(this).append('<em>' + tr('当前') + '</em>'); }
			if (!isCur) { $j(this).find('em').remove(); }
		});
		$j('#t_tiles_hint').text(st === 'connected' ? tr('点其它节点立即切换。') : tr('点节点设为出口，再点「连接」。'));
	}

	/* ---------- usage and plans ---------- */
	// Usage and purchase options come from the account service, so they are read rarely (every 60 seconds, after an action, on returning to the tab); the two calls run one after the other,
	// to keep few processes at a time on a weak router.
	// acctKey: who is signed in now. Usage and purchase options are read per account; when a sign-in, sign-out or account change happens while reading, the late data of the old account is dropped.
	function acctKey() {
		var s = curStatus();
		return (s.loggedIn ? '1:' : '0:') + (s.deviceId || s.label || '');
	}
	async function loadAux() {
		if (!S || !curStatus().loggedIn || document.hidden || auxBusy) { return; }
		auxBusy = true;
		var key = acctKey();
		var u, p;
		try { u = await rpc('usage', { days: 7 }, 30000); } catch (e) { u = { ok: false, error: e.message || String(e) }; }
		if (key !== acctKey()) { auxBusy = false; return; } // the account changed while reading (sign-out, sign-in again): this data does not belong to the current account
		U = u;
		paintUsage();
		try { p = await rpc('pay', {}, 30000); } catch (e) { p = { error: e.message || String(e) }; }
		if (key !== acctKey()) { auxBusy = false; return; }
		P = p;
		if (P && P.plans) {
			for (var i = 0; i < P.plans.length; i++) { PLAN[P.plans[i].planId] = P.plans[i].name; }
		}
		paintPlans();
		auxBusy = false;
	}
	function paintUsage() {
		var box = $j('#t_usage');
		if (!box.length) { return; }
		if (!U) { box.html('<span class="tc-sub">' + tr('读取中…') + '</span>'); return; }
		if (U.ok === false) {
			box.html('<span class="tc-sub">' + tr('用量读取失败：') + esc(U.error || tr('未知错误')) + '</span>');
			$j('#t_devices, #t_history').html('');
			return;
		}
		var pct = (U.quotaBytes > 0) ? Math.min(100, U.usedBytes / U.quotaBytes * 100) : 0;
		var cls = pct >= 85 ? ' err' : (pct >= 60 ? ' warn' : '');
		var h = '<div>' + tr('本周期') + ' <b style="font-size:16px">' + fmtBytes(U.usedBytes) + '</b>' +
			(U.quotaBytes > 0 ? ' / ' + fmtBytes(U.quotaBytes) : '') +
			(U.quotaBytes > 0 ? '<span class="tc-sub" style="float:right">' + pct.toFixed(0) + '%</span>' : '') + '</div>';
		if (U.quotaBytes > 0) { h += '<div class="tc-track"><div class="tc-fill' + cls + '" style="width:' + pct.toFixed(1) + '%"></div></div>'; }
		if (U.cycleEnd) { h += '<div class="tc-sub">' + tr('周期至') + ' ' + esc(String(U.cycleEnd).replace('T', ' ').slice(0, 10)) + '</div>'; }
		box.html(h);
		var devs = U.devices || [], d = '', i;
		for (i = 0; i < devs.length; i++) {
			d += '<tr><td>' + esc(devs[i].name || tr('设备')) + '</td><td class="num">↓ ' + fmtBytes(devs[i].rxBytes) + '</td><td class="num">↑ ' + fmtBytes(devs[i].txBytes) + '</td></tr>';
		}
		$j('#t_devices').html(d ? '<div class="tc-sub-h">' + tr('各设备用量') + '</div>' + table([tr('设备'), tr('下载'), tr('上传')], d, 'lrr') : '');
		var hs = (U.history || []).slice(-7), r = '';
		for (i = 0; i < hs.length; i++) {
			r += '<tr><td>' + esc(hs[i].label) + '</td><td class="num">↓ ' + fmtBytes(hs[i].rxBytes) + '</td><td class="num">↑ ' + fmtBytes(hs[i].txBytes) + '</td><td class="num">' + fmtBytes(hs[i].totalBytes) + '</td></tr>';
		}
		$j('#t_history').html(r ? '<div class="tc-sub-h">' + tr('最近 7 天') + '</div>' + table([tr('周期'), tr('下载'), tr('上传'), tr('合计')], r, 'lrrr') : '');
	}
	function paintPlans() {
		if (!$j('#t_plan').length) { return; }
		if (!P) { return; } // still reading: the "reading..." placeholder of the skeleton stays
		$j('#t_plan').text(planLine(curStatus()));
		var cat = $j('#t_cat'), buy = $j('#t_buy');
		if (P.error || P.ok === false) {
			cat.html('<span class="tc-sub">' + tr('套餐目录读取失败：') + esc(P.error || tr('未知错误')) + '</span>');
			buy.html('<span class="tc-sub">' + tr('购买方式读取失败：') + esc(P.error || tr('未知错误')) + '</span>');
			return;
		}
		if (P.plans && P.plans.length) {
			var r = '', i;
			for (i = 0; i < P.plans.length; i++) {
				var pl = P.plans[i];
				r += '<tr><td><b>' + esc(pl.name || pl.planId) + '</b></td><td>' + esc((pl.quota || '') + (pl.period ? ' / ' + pl.period : '')) + '</td><td class="num">' + esc(pl.price || '') + '</td></tr>';
			}
			cat.html(table([tr('套餐'), tr('流量 / 周期'), tr('价格')], r, 'llr'));
		} else {
			cat.html('<span class="tc-sub">' + esc(P.plansError || tr('暂无可购买的套餐')) + '</span>');
		}
		var b = '';
		if (safeURL(P.buyUrl)) {
			b += link(P.buyUrl, tr('去 Telegram 购买')) + '<button type="button" class="tc-btn" data-act="guide">' + tr('购买步骤') + '</button>';
		} else {
			b += '<span class="tc-sub">' + tr('购买入口暂未开放，请使用激活码。') + '</span>';
		}
		var methods = payMethods(P.telegram);
		if (methods) { b += '<span class="tc-sub">' + esc(methods) + '</span>'; }
		buy.html(b);
		$j('#t_guide').text(P.guide || '');
	}

	/* ---------- diagnostics ---------- */
	// The self-check, the recent events and the raw log are read one after the other. The daemon writes the events in the page's language; this only lays them out.
	async function loadDiag() {
		if (diagBusy || document.hidden) { return; }
		diagBusy = true;
		D = { loading: true };
		paintDiag();
		var d = {};
		try { d.checks = (await rpc('doctor', {}, 45000)).checks || []; }
		catch (e) { d.checks = [{ name: tr('自检'), ok: false, detail: e.message || String(e) }]; }
		try { d.events = await rpc('events', {}, 30000); } catch (e) { d.events = { error: e.message || String(e) }; }
		try { d.logs = await rpc('logs', { lines: 50 }, 30000); } catch (e) { d.logs = { lines: [] }; }
		d.at = Date.now();
		D = d;
		diagBusy = false;
		paintDiag();
	}
	function paintDiag() {
		var box = $j('#t_diag');
		if (!box.length) { return; }
		if (!D) { return; }
		if (D.loading) { box.html('<span class="tc-sub"><span class="tc-spin"></span>' + tr('检查中…') + '</span>'); return; }
		var r = '', cs = D.checks || [], i, bad = 0;
		for (i = 0; i < cs.length; i++) {
			if (!cs[i].ok) { bad++; }
			r += '<tr><td class="tc-tagcell"><span class="tc-tag ' + (cs[i].ok ? 'ok' : 'bad') + '">' + (cs[i].ok ? tr('正常') : tr('异常')) + '</span></td><td>' + esc(cs[i].name) + '</td><td>' + esc(cs[i].detail) + '</td></tr>';
		}
		var h = r ? table([tr('结果'), tr('检查项'), tr('说明')], r, 'lll') : '<span class="tc-sub">' + tr('没有拿到自检结果。') + '</span>';
		h += '<div class="tc-sub-h">' + tr('最近事件') + '</div><pre class="tc-pre" id="t_events"></pre>';
		h += '<details class="tc-details"><summary>' + tr('原始日志（守护进程的原样输出，未翻译）') + '</summary><pre class="tc-pre" id="t_rawlog"></pre></details>';
		box.html(h);
		var ev = D.events || {}, es = ev.events || [], lines = [];
		for (i = 0; i < es.length; i++) {
			lines.push((stamp(es[i].at) || '--:--') + '  ' + es[i].text + (es[i].again ? tr('（共 ') + (Number(es[i].again) + 1) + tr(' 次）') : ''));
		}
		$j('#t_events').text(ev.error ? tr('最近事件读取失败：') + ev.error : (lines.join('\n') || tr('（暂无事件）')));
		$j('#t_rawlog').text(((D.logs && D.logs.lines) || []).join('\n') || tr('（暂无日志）'));
		$j('#t_diag_at').text(tr('检查于 ') + stamp(D.at / 1000) + (bad ? ' · ' + bad + tr(' 项异常') : tr(' · 全部正常')));
	}

	/* ---------- sign-in (three methods, the same rpc as the LuCI page and the web console) ---------- */
	function switchTab(t) {
		if (t !== 'email' && t !== 'device' && t !== 'token') { return; }
		if (tab === t) { return; }
		tab = t;
		$j('#tc').find('.tc-tab').each(function () { $j(this).toggleClass('on', $j(this).attr('data-tab') === tab); });
		$j('#tc_login').html(loginBody());
		if (tab === 'email' && emailSentTo) {
			$j('#tc_code_row').show();
			note('#tc_login_msg', 'ok', tr('验证码已发送至 ') + emailSentTo + tr('，请查收邮件'));
		}
		if (tab === 'email' && resendLeft > 0) { resendTick(); }
		if (tab === 'device' && device) { drawDevice(true); }
	}
	function loginMsg(kind, text) { note('#tc_login_msg', kind, text); }
	function termsErr() { return accepted ? '' : tr('请先勾选同意服务条款'); }
	function resetLogin() {
		emailSentTo = '';
		resendLeft = 0;
		clearInterval(resendTimer);
		clearTimeout(devTimer);
		devTimer = null;
		device = null;
	}
	function resendTick() {
		clearInterval(resendTimer);
		var paintIt = function () {
			var b = $j('#tc_send');
			if (!b.length) { clearInterval(resendTimer); return; }
			if (resendLeft <= 0) { clearInterval(resendTimer); b.prop('disabled', false).text(tr('发送验证码')); return; }
			b.prop('disabled', true).text(resendLeft + tr(' 秒后可重发'));
			resendLeft--;
		};
		paintIt();
		resendTimer = setInterval(paintIt, 1000);
	}
	async function sendCode() {
		var email = String($j('#tc_email').val() || '').trim();
		var err = termsErr() || (!email ? tr('请输入邮箱地址') : '');
		if (err) { loginMsg('err', err); return; }
		setBusy('#tc_send', true, tr('发送中…'));
		loginMsg('', '');
		try {
			var r = await rpc('login-email-request', { email: email, acceptTerms: accepted }, 45000);
			emailSentTo = email;
			$j('#tc_code_row').show();
			$j('#tc_code').val('').focus();
			loginMsg('ok', tr('验证码已发送至 ') + email + tr('，') + Math.round((r.expiresIn || 600) / 60) + tr(' 分钟内有效'));
			resendLeft = 60;
			resendTick();
		} catch (e) {
			setBusy('#tc_send', false, tr('发送验证码'));
			loginMsg('err', e.message || String(e));
		}
	}
	async function emailLogin() {
		if (!emailSentTo) { loginMsg('err', tr('请先发送验证码')); return; }
		var code = String($j('#tc_code').val() || '').trim();
		var err = termsErr() || (code.length < 4 ? tr('请输入邮件中的验证码') : '');
		if (err) { loginMsg('err', err); return; }
		setBusy('#tc_login_btn', true, tr('登录中…'));
		loginMsg('', '');
		try {
			var st = await rpc('login-email-verify', { email: emailSentTo, code: code, acceptTerms: accepted }, 45000);
			resetLogin();
			toast('ok', tr('登录成功'));
			adopt(st);
		} catch (e) {
			setBusy('#tc_login_btn', false, tr('登录并激活'));
			loginMsg('err', e.message || String(e));
		}
	}
	async function deviceStart() {
		var err = termsErr();
		if (err) { loginMsg('err', err); return; }
		setBusy('#tc_devstart', true, tr('请稍候…'));
		loginMsg('', '');
		try {
			var r = await rpc('login-device-start', { acceptTerms: accepted }, 45000);
			device = { deviceCode: r.deviceCode, userCode: r.userCode, verificationUrl: r.verificationUrl, interval: r.interval || 5, deadline: Date.now() + (r.expiresIn || 600) * 1000 };
			setBusy('#tc_devstart', true, tr('等待完成登录…'));
			drawDevice(false);
			clearTimeout(devTimer);
			devTimer = setTimeout(deviceTick, 1000);
		} catch (e) {
			setBusy('#tc_devstart', false, tr('开始登录'));
			loginMsg('err', e.message || String(e));
		}
	}
	function drawDevice(resume) {
		var info = $j('#tc_dev_info');
		if (!info.length || !device) { return; }
		info.html('<div class="tc-row"><div class="tc-row-l">' + tr('第一步') + '</div><div class="tc-row-r">' + link(device.verificationUrl, tr('点此在浏览器打开登录页（或复制到手机）')) + '</div></div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('第二步') + '</div><div class="tc-row-r"><span>' + tr('输入验证码：') + '</span><span class="tc-code">' + esc(device.userCode) + '</span>' +
			'<button type="button" class="tc-btn" data-act="copy">' + tr('复制') + '</button></div></div>' +
			'<div class="tc-row"><div class="tc-row-l">' + tr('状态') + '</div><div class="tc-row-r" id="tc_dev_status"><span class="tc-sub"><span class="tc-spin"></span>' + tr('等待完成登录…') + '</span></div></div>');
		if (resume) { clearTimeout(devTimer); devTimer = setTimeout(deviceTick, 1000); }
	}
	async function deviceTick() {
		if (!device || uiMode() !== 'guest' || tab !== 'device') { return; }
		if (Date.now() > device.deadline) { deviceDone(tr('已超时，请重新开始')); return; }
		var r;
		try {
			r = await rpc('login-device-poll', { deviceCode: device.deviceCode, acceptTerms: accepted }, 45000);
		} catch (e) {
			deviceDone(e.message || String(e));
			return;
		}
		if (!device) { return; }
		if (r.pending) {
			clearTimeout(devTimer);
			devTimer = setTimeout(deviceTick, Math.max(1, device.interval) * 1000);
			return;
		}
		resetLogin();
		toast('ok', tr('登录成功'));
		adopt(r);
	}
	function deviceDone(text) {
		clearTimeout(devTimer);
		devTimer = null;
		$j('#tc_dev_status').html('<span class="tc-sub">' + esc(text) + '</span>');
		setBusy('#tc_devstart', false, tr('开始登录'));
	}
	async function tokenActivate() {
		var token = String($j('#tc_token').val() || '').trim();
		var order = String($j('#tc_order').val() || '').trim();
		var err = termsErr() || (!token ? tr('请输入令牌') : '');
		if (err) { loginMsg('err', err); return; }
		setBusy('#tc_activate', true, tr('激活中…'));
		loginMsg('', '');
		try {
			var st = await rpc('login-activate', { token: token, order: order, acceptTerms: accepted }, 45000);
			resetLogin();
			toast('ok', tr('激活成功'));
			adopt(st);
		} catch (e) {
			setBusy('#tc_activate', false, tr('激活'));
			loginMsg('err', e.message || String(e));
		}
	}

	/* ---------- redemption, sign-out ---------- */
	async function redeem() {
		var code = String($j('#tc_redeem').val() || '').trim();
		if (!code) { note('#t_plan_msg', 'err', tr('请输入激活码')); return; }
		setBusy('#tc_redeem_btn', true, tr('兑换中…'));
		note('#t_plan_msg', '', '');
		try {
			var r = await rpc('redeem', { code: code }, 45000);
			// The plan just changed: keep the result for the rebuilt page, then refresh every place that shows the plan (current plan, usage, exit list).
			// The reminder the service appends after the full stop is carried over as it is (a Chinese full stop, or ". " in English).
			flash = { kind: r.warn ? 'warn' : 'ok', text: tr('兑换成功：') + planName(r.planId) + tr('（') + r.durationDays + tr(' 天）') + (r.warn ? tr('。') + r.warn : '') };
			$j('#tc_redeem').val('');
			setBusy('#tc_redeem_btn', false, tr('兑换'));
			try { adopt(await rpc('status', {}, 30000)); } catch (e) { refresh(true); }
		} catch (e) {
			setBusy('#tc_redeem_btn', false, tr('兑换'));
			note('#t_plan_msg', 'err', e.message || String(e));
		}
	}
	async function logout() {
		if (!window.confirm(tr('确定退出登录？设备凭据将被清除，隧道断开。'))) { return; }
		setBusy('#tc_logout', true, tr('退出中…'));
		try {
			var st = await rpc('logout', {}, 45000);
			U = null;
			P = null;
			PLAN = {};
			toast('ok', tr('已退出登录'));
			adopt(st);
		} catch (e) {
			setBusy('#tc_logout', false, tr('退出登录'));
			toast('err', tr('退出失败：') + (e.message || String(e)));
		}
	}

	/* ---------- buttons ---------- */
	function onAct(ev) {
		ev.preventDefault();
		var el = $j(this), act = el.attr('data-act');
		if (act === 'console') {
			var port = (curStatus().web && curStatus().web.port) || 7788;
			window.open((S && S.console) ? S.console : ('http://' + window.location.hostname + ':' + port + '/'), '_blank');
		} else if (act === 'retry') {
			refresh(true);
			loadDiag();
		} else if (act === 'tab') {
			switchTab(el.attr('data-tab'));
		} else if (act === 'guide') {
			$j('#t_guide').toggle();
		} else if (act === 'recheck') {
			loadDiag();
		} else if (act === 'usagerefresh') {
			loadAux();
		} else if (act === 'refreshexits') {
			refreshExits();
		} else if (act === 'copy') {
			if (device) { copyText(device.userCode); toast('ok', tr('验证码已复制')); }
		} else if (act === 'send') {
			sendCode();
		} else if (act === 'login') {
			emailLogin();
		} else if (act === 'devstart') {
			deviceStart();
		} else if (act === 'activate') {
			tokenActivate();
		} else if (act === 'redeem') {
			redeem();
		} else if (act === 'logout') {
			logout();
		} else if (act === 'region') {
			if (busy) { return; }
			if (!curStatus().loggedIn) { toast('err', tr('请先登录 TailCoop 账号')); return; }
			if (el.attr('data-code') === curCode()) { return; }
			run('region', el.attr('data-code') || '');
		} else if (act === 'start' || act === 'up' || act === 'down') {
			if (!busy) { run(act, ''); }
		}
	}
	async function refreshExits() {
		setBusy('#tc_exits', true, tr('读取中…'));
		try {
			await rpc('regions', {}, 45000); // read the exit list from the service again and write it into the local state
			adopt(await rpc('status', {}, 30000));
			toast('ok', tr('出口列表已刷新'));
		} catch (e) {
			toast('err', e.message || String(e));
		}
		setBusy('#tc_exits', false, tr('刷新'));
	}
	// run: connect / disconnect / switch exit / start the service. While waiting, the button itself says what it is doing; the rpc "up" and "region"
	// return only once the tunnel is up (or has failed), hence the 60-second timeout.
	async function run(act, code) {
		busy = true;
		var main = $j('#t_main');
		var pending = { start: tr('启动中…'), up: tr('正在连接…'), down: tr('正在断开…'), region: tr('正在切换…') }[act];
		var held = $j('#tc').find('#t_main, .tc-tile, [data-act="start"]');
		held.prop('disabled', true);
		if (pending && main.length) { main.data('pending', true).text(pending); }
		else if (pending) { $j('[data-act="start"]').text(pending); }
		try {
			var r = (act === 'start') ? await rpc('start', {}, 30000) : await rpc(act, code ? { code: code } : {}, 60000);
			if (act === 'start') {
				toast('ok', tr('后台服务已启动'));
			} else if (r && r.ok === false) {
				toast('err', r.error || tr('操作失败'));
			} else if (act === 'region') {
				toast('ok', tr('出口已切换'));
			} else if (act === 'up') {
				toast('ok', (r && r.tunnel && r.tunnel.state === 'connected') ? tr('已连接') : tr('正在连接…'));
			} else if (act === 'down') {
				toast('ok', tr('已断开'));
			}
			if (act !== 'start' && r && r.ok !== false && r.tunnel) { adopt(r); } else { await refresh(true); }
		} catch (e) {
			toast('err', e.message || String(e));
			await refresh(true);
		}
		main.removeData('pending');
		held.prop('disabled', false);
		busy = false;
		paint();
		loadAux();
		loadDiag();
	}
	return { init: init, menu_hook: menu_hook };
})();
// The firmware's menu framework only knows the global menu_hook (it builds the tabs from it): the one global name this page deliberately provides.
window.menu_hook = tailcoopPage.menu_hook;
</script>
</head>
<body id="app" skin="ASUSWRT" onload="tailcoopPage.init();">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<table class="content" align="center" cellpadding="0" cellspacing="0">
	<tr>
		<td width="17">&nbsp;</td>
		<td valign="top" width="202">
			<div id="mainMenu"></div>
			<div id="subMenu"></div>
		</td>
		<td valign="top">
			<div id="tabMenu" class="submenuBlock"></div>
			<table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
				<tr>
					<td align="left" valign="top">
						<table width="100%" border="0" cellpadding="5" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle">
							<tr>
								<td bgcolor="#4D595D" colspan="3" valign="top">
									<div>&nbsp;</div>
									<div style="float:left;" class="formfonttitle">TailCoop</div>
									<div style="margin:30px 0 10px 5px;" class="splitLine"></div>
									<div class="tc" id="tc">
										<div id="tc_msg" class="tc-msg"></div>
										<div id="tc_body"><div class="tc-card"><span class="tc-spin"></span><span data-tc="正在读取 TailCoop 状态…">正在读取 TailCoop 状态…</span></div></div>
										<div class="tc-foot"><span data-tc="TailCoop 路由器客户端">TailCoop 路由器客户端</span><span data-tc="登录、连接、套餐与诊断都在本页完成；数据来自本机守护进程，状态每几秒自动刷新。">登录、连接、套餐与诊断都在本页完成；数据来自本机守护进程，状态每几秒自动刷新。</span></div>
									</div>
								</td>
							</tr>
						</table>
					</td>
					<td width="10" align="center" valign="top"></td>
				</tr>
			</table>
		</td>
	</tr>
</table>
</td>
<div id="footer"></div>
</body>
</html>

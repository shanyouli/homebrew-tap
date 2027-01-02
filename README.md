# Shanyouli Tap

## How do I install these formulae?

`brew install shanyouli/tap/<formula>`

Or `brew tap shanyouli/tap` and then `brew install <formula>`.

Or, in a [`brew bundle`](https://github.com/Homebrew/homebrew-bundle) `Brewfile`:

```ruby
tap "shanyouli/tap"
brew "<formula>"
```

### yabai 安装建议

>>> 如果你不想从最新的 commit 构建 yabai，建议直接使用官方仓库的 yabai

- 第一次安装
``` bash
brew install shanyouli/tap/yabai --HEAD
codesign -fs 'yabai-cert' $(brew --prefix yabai)/bin/yabai
```

- 后续更新

``` sh
# set codesigning certificate name here (default: yabai-cert)
export YABAI_CERT=

# stop yabai
# yabai --stop-service

# reinstall yabai (remove old service file because homebrew changes binary path)
# yabai --uninstall-service
brew reinstall shanyouli/tap/yabai
codesign -fs "${YABAI_CERT:-yabai-cert}" "$(brew --prefix yabai)/bin/yabai"

```

sudo 授权
``` sh
echo "$(whoami) ALL=(root) NOPASSWD: sha256:$(shasum -a 256 $(which yabai) | cut -d " " -f 1) $(which yabai) --load-sa" | sudo tee /private/etc/sudoers.d/yabai
```

## Formula

+ [MangoDisk CLI](https://mangodisk.app/): 安全优先的 macOS 磁盘清理命令行工具
+ [Mole](https://github.com/tw93/Mole): 命令行清理工具，可以用来取代 Tencent Lemon
+ [yabai](https://github.com/asmvik/yabai) 平铺窗口管理工具,主要是为了获取最新git 版本

## Casks

+ [AirBattery](https://github.com/lihaoyun6/AirBattery): 在Mac上获取你所有设备的电量信息并显示在Dock / 状态栏 / 小组件上! 
+ [Alexandria](https://github.com/btpf/Alexandria): ebook reader tools
+ [AstraGram](https://github.com/Kindness-Net/AstraGram-Desktop): 非官方 Telegram 桌面客户端。
+ [apprhyme](https://github.com/canxin121/app_rhyme) 音乐播放器支持 酷狗，网易云音源
+ [bilibili-video-downloader](https://github.com/lanyeeee/bilibili-video-downloader) bilibili downloader 
+ [bilikit](https://github.com/shiinayane/BiliKit-Mac): 原生第三方 bilibili 扩展
+ [ccx-desktop](https://github.com/BenedictKing/ccx): AI API 代理与协议转换网关
+ [chatmlx](https://github.com/johnmai-dev/ChatMLX) MLX 语言模型，来自 hugging face
+ [clashbar](https://github.com/Sitoi/ClashBar) 有一个 clash 客户端
+ [compressO](https://github.com/codeforreal1/compressO) 视频压缩工具
+ [cozy-reader](https://github.com/srsng/cozy-reader) epub reader, 目前版本0.1.19 无法工作
+ [DashPlayer](https://github.com/solidSpoon/DashPlayer): 看视频学习双语
+ [fmusic](https://github.com/wandercn/fmusic): 又一款 music
+ [Frame Player](https://github.com/frameplayer/frame-player): macOS 原生视频播放器（Frame Player 2 预发布版）
+ [Glim](https://github.com/glimapp/glim): 面向 AI 生成内容的多格式文件查看器，支持项目与数据文件
+ [GiliGili](https://github.com/mengdehong/GiliGili): Bilibili 视频播放与弹幕客户端（仅支持 Apple Silicon）
+ [GUI.for.SingBox](https://github.com/GUI-for-Cores/GUI.for.SingBox) singBox 客户端
+ [hammerspoon2](https://github.com/Hammerspoon/Hammerspoon2) hammerspoon 的重构版本基于 swift 和 js
+ [HatchZip](https://hatchzip.dev/): 就地解压大体积归档，只需为解压后的内容预留空间
+ [Kiri](https://github.com/libracoder/kiri): 虚拟机、容器与归档管理桌面应用
+ [launchpadder](https://github.com/Molay/LaunchPadder) launchpad 排序工具。
+ [lite-edit](https://github.com/arietan/lite-edit) 轻量级、快速代码编辑器
+ [Luvia](https://github.com/orbcast/luvia): 原生多端视频播放器，支持资源发现与媒体库

+ [Lyrimuse](https://github.com/Yudaotor/lyrimuse): Mac 桌面歌词：QQ音乐、网易云、酷狗、洛雪音乐逐字歌词，灵动岛、翻译、粤拼，LyricsX 替代
+ [Lino Browser](https://github.com/the-lino/LinoBrowser): 原生 WebKit 浏览器，支持 Space 隔离、按空间代理、扩展与 AI Agent
+ [macapk](https://github.com/kksimp/Mac.apk) 在 Apple Silicon Mac 上原生运行 Android 应用（非模拟器/虚拟机），仅支持 arm64，需 macOS 26.4+
+ [mind-map](https://github.com/wanglin2/mind-map) 思维导图
+ [Mister Download Manager](https://github.com/anefzaoui/misterdownloadmanager): 多连接下载管理器，支持 BitTorrent、磁力链接与视频下载（仅支持 Apple Silicon）
+ [mountmate](https://homielab.com/page/mountmate) 外接硬盘管理挂载管理工具
+ [MrRSS](https://github.com/WCY-dt/MrRSS) modern, cross-platform, and free AI RSS reader.
+ [msnip](https://github.com/xy-tuoren/MSni): 截图工具
+ [museeks](https://museeks.io/) music 播放器
+ [MyPlayerGO](https://github.com/WhiteBr1ck/MyPlayerGO): 桌面视频播放器与海报墙媒体库。
+ [NeriPlayer](https://github.com/cwuom/NeriPlayer-Desktop): macOS 音乐播放器，支持歌词与在线音乐源
+ [neovide-pure](https://github.com/neovide/neovide): neovim 的 GUI 工具，将 nvim 和 neovide 分离
+ [noda](https://github.com/woodti/noda): 诺达画板 (Noda) — 纯 Swift 原生 macOS 无限白板与架构画图工具
+ [Nomo](https://github.com/nomo-md/nomo): 原生 Markdown 编辑器，仅支持 Apple Silicon
+ [NotFinder](https://github.com/PendelinP/NotFinder): 支持双栏管理与文件夹比较的 Finder 替代工具
+ [OpenIDEA](https://openidea.sh/): 受 IntelliJ IDEA 启发、以 Rust 重写的 IDE
+ [nuclear-music-player](https://nuclearplayer.com/): 开源流媒体音乐播放器
+ [petrichor](https://github.com/kushalpandya/Petrichor) 本地音乐播放器
+ [piliplus](https://github.com/bggRGjQaUbCoE/PiliPlus) 第三方 bilibili
+ [Puncta](https://github.com/Wsz-h/Puncta): 自定义访达右键菜单，支持快速新建文件、图片批处理与批量重命名
+ [Quickrecorder](https://github.com/lihaoyun6/QuickRecorder) QuickRecorder 录屏工具
+ [Rayburst](https://github.com/AnInsomniacy/rayburst): 开源下载管理器，支持 HTTP、BitTorrent、HLS 与 DASH
+ [Rox](https://rox.music/): 原生音乐播放器与音频可视化工具
+ [RPCS3](https://rpcs3.net/) ps3 模拟器
+ [Runvitra](https://github.com/hjxwz123/Runvitra): 原生 macOS 任务管理器
+ [RustyFiles](https://github.com/gelenmedya/rustyfiles): 支持标签页、双栏与服务器连接的文件管理器（需 macOS 26+）
+ [Ryujinx](https://ryujinx.org/): switch 模拟器
+ [Shuffle](https://github.com/WizenPainter/shuffle): 支持本地、网络与远程文件的文件管理器

+ [snapbox](https://snapbox.app/): 依赖 ollama.app 的 ai 本地客户端， 可以使用 api
+ [spacepreview](https://spacepreview.likh.cn/): 空格键文件预览工具，临时签名未公证，首启需放行 Gatekeeper
+ [spotube](https://github.com/KRTirtho/spotube): 使用 youtube 作为后端源的音乐播放器
+ [stillcolor](https://github.com/aiaf/Stillcolor) 外置显示屏闪烁，修复工具
+ [SwiftMTP](https://github.com/Neighbor-Z/SwiftMTP): macOS 上的 Android 文件传输工具，支持 AI 功能
+ [tmexclude](https://github.com/PhotonQuantum/tmexclude): macos 官方备份工具过滤设置
+ [Tangentry](https://github.com/mu-zi-lee/Tangentry): 本地优先的多平台内容阅读与笔记工具（仅支持 Apple Silicon）
+ [Torto](https://github.com/TortoTech/torto): 本地优先的电子书阅读器，提供专注阅读模式
+ [uPic](https://github.com/gee1k/uPic): 图床管理工具，最新版需要自己编译
+ [vproxy](https://github.com/mateo-ki/vproxy): 跨平台代理工作站，支持订阅解析、多内核与 HTTP API

+ [warden](https://github.com/SidhuK/WardenApp)
+ [WindInput](https://github.com/huanfeng/WindInput): macOS 输入法
+ [Zyplayer](https://github.com/Hiram-Wong/ZyPlayer): 跨平台桌面端视频资源播放器,免费高颜值. 
+ [Ziplyn](https://github.com/Astral-Yang/ziplyn): 桌面端压缩包管理与预览工具（仅支持 Apple Silicon）


## 部分安装脚本来源

Thanks.

+ [KRTirtho/homebrew-apps: Tap for hosting my app's Casks and formulas](https://github.com/KRTirtho/homebrew-apps/tree/main)
+ [lihaoyun6/homebrew-tap](https://github.com/lihaoyun6/homebrew-tap/tree/master)
+ [dwarvesf--homebrew-tap](https://github.com/dwarvesf/homebrew-tap)
+ [shiinayance-tap](https://github.com/shiinayane/homebrew-tap/blob/main/README.md): bilikit 脚本来自这里
+ [xy-tuoren-msnip](https://github.com/xy-tuoren/MSnip/blob/main/Casks/msnip.rb): msnip 脚本来自这里

## archive
+ [aural](https://github.com/kartik-venugopal/aural-player): 音乐播放器，开发者不再维护
+ [cc-switch](https://github.com/farion1231/cc-switch) The All-in-One Manager for Claude Code, Codex, Gemini CLI, OpenCode & OpenClaw
+ [Calibre](https://calibre-ebook.com/dist/osx): 电子书阅读管理工具
+ [chatgpt](https://github.com/lencx/ChatGPT): lencx chatgpt 客户端
  - 官方已存在对应包，且长期未更新，故归档
+ [cherry-studio](https://github.com/kangfenmao/cherry-studio) AI chat 客户端
+ [Clash.Verge](https://github.com/clash-verge-rev/clash-verge-rev): clash 客户端
+ [FlClash](https://github.com/chen08209/FlClash): clash 客户端
  - 存在多个 clash 客户端，仅保留一个正在使用的，故归档
+ [GUI.for.Clash](https://github.com/GUI-for-Cores/GUI.for.Clash) clash 客户端
  - 同上，仅保留一个正在使用的 clash 客户端，故归档
+ [LyricsX](https://github.com/MxIris-LyricsX-Project/LyricsX): 歌词显示工具(每次更新都需要使用 regx 重新匹配 version，另外 Lyrimuse 是个不错的替代工具)
+ [NextChat](https://github.com/ChatGPTNextWeb/ChatGPT-Next-Web): A cross-platform ChatGPT/Gemini UI 
  - 它自2.16.0 版本后没有提供对应的 app 下载包
+ [SimpleLive](https://github.com/xiaoyaocz/dart_simple_live): 简简单单的看直播
  - 对应的安装包需要自己编译
+ [readest](https://github.com/readest/readest) Readest is a modern, feature-rich ebook reader, 目前官方源已经存在该包
+ [Tinycast](https://github.com/abue-ammar/tinycast) 官方已经存在，原生 macOS 启动器（Raycast 替代），内存占用低于 100 MB，仅支持 arm64
+ [vicinae](https://vicinae.com/): 官方已经存在，Raycast 的替代工具
+ [VimMotion](https://github.com/dwarvesf/VimMotionApp): 用键盘访问 macOS UI 元素，灵感来自 vim-easymotion & avy-mode
  - 上游仓库 dwarvesf/VimMotionApp 已删除（404），无可用下载源，故归档
+ [wiliwili](https://github.com/xfangfang/wiliwili): bilibil 第三方工具,piliplus 取代
+ [Winc](https://github.com/DEEIX-AI/Winc): Rust 实现的原生代码编辑器(目前官方源已经存在该包)

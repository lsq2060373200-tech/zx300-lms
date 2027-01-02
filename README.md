# ZX300A LMS

让 Sony NW-ZX300A（Walkman One / ZX300 Remix 基础）作为 **原生 Lyrion Music Server（LMS）播放器** 工作的独立组件仓库。

设备上的 `lms-player` 注册为 SlimProto 播放器 `ZX300A-LMS`；LMS 只负责选曲、队列和控制，音频由**库存 Sony PlayerService 直接读取 LMS 的带长度曲目 URL**，经现有桥接与 Sony 引擎解码播放。没有本地转码、没有本地 HTTP 代理、没有音频落盘、不运行 LMS 服务端。

本仓库只收集 LMS 相关代码与说明，**不包含 ZX300 Remix 主体**（Launcher、音效、网易云、WebDAV、WiFi 控制、QML 注入宿主等仍来自 Remix 基础）。

## 架构

```text
LMS（SlimProto :3483 / JSON-RPC :9000）
  ├─ SlimProto + JSON-RPC ──> lms-player ── Unix socket ──> libzx300_player_bridge.so
  │                                                           (HgrmMediaPlayerApp)
  │                                                           └─ 库存 PlayerService / SoundService
  ├─ JSON-RPC（状态/队列/搜索/控制） ──> QML SonyLmsEntry（注入 sony-cloud-body.js）
  ├─ QML 读取 /tmp/lms-player.status（state/battery/screen）
  ├─ QML ── bridge HTTP :18756（/lms-status、/lms-volume、/lms-* 音效）
  └─ QML ── zxdav WiFi HTTP :18084（按需连接；熄屏未播放 60s 断开）
  └─ QML ── ztctl HTTP :18090（主页图标手动启停 ZeroTier；仅 LMS）
  └─ QML ── lms-player HTTP :18091（LMS 采样率上限；44.1–192k 可选）
```

- LMS 播放器能力声明按顺序为 `dsf,dff,wav,alc,flc,mp3`；顺序会影响 LMS 选的转码配置，`flc` 必须排在 `aif` 前。
- `lms-player` 负责 SlimProto 会话、当前曲目 id/扩展名查询、`TAKEOVER`、实体媒体键，以及 `/tmp/lms-player.status` 的 `state`/`battery`/`screen` 字段；不接收/不落盘音频、不提供本地 HTTP 代理、不运行 LMS 服务端。主路径用 LMS 的 `/music/<id>/download`（带 `Content-Length`）让库存引擎原生播放；这不是设备下载功能。
- `QML SonyLmsEntry`（注入 Remix 的 `sony-cloud-body.js`）负责主页、设备端曲库/搜索、播放页、队列、歌词、音效/WiFi 设置、播放状态与电池/规格显示；数据来自 LMS JSON-RPC、`/tmp/lms-player.status` 和 bridge HTTP。音频规格标签使用 LMS `status` 的 `o/r/T/I` 字段（type/bitrate/samplerate/samplesize）。
- LMS 的 `/stream.mp3` 没有 `Content-Length`，库存 PlayerService 会在结尾前约 5.4 秒停住；因此只在明确失败或格式不能原生解码时回退到它。原生 TAKEOVER 后 5 秒无进度也会自动回退。
- 进度条 Seek：LMS 停流后以新的 `startOffset` 重启流；`lms-player` 读取 `status.time`，在 `TAKEOVER` 上带 `start=<ms>`，bridge 在第一次 `Play` 前先 `SeekTime` 到该位置，并把 STAT elapsed 换算成相对值；之后只做位置确认，只有 bridge 没有接受 `start` 时才退化为补发 `SEEK`。设备重启/断线重连续播也走同一路径。
- 曲尾由 `lms-player` 的 `finish_track()` 依据 bridge 的 `cur/total` 判定，并向 LMS 先发 `STMd` 再发 `STMu`（`STMu` 才是正常曲尾，Song Mix 依赖它）；新曲 TAKEOVER 后先等待 bridge 不再返回上一首的 `cur==dur`，避免连跳两首。
- 主页入口右侧（空网格位）有手动 **ZeroTier** 图标：仅用于 LMS 网络，默认关闭，不接文件共享，也不接管默认路由；细节见下方 [ZeroTier（手动，仅 LMS）](#zerotier手动仅-lms)。
- 设置页（`qml/SonyLmsEntry.qml`）：主页提供“音效”、独立 WiFi 选择和“带宽优化”采样率上限；带宽优化默认关闭（原生 384kHz），可选 44.1–192kHz，不做 DSD/格式转换。音效页是单页滚动（DSEE HX、直接源、动态音量均衡、均衡器/10 段增益、DC 相位、黑胶），使用 LMS 独立档案 `fx-lms`，与 Walkman 主系统、网易云 `fx-cloud` 分开保存；播放 LMS 时自动切到该档案，离开恢复主系统。WiFi 页复用 File Sharing 的 `zxdav` 接口，进入按需联网；离开立即断开，熄屏且未播放 60 秒也会断开，亮屏/恢复播放自动重连。

更详细的设计、格式矩阵与限制见 [docs/LMS_PLAYER.md](docs/LMS_PLAYER.md)。

## 目录

```text
lms-player/lms_player.cpp        SlimProto 控制端（独立可执行文件）
bridge/zx300_player_bridge.cpp   桥接库源码快照（来自 ZX300 Remix，含 LMS format 支持）
bridge/playerservice_abi.hpp     Sony PlayerService ABI 头（编译 bridge 用）
bridge/stock_effect_abi.hpp      音效 ABI 头（编译 bridge 用）
bridge/zx300_bridge_ctl.c        bridge 协议测试 helper（可选）
qml/SonyLmsEntry.qml             Remix LMS 入口、曲库/搜索、播放页、队列、设置与状态显示（需注入 sony-cloud-body.js）
zerotier/ztctl.c                 ZeroTier root 手动启停控制服务（127.0.0.1:18090）
zerotier/README.md               ZeroTier 安装、网络、手动开关与验证记录
docs/LMS_PLAYER.md               详细设计与格式/验证说明
scripts/build.sh                 构建脚本（adapter + bridge + bridge-ctl）
```

## 设备端曲库 UI（2026-12-31）

无头主页的“音乐”卡片可点击进入设备端曲库 UI，无头主页仍是默认入口：

- 随机专辑、最近更新、播放列表、专辑；专辑在曲库中以缩略图展示，点专辑进入专辑详情（含曲目列表、播放全部、单曲点播）。
- 最近更新页只取最新 200 张；**最近更新/全部专辑按一行 3 个、共 4 行、每页 12 张**（最近 17 页、全部专辑 142 页）；播放列表和搜索结果仍每页 10 条；均带上一页/下一页和 ±10 页翻页。
- 曲尾协议：自然结束时 `lms-player` 先发 `STMd` 再发 `STMu`。`STMd` 只表示解码器 ready，`STMu` 才是当前曲正常结束；只发 `STMd` 时 LMS 会继续把已结束曲目当作 playing，RandomPlay 的 DSTM Song Mix 占位 `randomplay://track` 到尾不展开。补 `STMu` 后 Song Mix 自动展开，普通队列自然切歌也已验证。随后修复了新曲 TAKEOVER 后 bridge 仍短暂返回上一首 `cur==dur` 导致的连跳两首：接管成功时记录旧末端值，在 bridge 上报新位置前不判定曲尾；`STMd`+`STMu` 保持不变（Song Mix 展开依赖它）。
- 封面使用 LMS 自带的缩放接口 `cover_<size>x<size>.jpg`，并合并为两档共享缩略图：专辑卡片/网格、专辑详情共用 `cover_132x132`；搜索结果、歌单/曲目/队列、迷你播放器共用 `cover_68x68`；播放页使用 `cover_400x400` 且 `Image.cache:false`。缩略图仍由 Qt 图片缓存复用，不再下载原图，也不做 400px 跨尺寸去重。`LmsCover` 在 `Image.Loading` 时显示占位遮罩，失败按 1s/3s/6s 自动重试 3 次，仍失败显示 ↻；无持久化缓存。
- 卡片和列表文字同步放大：专辑卡片标题/艺术家 16/13，歌单与搜索行标题 20/19、副标题 14，曲库各分区标题 19，列表行高相应增加。
- 播放页使用 400px 封面，上一首/播放暂停/下一首为 Canvas 图标（网易云造型），模式/队列仍为按钮；音量条贴底；歌词移到封面上，以半透明深色层显示并保留同步高亮；点封面切换显示/隐藏，默认隐藏（每次进入 LMS 页面重置）。歌词请求带 `timestamps:1`（要求 LMS 返回带时间戳歌词；本机 Daphile 的 MusicArtistInfo 插件可返回带时间戳 LRC）。
- 最近更新/全部专辑/搜索的分页页码可点击；点击后弹出数字键盘，输入页码跳转（超出页数会夹到最后一页）。播放列表仍 10 条/页。
- 实体媒体键：`lms-player` 监听实际机身按键设备 `icx_key`（`KEY_ENTER`=暂停/播放、`KEY_RIGHT`=下一首、`KEY_LEFT`=上一首）和 `WMPORT`（`KEY_PLAYPAUSE` / `KEY_NEXTSONG` / `KEY_PREVIOUSSONG`）。LMS 活跃时对两个设备做 `EVIOCGRAB` 独占，采用与网易云 launcher 相同的本地接管方式：媒体键转 LMS；音量键（`KEY_VOLUMEUP`/`KEY_VOLUMEDOWN`）通过 bridge `/lms-status` 读取当前音量并调 `/lms-volume`（有线步进 1、蓝牙步进 4）；`HOLD`（`KEY_H`=35）由 lms-player 自己记录并写 `/tmp/lms-hold`（0644），bridge 在 `/lms-status` 输出 `hold`，LMS 页面显示 HOLD 遮罩并锁定触摸；抓取期间其余 icx/WMPORT 键全部忽略，库存 daemon 收不到任何媒体/音量/HOLD 键。cloud 短暂变 0 时保留抓取 3 秒；同一动作 350ms 去抖。bridge 同时在 cloud 活跃时拦截库存 `ChangePlayState`（返回失败）、`Suspend`/`Resume`、`NextTrack`/`PrevTrack`/`NextGroup`/`PrevGroup`；LMS 不活跃时全部透传。
- 无头主页也保留音量条。
- 搜索模式：专辑 / 艺术家 / 单曲三个分类，每页 10 条；专辑结果进入专辑详情，艺术家进入艺术家页（专辑 + 单曲），单曲直接播放。设备没有系统输入法，搜索键盘内置拼音候选表和英文模式；拼音候选表基于当前曲库汉字生成（当前库外的生僻字可能不在候选表），目前没有假名/其他文字的专用输入键盘。
- 页面返回按钮已下移到 y=40，以避开顶部在 ADB 合成触摸下不响应的区域。
- 退出 LMS 页释放播放器：点击右上角“返回”关闭页面时，若 LMS 正在播放或暂停，QML 向 LMS 发送 `stop`；`lms-player` 收到 `strm q/f` 后 `close_stream(true)` → bridge `RESTORE`，释放 Sony PlayerService/PCM；同时按原逻辑断开 WiFi。这样网易云 `/open` 的 `audio_idle()` 检查可通过。重新进入 LMS 需重新播放，队列保留。

## 电池显示与省电（2027-01-01）

- **顶部电池（无头主页 + 全部 LMS UI 共用）**：`lms-player` 每 10 秒读取 `/sys/class/power_supply/battery/capacity`，并把 `battery=` 和 `screen=`（来自 `/sys/class/leds/lcd-backlight/brightness`，0=熄屏）写入 `/tmp/lms-player.status`；QML 右上角电池图标与百分比从该状态读取，采样/平滑参考网易云（亮屏立即采样，大跳变≥5%直接对齐，小变化按 10 秒节奏收敛）。无头模式下状态文件同样含 `battery=`/`screen=`，不依赖页面也能读到。电池和屏幕状态统一由 lms-player 采样，避免 QML 直接读 sysfs。
- **QML 省电**：删除 200ms 全树 `refreshPaint` 定时器；状态刷新按当前状态自适应（播放中 1s、UI 暂停 2s、无头主页静止 3s，且只取一次 `status` 驱动重绘）；音量/HOLD `readFx` 仍 1s；队列完整 100 首最多 3s 取一次，其余时间只取当前曲/当前索引；进度/歌词 250ms ticker 仅在播放页+播放+亮屏时运行（不依赖是否有歌词）；WiFi 已连接且不在 WiFi 面板时 10s 查一次，面板/连接中/未连接 2s；熄屏时除每秒读一次 `lms-player.status` 以识别唤醒和空闲外，其余轮询与重绘全部停止。
- **WiFi 空闲（参考网易云）**：页面打开按需连接；熄屏且非播放状态持续 60 秒调用 `wifi/off`，亮屏/恢复播放时调用 `wifi/on`；熄屏播放不触发。已实测：熄屏暂停 65s 后 WiFi down、亮屏 15s 内重连；熄屏播放 68s 保持 connected。离开 LMS 页面仍立即断开（原行为）。
- **lms-player/bridge 收敛**：bridge `STATUS` 增加 500ms 共享缓存（按键线程、主循环、finish 判定共用），按键线程 poll 超时 500ms；bridge 状态日志 2s 节流；状态日志 10s 内无增长。`finish_track` 在 TAKEOVER 时记录旧 bridge 末端值，直到 bridge 不再返回该旧值才允许判尾，修复 `STMd`+`STMu` 连跳两首。
- **验证**：普通队列自然切歌 index 8→9 仅进一首；11 项队尾 Song Mix 占位仍自动展开为 10 首；无头主页与曲库顶部电池显示正常（100%）；bridge STATUS/按键/播放流程无回归。

## 播放页控件与进度（2027-01-01）

- 顶部电池图标由 y=2 下移到 y=10，避开屏幕边缘。
- 播放页的上一首、播放/暂停、下一首改为 Canvas 图标（造型参考网易云：三角+竖条、双竖条、三角），播放页保留圆形按钮；曲库底部迷你播放栏的播放/暂停和下一首也使用同一套图标。
- 播放页顶部左侧增加纯文字音频规格标签（与右上角电池同高，无底色/描边）：LMS `status` 使用 `tags:o`（`type`）、`tags:r`（`bitrate`）、`tags:T`（`samplerate`）和 `tags:I`（`samplesize`），显示 `格式 采样率/位深 码率`，例如 `FLAC 48kHz/24bit 1850 kbps VBR`；无数据时隐藏。采样率≥44.1kHz 且位深≥24bit 时文字为金色，否则白色；DSF/DFF/DSD 始终金色，且不显示码率（例如 `DSF 2822.4kHz/1bit`）。
- 播放页按键整体下移 16px（中央 608→624、上一首/下一首 618→634、模式/队列 630→646），透明命中区同步下移，和进度条/时间行拉开间距；仍不遮挡底部音量条。
- 播放/暂停按下后图标立即切换：先本地乐观更新，再发 LMS 命令；命令确认前和 1200ms 保护窗口内忽略轮询回写，失败则恢复原状态。实测点击后 0.25s 截图已切换，2s 后不回弹。
- 进度数字改为 250ms 本地平滑推进，不依赖歌词是否存在；LMS 轮询只在暂停、切歌或偏移超过 2 秒时纠偏，避免每秒回写造成数字倒退/跳变。连续帧实测 1:04→1:04→1:05→1:05。

## 采样率上限与原生 DSD（2027-01-01）

- `lms-player` 的 HELO 默认上报 `MaxSampleRate=384000`，编码仍为 `dsf,dff,wav,alc,flc,mp3`；**不做 DSD 转 PCM，也不做 FLAC/WAV/PCM 格式选择**。DSD 继续原生输出。
- LMS 页面“设置”区新增“带宽优化”独立一行。页面可选上限：`44.1 / 48 / 88.2 / 96 / 176.4 / 192 kHz`；“关闭”表示原生 384kHz。开启后由 LMS 服务端对高于上限的 PCM 重采样；DSD 不受该上限限制。
- 上限由 `lms-player` 的 HELO 控制。新增本机控制口 `127.0.0.1:18091`：`GET /max-rate` 查询，`GET /max-rate?value=<rate>` 设置；修改后立即重连 LMS 并重新发送 HELO，当前播放可能中断。
- 设置保存在 `/data/rockbox-zx300/lms-max-rate`；删除文件或设为 `384000` 即恢复原生上限。
- 实测：352.8kHz DXD FLAC（track 27231，LMS `samplerate=352800`、`samplesize=24`）走原生 `format=flac` TAKEOVER；DSD256（track 28933，DSF 头采样率 `11289600`）走原生 `format=dsf` TAKEOVER。当前曲库没有 384kHz PCM 样本，因此 384kHz 上限通过 HELO 与 352.8kHz 曲目间接验证。

## 息屏换曲与 AutoSleep（2027-01-02 更正）

- 此前“播放中息屏后停止/无法唤醒”曾被误归因于 LMS 缺少播放唤醒锁；`lms-player` 的 `zx300_lms_playback` 相关代码已全部撤回。
- 实际原因：Remix QML probe 的 `power-sync` 只在播放状态变化时通知 Sony PlayState；第一首结束自动切歌时底层 PlayerService 重建，通知未重申，AutoSleepTimer 约 10 秒后关闭播放器并卡住唤醒。
- 修复在 Remix probe：云播放中每 2 秒重申一次 PlayState。用户确认两首连播、播放中息屏和电源键唤醒均正常。

## 播放列表封面（2027-01-02）

- 原因：播放列表首屏封面依赖 Repeater/ListView delegate 的 `Component.onCompleted` 一次性请求；曲库首屏同时启动多个专辑/播放列表 RPC 时可能超时，失败后没有重试，delegate 被复用时也不会重绑，因此往往要进入“全部”重新创建 delegate 才显示。
- 修复：首曲封面改为按 playlist ID 缓存的串行队列，逐条请求 `playlisttracks` 取首曲艺术图；失败最多重试 3 次（2 秒间隔）。首屏与“全部播放列表”共用缓存；delegate 只绑定封面 ID，不再发一次性请求。
- 验证：用户确认首屏“播放列表”区域已能直接显示封面，无需进入“全部”。

## ZeroTier（手动，仅 LMS）

参考机加装可选的 ZeroTier，仅用于 LMS 网络可达性；**不改变文件共享/WebDAV，也不接管默认路由**。

- 入口：Sony 主页 LMS 右侧空网格位新增 **ZeroTier** 图标。关闭时为灰色；**启动中**和**已启用**时圆环与“ZT”文字使用 `#83dfc6`，与 LMS 图标同色；启动中显示“处理中…”，启用后显示 IPv4（如 `10.211.13.22`），未授权/未取到地址时显示对应状态。
- 手动：开机只启动 root helper `ztctl`，**不启动 `zerotier-one`**；守护进程只由主页图标启动/停止，LMS 页面打开/关闭不自动启停，也没有 watchdog 自动拉起。ZeroTier 守护进程运行期间，隧道维持/重连由 ZeroTier 自己负责。
- 网络：ZeroTier 1.8.9；自定义 `planet`（SHA-256 `e8b69b6c356f09a0b91c98ad132b150cf4691642b03d3948bdea074c862fad9b`）；网络 `d2f9778bf02036c8`；节点 `103508e275`；`allowDefault=0`。实测默认路由仍为 `wlan0`，仅增加 `10.211.13.0/24 dev zt*`，设备地址 `10.211.13.22/24`。
- 服务端：二进制和 helper 在 `/system/vendor/rockbox-zx300/zerotier/`；数据在 `/data/zerotier-one/`；`ztctl` 监听 `127.0.0.1:18090`，提供 `/status`、`/start`、`/stop`。helper 由 `remix-boot.sh` 启动（只启动 helper，不启动 daemon），并确保 `/dev/net/tun -> /dev/tun`。
- 未修改 `zxdav` 或 WebDAV；文件共享仍只走原来的 WiFi 局域网路径。详细安装步骤、helper 协议与验证记录见 [zerotier/README.md](zerotier/README.md)。

## 与 ZX300 Remix 的关系

**ZX300 Remix 主仓库自 2026-12-31 的 `31ea769` 起已移除 LMS 代码和入口**（`lms-player`、`SonyLmsEntry.qml`、`docs/LMS_PLAYER.md`、`sony-cloud-entry.sh` 启动块、QML 构建注入、bridge 的 `format=<ext>` 支持）。本仓库是 LMS 代码的独立归属。当前设备仍保留 LMS 安装，且 `sony-cloud-body.js` 已更新为 Remix `b77fae4` 宿主 + 本仓库当前 QML 的构建结果（634,024 字节，SHA-256 `19956f37504e410fa75b6778e1323050566ea330376d330377b5fabe3b8f6a16`），其中包含本仓库最新设置页/音效/WiFi/曲库代码及主页 ZeroTier 手动图标。

本仓库不重新实现 Remix 基础，设备上仍需要有：

- `HgrmMediaPlayerApp` 内的 bridge 加载机制（`hgrm-bridge-launch.sh` 预载 `libzx300_player_bridge.so`）；
- QML 宿主与 `sony-cloud-body.js`（拆分前设备上的该文件仍带有 LMS 入口；重装/重建 Remix 后不再包含）；
- 按需 WiFi 控制（`zxdav`）——入口页面的联网/断网仍复用 Remix 的本地控制接口。

Remix 重建后要让 LMS 重新出现，需要额外恢复两项设备侧集成（仓库本身不再提供）：把 `qml/SonyLmsEntry.qml` 注入 `sony-cloud-body.js`，以及让 `sony-cloud-entry.sh` 启动 `network/lms-player`。这两处在拆分前的 Remix 历史（`ae2af24`）里可以找到；本仓库目前只保存 QML、adapter 和 bridge 源码，不包含自动注入器/安装器。bridge 需使用带 `format=<ext>` 支持的版本（本仓库 `bridge/` 快照）。

`bridge/zx300_player_bridge.cpp` 是 ZX300 Remix bridge 的快照，LMS 相关的行为改动是 `TAKEOVER <url> format=<ext> [start=<ms>] [source=lms|cloud]`：通用扩展名支持（`build_cloud_sequence` 使用该 hint），`start=<ms>` 在 Pause 之后、Play 之前先 `SeekTime`，以及 `source=lms` 时切换到独立音效档案 `fx-lms`。ZX300 Remix `31ea769` 之后的 bridge 不再包含这些支持，因此在这个版本之后需要本仓库的 bridge 快照（或自行加回该改动）；详见 [bridge/README.md](bridge/README.md)。

## 构建

依赖：

- ARM C++17 工具链（参考设备测试用 `/opt/zx300-toolchain/bin/zx300-g++`）；
- 构建 bridge 需要目标设备的 Sony sysroot 与 Sony 动态库（`libPlayerServiceClient`、`libPlayerServiceClientUtil`、`libpstcore`、`libjson`）；它们**不包含在本仓库**，需自备；
- 仅构建 `lms-player` 只需要 C++17 工具链和 pthread。

```sh
CXX=/opt/zx300-toolchain/bin/zx300-g++ \
SONY_SYSROOT=/path/to/device-sysroot \
SONY_LIBS=/path/to/device-sony-libs \
sh scripts/build.sh
```

输出到 `build/`：

- `build/lms-player`
- `build/libzx300_player_bridge.so`
- `build/bridge-ctl`
- `build/ztctl`

参考设备上当前部署的产物（供比对；换工具链/源码后哈希可能不同）：

- `lms-player`：271,396 字节，SHA-256 `ea14a692cce9d8046c48b611a6605e0a389eac68a7098d0d18f8c42333f65b44`
- `libzx300_player_bridge.so`：821,848 字节，SHA-256 `13e1b7446e6e8a8d0e46e71effabf87a31d42bbee59c34a26d63c8d31b22f0ed`
- `sony-cloud-body.js`：634,024 字节，SHA-256 `19956f37504e410fa75b6778e1323050566ea330376d330377b5fabe3b8f6a16`（不在本仓库；由 Remix `b77fae4` 宿主 + 本仓库 QML 构建）
- `ztctl`：37,140 字节，SHA-256 `fee5b6d9bfc8ebdbe4dfcf66cf0bee546699f5990ff92f882ed6b457f7218815`（安装到 `/system/vendor/rockbox-zx300/zerotier/ztctl`）

## 安装

> 动 `/system` 前先确认设备是 root ADB 且已有 Remix 基础。写入前备份现有文件。写入后重启，重启会恢复 `/system` 为只读。

```sh
adb push build/lms-player /tmp/lms-player.new
adb push build/libzx300_player_bridge.so /tmp/libzx300_player_bridge.so.new
adb shell 'mount -o remount,rw /system'
adb shell 'cp /tmp/lms-player.new /system/vendor/rockbox-zx300/network/lms-player.new &&
           mv -f /system/vendor/rockbox-zx300/network/lms-player.new /system/vendor/rockbox-zx300/network/lms-player &&
           chmod 755 /system/vendor/rockbox-zx300/network/lms-player'
adb shell 'cp /tmp/libzx300_player_bridge.so.new /system/vendor/rockbox-zx300/libzx300_player_bridge.so.new &&
           mv -f /system/vendor/rockbox-zx300/libzx300_player_bridge.so.new /system/vendor/rockbox-zx300/libzx300_player_bridge.so'
adb reboot
```

- `sony-cloud-body.js` 里的主页入口：拆分前设备上已有的 `sony-cloud-body.js` 仍带入口；Remix `31ea769` 重建后不再带。要在重建后的 Remix 上恢复，需要自行把 `qml/SonyLmsEntry.qml` 注入 `sony-cloud-body.js`（参考拆分前 Remix 历史 `ae2af24` 的 `tools/build_sony_cloud_script.py` 逻辑）；本仓库不提供生成后的 JS 或自动注入器。
- `sony-cloud-entry.sh` 中需要有启动 `network/lms-player` 的块；Remix `31ea769` 之后该块已移除，需自行恢复（拆分前历史 `ae2af24` 有参考）。
- 设备重启后如果还没有任何库存播放动作，bridge 的 Unix socket 不存在；LMS 自动续播的首次 `TAKEOVER` 可能失败。先让库存播放/恢复一次（或从控制端重新点一首歌）即可创建 socket。
- 测试/调试可用 `build/bridge-ctl`，设备端路径为 `/tmp/zx300-walkman-player.sock`。

## LMS 侧

- 播放器名：`ZX300A-LMS`；MAC：`02:08:22:94:c9:fc`（SlimProto device id 12）。
- 默认 LMS 地址：`192.168.1.186:3483`（源码/QML 默认值）；可用 `lms-player <host> [port]` 指定。修改默认值后可同步调整入口页显示的服务器地址。
- 控制端：手机 xTune、LMS Web、Daphile 等一切能控制 LMS 播放器的工具。
- 本设备现在提供 LMS 连接/播放状态页，以及设备端曲库浏览、播放页、播放队列和歌词；手机 xTune / LMS Web 仍可远程控制。
- 进入入口页会按需连接已保存 WiFi，离开即断开；熄屏且未播放 60 秒会断开 WiFi，亮屏或恢复播放自动重连（参考网易云）；开机不自动联网。

## 格式

带长度曲目 URL 原生播放（当前 `lms-player` 白名单）：

`flac mp3 m4a mp4 dsf dff wav aif aiff ape ogg oga opus aac wma asf wmv oma aa3 wv wavpack mpc mp+`

在参考设备上实测原生可解码：

| 格式 | 结果 |
| --- | --- |
| FLAC / MP3 | 曲目 URL 直连，完整播完、Seek、自动下一首 |
| ALAC / M4A | 直连原生 |
| DSF / DFF | 直连原生（DSD） |
| WAV / AIFF | 直连原生（AIFF 读原始文件，不经 LMS 转码） |
| APE | 直连原生 |
| AAC / WMA | 本地样本原生通过 |

实测 **不能** 由库存解码器原生起播的格式：Ogg Vorbis、Opus、WavPack（MPC 无样本，同样兜底）。这些格式（以及拿不到曲目 id、主 URL 失败的情况）会在原生尝试 5 秒无进度后回退到 LMS `/stream.mp3`，由 LMS 转码（通常 FLAC/MP3）。回退流无 `Content-Length`，末尾约 5.4 秒可能丢失，结束检测依赖进度停滞/时长补偿。

## 已知限制

- `strm-a`（sync skip-ahead，多设备同步修正）尚未映射；进度条 Seek 已支持，走 LMS 的 `time` + 重启流路径。
- `sony-cloud-body.js` 的生成件不在本仓库；当前设备版本是 Remix `b77fae4` 宿主 + 当前 `qml/SonyLmsEntry.qml`。Remix `31ea769` 已移除 LMS 注入，直接重建会丢掉 LMS 入口，需按拆分前历史恢复注入。
- Seek 只在原生带长度路径实测（FLAC/MP3）。走 5 秒回退的格式 Seek 时可能多等 5 秒，回退流从 LMS 服务端偏移开始，尚未用库内对应格式曲目端到端验证。
- “无重启瞬间”的 Seek 需要本仓库 bridge 的 `start=<ms>` 支持（或 Remix bridge 已合入该支持）。如果换回旧 bridge，adapter 仍会退化为 TAKEOVER 后补发 `SEEK`，功能可用但会先从头响几百毫秒。
- bridge 的 Unix socket 依赖库存 app 先调用 `SetTrackSequence`（见“安装”）。
- 设备端 LMS UI 已包含曲库、专辑/艺术家/单曲、播放队列、播放页、歌词、搜索、设置和音效；页面 WiFi 控制复用 Remix 的 `zxdav` 接口，禁用该服务时不会自动联网。
- 回退的 `/stream.mp3` 有尾音丢失/预缓冲问题；需要完整末尾时优先确保格式走原生曲目 URL。

## 验证记录（2026-12-31 起，LMS 9.0.3，NW-ZX300A）

- 2027-01-01：退出释放实测：LMS 播放 FLAC（PCM RUNNING）时点右上返回，LMS mode→stop，lms-player 回到 connected，PCM 全部 closed；随后点击网易云正常打开。当时 QML body 624,421 B，SHA-256 `18da8ca80aad0a4394853e10141121f02ae772b638b14f0bc047e2877262b019`。
- 2027-01-01：ZeroTier（仅 LMS）实测：重启后 helper 在、daemon 关闭；主页点击启动 → 网络 `d2f9778bf02036c8` 获得 `10.211.13.22/24`，自定义 planet 根在线；仅 `wlan0` 默认路由，无 0.0.0.0/0；点击关闭后 daemon 退出；启动中与启用图标均为 `#83dfc6`。未改动 WebDAV/文件共享。
- 2027-01-02：播放列表封面修复（首屏一次性请求改为串行队列、缓存、重试）；用户确认不进入“全部”时首屏封面正常。
- 2027-01-02：更正息屏归因：实际为 Remix QML probe 的 `power-sync` 在自动换曲后未重申 PlayState，AutoSleepTimer 关闭播放器并卡住唤醒；已在 probe 中修复，LMS 播放唤醒锁已移除。用户确认两首连播、播放中息屏和电源键唤醒正常。
- 2027-01-01：原生采样率/带宽优化实测：HELO `MaxSampleRate=384000`；带宽优化页 44.1k 与关闭（384k）切换均触发 lms-player 重连并重新 HELO。352.8k DXD 和 DSD256 均原生播放（`format=flac`/`format=dsf`）；DSD256 曲目 28933 的 DSF 头采样率为 11289600。曲库无 384k PCM 样本。
- 2027-01-01：清理审计：QML 180 个 property、129 个 function 全部有引用；移除 28 个未引用 id；清理 `ztctl` 未用头文件与 HTTP 响应的多余拷贝。回归确认主页图标启停、LMS 页面打开和返回正常；当时 body 627,146 B，helper 37,140 B。
- 2027-01-01：封面分档实测：曲库随机/最近专辑、播放列表和迷你栏封面正常显示；缩略图共用 132/68 档缓存，播放页 400 不缓存。
- 2027-01-01：`STMd`+`STMu` 新曲接管 guard 修复连跳两首；普通切歌仅进一首，11 项队尾 Song Mix 占位仍自动展开为 10 首。
- 2027-01-01：电池/屏幕由 lms-player 状态文件提供；熄屏暂停 65s WiFi 断开、亮屏 15s 内重连；熄屏播放 68s 保持连接。
- 2027-01-01：播放键图标即时切换（0.25s 截图确认、2s 稳定）；进度本地 250ms 平滑，连续帧 `1:04→1:04→1:05→1:05`；44.1kHz/16bit 标签白色、96kHz/24bit 金色。
- 2027-01-01：DSF/DFF 标签为金色且不显示码率（DSF 样例 `DSF 2822.4kHz/1bit`）；规格标签纯文字、无黑框，顶部左侧与电池同高。
- FLAC `22324` 总长 30120ms，播完自动切 MP3 `23852`；MP3 总长 238527ms，播到尾自动切 FLAC。
- DSF 265346ms、DFF 236046ms、WAV 100740ms、ALAC/M4A 329259ms、AIFF 259899ms、APE 216360ms 直连播放。
- Seek（新 bridge 起播偏移）：播放中 `time 60` → 日志 `time=60000 seek=1`、`TAKEOVER ... start=60000`、bridge 日志 `seek_at=60000`，adapter 确认 `seek confirmed target=60000 cur=60000 tries=0`（没有补发 `SEEK`）；`time 30`、暂停中 `time 45` 同样 `tries=0`。更早的功能性验证（旧 bridge + 补 SEEK）：FLAC `time 20` 确认 `cur=20112`、`time 5` 确认 `cur=5202`、`time 28` 后自动下一首；MP3 `time 60` 确认 `cur=60104`；暂停中 `time 100` 后恢复确认 `cur=100010`；设备重启续播 `time=154000`、WiFi 断线续播 `time=109000` 均确认跳到正确位置。
- 暂停/恢复：bridge `paused` 1↔0，进度冻结/继续。
- 本地样本经 bridge 直接 TAKEOVER：AAC 3.209s、WMA 3.195s 原生播完；Ogg/Opus/WavPack 无进度。
- 设置页/音效：单页滚动（无标签页），DSEE 开关实测 `enabled` 1→0（`/lms-status`）；`fx-lms`、`fx-cloud`、`fx-stock` 三档案独立，`/r256-raw` 切换 source 时分别读到对应档案，RESTORE 回主系统 `sourceDirect=1`。WiFi 选择页扫描到附近网络；加密网络密码键盘未做端到端连接验证。
- `/system` 只读；开机不自动连 WiFi。

## 许可与来源

本仓库代码来自 ZX300 Remix 的 LMS 相关部分（MIT；见 `LICENSE` 与各文件 SPDX 头）。`bridge/` 下的文件是 ZX300 Remix bridge 源码/头文件的快照，用于让 LMS 组件可独立构建；Sony ABI 头与 Sony 动态库的授权归原厂所有，本仓库不包含 Sony 二进制库。

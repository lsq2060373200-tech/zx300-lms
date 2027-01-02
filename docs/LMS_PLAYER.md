# LMS SlimProto 播放端

LMS（Lyrion Music Server）服务端仍运行在 PC、NAS 或树莓派上；ZX300A 只运行一个原生 SlimProto 控制端 `lms-player`，不运行 LMS 服务端、数据库、转码器、Squeezelite 或 Debian chroot。

> 本文件原为 ZX300 Remix 仓库中的 LMS 说明；拆分到独立仓库后，代码路径已改为本仓库布局，设备路径与 Remix 集成部分保持不变。

## 音频路径

```text
LMS :3483 ── SlimProto 控制 ──> lms-player
                                  │  JSON-RPC status（取当前曲目 id/扩展名）
                                  └─ TAKEOVER http://lms:9000/music/<id>/download format=<ext>
                                       └─ libzx300_player_bridge.so
                                            └─ 库存 PlayerService/SoundService 直接读 LMS
```

`lms-player` 只做 SlimProto 控制、曲目 URL 查询和 bridge 命令；不接收/不落盘音频、不做解码、不提供本地 HTTP 代理、不拥有 PlayerService。bridge 仍在 `HgrmMediaPlayerApp` 内，复用库存 `PlayerService`/`SoundService`。

`/music/<id>/download` 是 LMS 自带的曲目读取 URL（带 `Content-Length`，返回原始文件），不是设备端下载/保存功能。使用它的原因是库存 PlayerService 对 LMS `/stream.mp3`（close-delimited、无 `Content-Length`）在流结束时会提前约 5.4 秒停住，且不会触发下一首；带长度的曲目 URL 可以完整播完、自动下一首并支持播放器内 Seek。

## 入口与设备端 UI

- `qml/SonyLmsEntry.qml` 定位原生 SensMe 图标，把入口放在其下方（文件共享入口左侧）；找不到 SensMe 标签时退到文件夹下方一格的左侧。
- 点击入口打开 LMS 主页（状态、音乐、音效、WiFi）；“音乐”进入设备端曲库/搜索、专辑/艺术家/单曲、播放页、播放队列和歌词。手机 xTune 或 LMS Web 仍可远程控制 `ZX300A-LMS`。
- 进入页面按需通过 `zxdav` 连接已保存 WiFi；离开立即断开；熄屏且未播放 60 秒也会断开，亮屏/恢复播放自动重连；开机不自动联网。
- 状态显示读取 `/tmp/lms-player.status`：`state`、`server`、`battery`、`screen` 由 lms-player 维护；QML 每秒读取一次，右上角显示电池，无头主页与全部 LMS UI 共用。电池变化大跳变直接对齐，小变化平滑；`screen=0` 时页面锁电并停止轮询/重绘。
- 播放页顶部规格标签读取 LMS `status` 的 `o`(type)/`r`(bitrate)/`T`(samplerate)/`I`(samplesize)：PCM 显示 `格式 采样率/位深 码率`，采样率≥44.1kHz 且位深≥24bit 为金色；DSF/DFF/DSD 始终金色且不显示码率。标签是顶部左侧纯文字，与电池同高。
- 播放页上一首/播放暂停/下一首与曲库迷你栏使用 Canvas 图标；按下立即乐观切换播放状态，1200ms 内不被旧轮询回写；进度 250ms 本地平滑推进，轮询只在暂停/切歌/偏移>2s 时纠偏。
- 封面缩略图分两档共享：专辑卡片/网格与专辑详情 `cover_132x132`，搜索/歌单/曲目/队列/迷你播放器 `cover_68x68`；播放页 `cover_400x400` 不缓存（`Image.cache:false`），避免大封面长时间占用共享缓存。
- 点击右上角“返回”关闭 LMS 页面时，如 LMS 正在播放或暂停，QML 向 LMS 发送 `stop`；lms-player 收到 `strm q/f` 后 `close_stream(true)` → bridge `RESTORE`，释放 Sony PCM；这样网易云 open 的 `audio_idle()`（所有 PCM 为 closed）可通过。队列保留，重新进入需重新播放。

## 格式与能力

HELO 能力按顺序 `dsf,dff,wav,alc,flc,mp3`（顺序决定 LMS 选哪个转换 profile）：

- `flc` 必须排在 `aif` 之前。LMS 有 `flc->aif` 规则；若广告 `aif`，所有 FLAC 曲目都会被转成 AIFF。因此 HELO 不广告 `aif`；AIFF 原文件通过本曲目的 `/music/<id>/download`（hint `aiff`）原生播放。
- 原文件扩展名在 `flac/mp3/m4a/mp4/dsf/dff/wav/aif/aiff/ape/ogg/oga/opus/aac/wma/asf/wmv/oma/aa3/wv/wavpack/mpc/mp+` 时，优先把带长度的曲目 URL 交给库存解码器（hint 用原扩展名）。已在 LMS 曲目上实测：FLAC、MP3、ALAC/M4A、DSF、DFF、WAV、AIFF、APE；本地文件经 bridge 实测：AAC、WMA 原生播放成功。
- 该机库存解码器对 Ogg Vorbis、Opus、WavPack 样本（以及无样本的 MPC）不会产生播放进度；bridge 的 Sony 扩展名映射对这些 hint 返回成功，所以 adapter 在原生 TAKEOVER 成功后会监控 5 秒：若 bridge 仍为 `cur=0 total=0`，自动改为 `TAKEOVER` LMS `/stream.mp3?player=...`（hint 用 strm 格式扩展名）回退。回退流取决于 LMS 转码（当前能力下通常转 FLAC/MP3），没有 `Content-Length`，末尾可能少约 5.4 秒，且靠 bridge 进度/停滞判断收尾。拿不到曲目 id、或主 URL TAKEOVER 直接失败时也走同一回退。
- 曲目 URL 查询来自 `POST /jsonrpc.js` 的 `status - 1 tags:u`：需要先发 STMs 让 LMS 把 `playlist_cur_index` 推进到新曲目；adapter 在 STMs 后等待 120ms 再查询，避免自动下一首时取到上一首的 id。

## 控制流程

1. 收到 `strm-s`：映射 strm 格式字节到扩展名，保存 `/stream.mp3?player=...` 作为回退 URL。
2. 发 `STMc`、`STMs`（提前标记开始，供 LMS 推进索引），等待 120ms，查询当前曲目 `id` 与 URL 扩展名。
3. 异步 `TAKEOVER http://<lms-host>:9000/music/<id>/download format=<ext> source=lms`；bridge 返回 `OK` 后进入播放状态。若主 URL 失败且扩展名/格式可回退，则 `TAKEOVER` 回退到 `/stream.mp3`（hint 用 strm 格式扩展名）。原生 TAKEOVER 成功后若 5 秒内 bridge 仍无 `cur`/`total`（Sony 映射接受但解码器放不了），也自动发同样的回退 TAKEOVER。
4. Seek/续播：LMS 进度条 Seek 会先 `_Stop`（`strm q`），再以新的 `startOffset` 重启流（新 `strm s`）。adapter 在接管成功前 STAT elapsed 恒报 0；STMs 后 120ms 查到的 `status.time` 若 ≥1s 即视为 Seek/续播（新曲 time≈0 不触发）。原生带长度路径把 `start=<ms>` 放进 `TAKEOVER`；bridge 在 `Pause` 之后、第一次 `Play` 之前执行 `SeekTime`，所以不会先从头响几百毫秒。adapter 成功后 400ms 确认 bridge 位置（`cur >= target-500` 即通过，日志 `seek confirmed ... tries=0`）；只有 bridge 没有接受 `start` 时才退化为补发 `SEEK <time>`（每 400ms 重试、最多 6 次）。STAT elapsed 始终报 `bridge cur - offset`，避免 LMS 的 `startOffset + player elapsed` 重复计算。回退到 LMS `/stream.mp3` 时由 LMS 服务端从偏移开始发流，base 为 0。设备重启、断线重连后的续播也走此路径。
5. 暂停/恢复/停止：`strm-p` → bridge `PAUSE 1` + `STMp`；`strm-u` → `PAUSE 0` + `STMr`；`strm-q/f` → `RESTORE` + `STMf`。
6. 曲尾：`lms-player` 的 `finish_track()` 依据 bridge `cur >= total - 500`，或 `cur` 停滞 ≥2.5s 且接近总长（用于无长度回退流/编码器延迟）判定，然后向 LMS 发 `STMd`、随后 `STMu`。`STMd` 只是 decoder-ready，LMS 仍会把当前曲当作 playing；`STMu` 才标记正常结束。只发 `STMd` 会使 RandomPlay 的 Song Mix 占位 `randomplay://track` 在队列末尾无法展开；补 `STMu` 后 LMS 自动展开，普通队列自然切歌仍正常。新曲 TAKEOVER 成功后记录当前 bridge 末端值，直到 bridge 不再返回旧 `cur/dur` 前不判曲尾，避免连跳两首。`strm-a`（sync skip-ahead）仍未映射。
7. 每条曲目一个 generation；TAKEOVER 结果带 generation 记录，旧流/旧响应不会串到新曲目。

### 音效与设置页

- 音效档案：`fx-stock`（Walkman 主系统）、`fx-cloud`（网易云）、`fx-lms`（LMS）三份持久档案，均位于 `/data/player-bridge-guard/`。adapter 的 `TAKEOVER` 始终带 `source=lms`，bridge 成功接管后保存当前档案并切到 `fx-lms`；`RESTORE` 会保存 LMS 档案并恢复主系统。网易云侧 `TAKEOVER` 带 `source=cloud` 或旧路径，切到 `fx-cloud`。任何时刻 `fx_enter_cloud`/`fx_leave_cloud` 只保存当前活动档案，不互相覆盖。
- bridge 的本地 HTTP（`127.0.0.1:18756`）新增 LMS 端点：`/lms-status`、`/lms-dsee`、`/lms-direct`、`/lms-fx`、`/lms-type`、`/lms-eq`。`/lms-*` 只在 LMS 为活动 source 时应用到硬件，`/r256-*` 只在网易云活动时应用；两者分别读写自己的档案文件，供 UI 读取和编辑。
- QML 设置页：`qml/SonyLmsEntry.qml` 主页有“音效”入口和独立的“选择 WiFi”栏；音效页为单页滚动（没有额外标签页），包含 DSEE HX（类型）、直接源、动态音量均衡器、均衡器（10 段增益）、DC 相位线性器（类型）、黑胶唱片处理器（类型）。页面用 `/lms-*` 接口，因此不会改到主系统或网易云档案。WiFi 选择页复用 File Sharing 的 `zxdav` `wifi/*` 接口，支持扫描/列表/密码键盘；进入 LMS 页按需联网，关闭后断开。

## 实体媒体键

- `lms-player` 启动时会扫描 `/dev/input/event*`，按 `EVIOCGNAME` 同时找到 `WMPORT` 和 `icx_key` 两个输入设备并持续读取；机身侧键实际落在 `icx_key`。LMS 活跃（bridge cloud=1）时对两个设备做 `EVIOCGRAB`，库存 daemon 不再收到任何按键。处理方式参考 `zx300_launcher.c` 的 `native_key`：媒体键转 LMS；音量键（`KEY_VOLUMEUP`/`KEY_VOLUMEDOWN`，icx 码 115/114）通过 bridge HTTP `/lms-status` 读取当前音量并调 `/lms-volume`（有线步进 1、蓝牙步进 4）；`HOLD`（`KEY_H`，icx 码 35）由 lms-player 自己记录并写 `/tmp/lms-hold`（0644），bridge 在 `/lms-status` 输出 `hold`，LMS 页面显示 HOLD 遮罩并锁定触摸。抓取期间其余键全部忽略。cloud 短暂变为 0（换曲/接管）时保留抓取 3 秒，避免瞬间漏键给库存；同一动作 350ms 内去抖。
- 监听的键码：`WMPORT` 的 `KEY_PLAYPAUSE`、`KEY_NEXTSONG`、`KEY_PREVIOUSSONG`，以及 `icx_key` 的 `KEY_ENTER`（暂停/播放）、`KEY_RIGHT`（下一首）、`KEY_LEFT`（上一首）；按键按下值 1 时触发，忽略长按重复。
- 机身键映射来自实际按键抓取（`getevent -lt`）：按“暂停/播放、下一首、上一首”依次得到 `icx_key` 的 `KEY_ENTER`、`KEY_RIGHT`、`KEY_LEFT`。
- 只有在 bridge 报告 `cloud=1`（LMS 占用库存引擎）时才处理；其它状态仍交给库存播放器。bridge 在同一条件下拦截库存 `PlayController::ChangePlayState`、`NextTrack`/`PrevTrack`/`NextGroup`/`PrevGroup`，所以机身键不会同时让库存播放器切歌或改变播放状态；原生系统音频不会再跟着跳。
- 播放/暂停先通过 LMS JSON-RPC `status` 读取 `mode`，再发 `pause 1`、`pause 0` 或 `play`；下一首/上一首发 `playlist index +1/-1`。
- 音量键不在监听范围；bridge 仍会拦截库存 app 自己的 `ChangePlayState`，避免它覆盖 LMS 状态。

## 构建与安装

本仓库自带 `scripts/build.sh`（见 [README](../README.md)）。需要 ARM C++17 工具链；bridge 还需要设备 Sony sysroot/libs（不可再分发，自备）。产物：

- `build/lms-player`（来自 `lms-player/lms_player.cpp`）
- `build/libzx300_player_bridge.so`（来自 `bridge/zx300_player_bridge.cpp`；带 LMS `format=<ext>` 支持）
- `build/bridge-ctl`（测试 helper，来自 `bridge/zx300_bridge_ctl.c`）

LMS 入口 QML `qml/SonyLmsEntry.qml` 需注入到 `sony-cloud-body.js`；`sony-cloud-entry.sh` 需启动 `network/lms-player`。**ZX300 Remix 主仓库自 `31ea769` 起已移除这两处 LMS 集成**（也移除了 `lms-player`、`SonyLmsEntry.qml`、本文件和 bridge 的 `format=<ext>` 支持）。当前设备仍保留 LMS 安装；当前 `sony-cloud-body.js` 是 Remix `b77fae4` 宿主 + 本仓库当前 QML 的构建结果，已含设置页/音效/WiFi。重装/重建 Remix 后要恢复 LMS，需要自行补回入口注入和启动块（拆分前 Remix 历史 `ae2af24` 中有参考实现）；本仓库不生成 `sony-cloud-body.js`，也不包含自动注入器/安装器。

设备安装位置 / 当前参考哈希：

- `/system/vendor/rockbox-zx300/network/lms-player`（271,396 字节，SHA-256 `ea14a692cce9d8046c48b611a6605e0a389eac68a7098d0d18f8c42333f65b44`）
- `/system/vendor/rockbox-zx300/libzx300_player_bridge.so`（821,848 字节，SHA-256 `13e1b7446e6e8a8d0e46e71effabf87a31d42bbee59c34a26d63c8d31b22f0ed`；`TAKEOVER <url> format=<ext> [start=<ms>] [source=lms|cloud]`；三份 FX 档案）
- `/system/vendor/rockbox-zx300/sony-cloud-body.js`（由 Remix `b77fae4` 宿主 + 当前 `qml/SonyLmsEntry.qml` 构建，含入口/设置页/音效/WiFi/ZeroTier 主页图标/带宽优化；本仓库不安装，634,024 字节，SHA-256 `19956f37504e410fa75b6778e1323050566ea330376d330377b5fabe3b8f6a16`）
- `/system/vendor/rockbox-zx300/sony-cloud-entry.sh`（Remix 基础件；本仓库不安装，参考 SHA-256 `94f5ae3fe4c8dd55b7d6b5de8f8bd1fd31b6504c146cff35d728b6d17d9c6e52`）

拆分前由 `sony-cloud-entry.sh` 在 QML 注入时启动 `lms-player`；Remix `31ea769` 之后该启动块已移除。adapter 只连接 LMS 地址/端口，不主动请求 WiFi。页面关闭后 WiFi 断开，adapter 继续等待下一次连接。

## 已验证（2026-12-31 起，LMS 9.0.3，NW-ZX300A）

2027-01-01 回归：LMS 播放中点击右上返回 → LMS stop → PCM 全部 closed → 网易云正常打开；封面 132/68 档正常显示（400 不缓存）。
真实曲目在库存 PlayerService 上播放，bridge `cloud=1`、`cur` 持续前进。

2027-01-01 回归：`STMd`+`STMu` 新曲 guard 修复连跳两首且 Song Mix 仍展开；电池/屏幕状态、熄屏 WiFi 空闲 60s 断开/唤醒重连、播放中保持连接；播放键 0.25s 图标切换、进度平滑、PCM/DSD 规格标签与金色规则均验证。

- FLAC `22324`：`/music/22324/download`，总长 30.120s；播到末尾后自动切到队列中的 MP3 `23852`。
- MP3 `23852`：总长 238.527s；Seek 到 80s 后播到尾并自动切下一首（FLAC `22324`）。
- DSF `25956`：format `dsf`，总长 265.346s。
- DFF `25259`：format `dff`，总长 236.046s。
- WAV `27522`：format `wav`，总长 100.740s。
- ALAC/M4A `26648`：format `m4a`，总长 329.259s。
- AIFF `27662`：format `aiff`（原始 AIFF，经 LMS 曲目 URL 直接读出，不经 LMS 转码），总长 259.899s。
- APE `28554`：format `ape`，总长 216.360s。
- 本地样本经 bridge 直接 TAKEOVER（不经 LMS）：AAC 3.209s、WMA 3.195s 原生播完；Ogg Vorbis（2 个样本）、Opus、WavPack 均 `TAKEOVER OK` 但 5 秒内无进度（`cur=0 total=0`），由 adapter 的 5 秒监控回退 LMS 流；MPC 无可用样本，走同一回退兜底。
- 暂停/恢复：bridge `paused` 1↔0，进度冻结/继续。
- 设置页/音效：单页滚动音效页（无标签页）；DSEE 开关实测 `enabled` 1→0（`/lms-status`）。三份档案隔离：LMS 初始 `enabled=0,dn=0,eq=0,dc=0,vinyl=0,dseeMode=1`；云 `enabled=1,dseeMode=0`；主系统 `sourceDirect=1`。修改后 `TAKEOVER source=lms` 的 `/r256-raw` 读到 LMS 档案，`source=cloud` 读到云档案，`RESTORE` 回主系统。WiFi 选择页扫描到附近网络；密码输入/连接未做端到端验证。
- Seek/续播（Daphile/其他控制器的进度条）：新 bridge 下播放中 `time 60` → `time=60000 seek=1`、`TAKEOVER ... start=60000`、bridge 日志 `seek_at=60000`，adapter `seek confirmed target=60000 cur=60000 tries=0`（无补发 `SEEK`）；`time 30`、暂停中 `time 45` 同样 `tries=0`，首声不再从 0 开始。旧 bridge（无 `start` 支持）下的补 `SEEK` 功能路径此前也验证过：`time 20` → `cur=20112`、`time 5` → `5202`、`time 28` 后自动下一首 MP3；MP3 `time 60` → `60104`；暂停中 `time 100` 再恢复 → `100010`；设备重启续播 `time=154000`、WiFi 断线续播 `time=109000` 均确认跳到正确位置。
- `/system` 只读；开机无 WiFi 自动连接。

## 已知限制

- `strm-a`（sync skip-ahead，同步修正用）仍未映射；进度条 Seek/续播通过 LMS 的 `time` 重启路径工作，已验证。
- bridge 的 Unix socket 只在库存 app 调用过 `SetTrackSequence` 后出现；设备重启后如果还没有任何库存播放动作，LMS 自动续播的第一次 `TAKEOVER` 可能失败（此时需先让库存队列播放/恢复一次，或在 LMS 里重新点一首歌）。这一条与 Seek 本身无关，仍是既有依赖。
- Seek 只在原生带长度路径上实测（FLAC/MP3）；Ogg/Opus/WavPack/MPC 等走 5 秒回退的格式，Seek 时先试原生（无进度）再回退 LMS 流，可能多等 5 秒；回退流从 LMS 服务端偏移开始，尚未用库内对应格式曲目端到端验证。
- “无重启瞬间”的 Seek 需要本仓库 bridge 的 `start=<ms>` 支持。换回旧 bridge 时 adapter 会退化为 TAKEOVER 后补发 `SEEK`，功能仍可用但会先从头响几百毫秒。
- 白名单里的 Ogg/Opus/WavPack/MPC 在本机库存解码器上不会原生起播（AAC/WMA 可以）；adapter 5 秒无进度后回退 LMS `/stream.mp3`（无 `Content-Length`，末尾约 5.4 秒可能丢失，自动下一首靠停滞/时长补偿）。白名单外的格式和失败主 URL 也走同一回退。该 5 秒监控与回退尚未用 LMS 曲库中的对应格式曲目端到端验证（曲库没有 Ogg/Opus/WavPack/MPC 曲目），但回退 TAKEOVER 本身已在自动下一首的回退路径上验证过。
- 设备端曲库/搜索 UI 已包含专辑、艺术家、单曲和队列；声音控制仍可通过 LMS Web、手机 xTune 或 LMS 本机。
- 页面 WiFi 控制复用 `zxdav` 的本地接口；如果禁用 `zxdav`/文件共享服务，页面不会自动联网，需要先恢复该服务。
- 当前 `sony-cloud-body.js` 是 Remix `b77fae4` 宿主 + 本仓库 QML 的生成件；Remix `31ea769` 已移除 LMS 注入，直接重建 Remix 不会生成带 LMS 入口的 body。本仓库不保存该生成件。
- 满屏布局：主页/音效/WiFi 均使用紧凑头部（height 100）和全屏内容。音效 Flickable 从 y=116 铺到屏幕底部，WiFi 列表从 y=210 铺到底部，密码键盘从 y=300 铺到底部；之前为避开 native 顶/底区域而做的高头部/短内容已撤掉。
- 主要页面返回按钮已下移到 y=40（原理同顶部约 60px 的 ADB 合成触摸不响应区域）；真机手指仍需确认。WiFi 密码键盘同样只做了布局检查，未完成真实联网验证。

## 最大采样率与带宽优化（2027-01-01）

- `lms-player` HELO 默认 `MaxSampleRate=384000`；DSD 保持原生，不做 DSD 或格式转换。
- LMS 设置区“带宽优化”独立一行可选 44.1/48/88.2/96/176.4/192 kHz；“关闭”为原生 384kHz。
- `lms-player` 本机控制口 `127.0.0.1:18091`：`GET /max-rate`、`GET /max-rate?value=<rate>`；切换后重连并重新 HELO。
- 设置存于 `/data/rockbox-zx300/lms-max-rate`，默认 384000。
- 实测 DXD 352.8kHz/24bit FLAC（LMS `samplerate=352800`）与 DSD256（DSF `11289600`）均原生 TAKEOVER；当前曲库无 384kHz PCM 样本。

## 息屏换曲与 AutoSleep（2027-01-02 更正）

- 此前“播放中息屏后停止/无法唤醒”曾被误归因于 LMS 缺少播放唤醒锁；`lms-player` 的 `zx300_lms_playback` 相关代码已全部撤回。
- 实际原因：Remix QML probe 的 `power-sync` 只在播放状态变化时通知 Sony PlayState；第一首结束自动切歌时底层 PlayerService 重建，通知未重申，AutoSleepTimer 约 10 秒后关闭播放器并卡住唤醒。
- 修复在 Remix probe：云播放中每 2 秒重申一次 PlayState。用户确认两首连播、播放中息屏和电源键唤醒均正常。

## 播放列表封面（2027-01-02）

- 原因：播放列表首屏封面依赖 Repeater/ListView delegate 的 `Component.onCompleted` 一次性请求；曲库首屏同时启动多个专辑/播放列表 RPC 时可能超时，失败后没有重试，delegate 被复用时也不会重绑，因此往往要进入“全部”重新创建 delegate 才显示。
- 修复：首曲封面改为按 playlist ID 缓存的串行队列，逐条请求 `playlisttracks` 取首曲艺术图；失败最多重试 3 次（2 秒间隔）。首屏与“全部播放列表”共用缓存；delegate 只绑定封面 ID，不再发一次性请求。
- 验证：用户确认首屏“播放列表”区域已直接显示封面，无需进入“全部”。

# ZeroTier（手动，仅 LMS）

给 NW-ZX300A 参考机加装的**可选** ZeroTier。目的只有一个：在需要时让 LMS 走 ZeroTier 网络。它**不接入文件共享/WebDAV**，也不改默认路由。

## 行为

- 主页 LMS 图标右侧的空网格位显示 **ZeroTier** 图标。
  - 关闭：灰色。
  - 启动中：圆环和“ZT”文字为 `#83dfc6`，显示“处理中…”。
  - 已启用：同样为 `#83dfc6`，优先显示 IPv4；未取到地址时显示“获取配置中/等待授权/已开启”等状态。
- 开机时只启动 root helper `ztctl`，**不启动 `zerotier-one`**。
- 只有点击主页图标才会启动/停止 `zerotier-one`。LMS 页面打开、关闭不会自动启停；没有 watchdog 自动重启。
- `zerotier-one` 运行期间，隧道维持和重连由 ZeroTier 自己负责。
- 网络 `allowDefault=0`，不会接管默认路由。
- 只增加 `10.211.13.0/24 dev zt*` 路由，默认路由仍为 `wlan0`。
- 未修改 `zxdav`、WebDAV 或文件共享页面。

## 参考机当前配置

| 项 | 值 |
| --- | --- |
| ZeroTier 版本 | 1.8.9（armhf） |
| 网络 ID | `d2f9778bf02036c8` |
| 节点 ID | `103508e275` |
| 设备 ZeroTier IPv4 | `10.211.13.22/24`（实测） |
| 自定义 `planet` SHA-256 | `e8b69b6c356f09a0b91c98ad132b150cf4691642b03d3948bdea074c862fad9b` |
| `allowDefault` | `0` |
| 默认路由 | `wlan0` |
| 控制服务 | `127.0.0.1:18090`，仅本机 |
| 当前 helper | 37,372 B，SHA-256 `ecec0d968c6339c6a081c0fa7f9c3e07d1175b665ad25d2b856957b19cdac1c2` |

自定义 `planet` 是用户提供的文件，放在 `/data/zerotier-one/planet`；节点身份从原测试数据保留，所以节点 ID 不变。**替换身份会改变节点 ID，需要重新授权。**

## 设备布局

```text
/system/vendor/rockbox-zx300/zerotier/
  zerotier-one
  zerotier-cli
  zerotier-idtool
  ztctl                    root 控制服务（本仓库 zerotier/ztctl.c 编译）

/data/zerotier-one/
  identity.secret
  identity.public
  planet                   ← 自定义 planet
  networks.d/              ← 已加入网络配置
  zerotier-one.pid / .port

/data/zx-dav2/             ← 原有文件共享；本次未改
```

`/data` 是 `noexec`，ZeroTier 可执行文件和 `ztctl` 必须放在 `/system`。`/dev/net/tun` 在 `/dev` 重启后会消失，由 `remix-boot.sh` 和 helper 在启动时恢复为 `/dev/tun` 的 symlink。

## 启动

`/system/vendor/rockbox-zx300/remix-boot.sh` 在 Remix 启用时加入下面这个块（参考机已部署）：

```sh
if test -f /data/rockbox-zx300/enabled && test ! -e /contents/ZX300_REMIX_DISABLE; then
    # ZeroTier is manual only: start the root control helper, never the daemon here.
    /system/xbin/busybox mkdir -p /dev/net 2>/dev/null || true
    test -e /dev/net/tun || /system/xbin/busybox ln -sf /dev/tun /dev/net/tun 2>/dev/null || true
    if test -x /system/vendor/rockbox-zx300/zerotier/ztctl; then
        /system/xbin/busybox setsid /system/vendor/rockbox-zx300/zerotier/ztctl </dev/null >/tmp/zerotier-ctl.log 2>&1 &
    fi
    ...
fi
```

这里只启动 `ztctl`。ZeroTier 守护进程不会随开机启动，也不会随 LMS 页面启动。

## 控制服务协议

`ztctl` 只监听 `127.0.0.1:18090`，单线程顺序处理请求：

| 请求 | 行为 |
| --- | --- |
| `GET /status` | 返回纯文本状态行，不启动任何进程 |
| `GET /start` | 确保 `/dev/net/tun`，启动 `zerotier-one -U -d /data/zerotier-one`，等待 daemon，执行 join 和 `set <network> allowDefault=0` |
| `GET /stop` | 读取 pid 文件，SIGTERM；超时后 SIGKILL |

状态示例：

```text
running=1
online=1
joined=1
network=d2f9778bf02036c8
status=OK
ip=10.211.13.22
error=
```

`status` 同时携带 `running=0` 状态；`start`/`stop` 也把操作后的同一格式状态作为响应返回。helper 不检查网络控制器是否授权，授权由 ZeroTier 网络自己决定。

## 构建

```sh
/opt/zx300-toolchain/bin/zx300-gcc -std=gnu11 -Os -s \
  -o build/ztctl zerotier/ztctl.c
```

仓库 `scripts/build.sh` 已包含这一步。参考机构建产物与当前设备上的 helper 哈希一致。

## QML

`qml/SonyLmsEntry.qml` 在 LMS 入口根对象里增加 `ztHome` 覆盖层，静态放在 LMS 所在网格的右邻格；使用独立 `MouseArea` 调用 `ztToggle()`，不会打开 LMS 页面。

- `ztRefresh()` 读取 `http://127.0.0.1:18090/status`，只在入口可见、启动或停止后刷新，没有常驻轮询。
- `ztToggle()` 调用 `/start` 或 `/stop`；请求期间禁用点击并显示“处理中…”。
- LMS 页面打开/关闭、播放/暂停、退出释放等逻辑没有加入任何 ZeroTier 调用。
- 文件共享页面没有复制或复用这套开关；它仍只管理自己的 WiFi/WebDAV。

## 安装要点

1. 先确认设备已有 Remix 基础、root ADB，并备份 `/system/vendor/rockbox-zx300/remix-boot.sh`。
2. 把 `zerotier-one`、`zerotier-cli`、`zerotier-idtool` 和编译出的 `ztctl` 放到 `/system/vendor/rockbox-zx300/zerotier/`，`chmod 755`。
3. 创建 `/data/zerotier-one`（权限 700），放入证件文件、`planet` 和 `networks.d`。保留原节点身份；替换 `planet` 后校验上面的 SHA-256。
4. 在 `remix-boot.sh` 加入启动 helper 的块；**不要**加入启动 `zerotier-one` 的行。
5. 按本仓库构建方式重新生成包含 `SonyLmsEntry.qml` 的 `sony-cloud-body.js`，部署后重启；在此之前按项目约定询问。
6. 重启后 helper 应在、`zerotier-one` 不应在；点击主页 ZeroTier 图标，确认 `/start`、`/status`、`/stop`，再检查 `ip route` 没有 `default dev zt*`。

## 已知边界

- 如果 helper 被杀死，开机脚本之外没有自动拉起；需要重新进入 Remix 或手动执行 helper。
- 如果 `zerotier-one` 崩溃，没有 watchdog 自动重启；主页按钮会显示为关闭，可再次手动启动。
- ZeroTier 自身会在手动开启期间维持连接和重连；这里“无自动重连”指的是**不自动启动、不自动恢复守护进程**，不是禁用 ZeroTier 内部协议重连。
- 没有实现文件共享的 ZeroTier 入口；若将来需要，必须改 `zxdav` 的绑定与访问校验，并且当前 WebDAV 无用户认证，需先解决权限边界。
- 参考机网络已授权并拿到 `10.211.13.22`；换节点身份或换网络需要重新授权。

## 参考机验证（2027-01-01）

- 重启后：`ztctl` 在，`zerotier-one` 不在，`/status` 为 `running=0`。
- 点击主页图标：`zerotier-one` 启动，网络 join，根服务器在线，状态从 `REQUESTING_CONFIGURATION` → `OK`；拿到 `10.211.13.22/24`。
- `ip route`：默认路由仍为 `wlan0`，只有 `10.211.13.0/24 dev zt*` 和原 `192.168.1.0/24`，没有 ZeroTier 默认路由。
- 点击关闭：daemon 退出，`/status` 回到 `running=0`。
- 图标：关闭灰色；启动中与启用均为 `#83dfc6`；启动中显示“处理中…”，启用后显示 `10.211.13.22`。
- 未操作 WebDAV/文件共享，也没有修改 `zxdav`。

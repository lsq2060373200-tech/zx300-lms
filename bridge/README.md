# bridge snapshot

`zx300_player_bridge.cpp` is a snapshot of the ZX300 Remix `libzx300_player_bridge.so` source. The bridge is the part of ZX300 Remix that runs inside `HgrmMediaPlayerApp` and reuses the stock `PlayerService`/`SoundService`.

Only the following changes are LMS-related and required for this project:

- `TAKEOVER <url> format=<ext> [start=<ms>]` accepts an extension and passes `/dummy.<ext>` to Sony's `FileUtil::GetFormatFromFilename`, so `/music/<id>/download` and fallback `/stream.mp3` URLs can use the real codec instead of the URL suffix.
- `take_over()` / `build_cloud_sequence()` use that hint; without a hint the old URL-extension fallback remains.
- When `start=<ms>` is present, `take_over()` pauses the sequence, calls `SeekTime(Begin, ms)` while paused, waits 20 ms, and only then calls `Play`. A progress-bar seek therefore starts at the target and never audibly starts from 0 first. The adapter still confirms the position after 400 ms and falls back to a `SEEK` command if an older bridge ignored `start`.

Everything else (fx HTTP, stock tree helpers, volume, Bluetooth) is the Remix bridge and is unchanged. You do not have to use this copy: any bridge built from a ZX300 Remix tree that contains the `format=<ext>` support works with `lms-player`.

Supporting files:

- `playerservice_abi.hpp`, `stock_effect_abi.hpp` — headers needed to build the bridge.
- `zx300_bridge_ctl.c` — a minimal Unix-socket client for `/tmp/zx300-walkman-player.sock` (used for testing `STATUS`, `SEEK`, `RESTORE`, `TAKEOVER`).

When the Remix bridge changes upstream, refresh this snapshot and keep the two LMS hooks above.

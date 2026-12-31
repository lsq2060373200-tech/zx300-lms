# bridge snapshot

`zx300_player_bridge.cpp` is a snapshot of the ZX300 Remix `libzx300_player_bridge.so` source. The bridge is the part of ZX300 Remix that runs inside `HgrmMediaPlayerApp` and reuses the stock `PlayerService`/`SoundService`.

Only the following changes are LMS-related and required for this project:

- `TAKEOVER <url> format=<ext> [start=<ms>] [source=lms|cloud]` accepts an extension and passes `/dummy.<ext>` to Sony's `FileUtil::GetFormatFromFilename`, so `/music/<id>/download` and fallback `/stream.mp3` URLs can use the real codec instead of the URL suffix.
- `take_over()` / `build_cloud_sequence()` use that hint; without a hint the old URL-extension fallback remains.
- When `start=<ms>` is present, `take_over()` pauses the sequence, calls `SeekTime(Begin, ms)` while paused, waits 20 ms, and only then calls `Play`. A progress-bar seek therefore starts at the target and never audibly starts from 0 first. The adapter still confirms the position after 400 ms and falls back to a `SEEK` command if an older bridge ignored `start`.
- `source=lms` (the LMS adapter always sends it) makes the bridge switch to the independent `fx-lms` profile after takeover; any other/old takeover keeps the cloud profile. `RESTORE` saves the active profile and restores the stock main-system profile. The three persistent profiles are `fx-stock`, `fx-cloud`, `fx-lms` under `/data/player-bridge-guard/`.
- The FX HTTP server (`127.0.0.1:18756`) now has LMS endpoints `/lms-status`, `/lms-dsee`, `/lms-direct`, `/lms-fx`, `/lms-type`, `/lms-eq`, in addition to the Remix `/r256-*` endpoints. `/lms-*` only applies when LMS is the active source; `/r256-*` only when cloud is active. Each writes only its own profile file. The LMS settings/effects UI uses these endpoints.
- The stock `OnPlayStatusUpdated` hook rate-limits its state log to state changes at most once per 2 seconds, reducing flash writes while retaining state transitions for debugging.

Everything else (stock tree helpers, volume, Bluetooth) is the Remix bridge and is unchanged. You do not have to use this copy: any bridge built from a ZX300 Remix tree that contains the `format=<ext>`, `start`, `source`, and three-profile FX support works with `lms-player` and the current QML.

Supporting files:

- `playerservice_abi.hpp`, `stock_effect_abi.hpp` — headers needed to build the bridge.
- `zx300_bridge_ctl.c` — a minimal Unix-socket client for `/tmp/zx300-walkman-player.sock` (used for testing `STATUS`, `SEEK`, `RESTORE`, `TAKEOVER`).

When the Remix bridge changes upstream, refresh this snapshot and keep the LMS hooks above (format hint, start seek, source=lms profile switching, and `/lms-*` endpoints).

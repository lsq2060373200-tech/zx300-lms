#!/bin/sh
# Build the LMS adapter, the bridge snapshot and the bridge test helper.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CXX=${CXX:-/opt/zx300-toolchain/bin/zx300-g++}
CC=${CC:-/opt/zx300-toolchain/bin/zx300-gcc}
OUT=${OUT:-"$ROOT/build"}

mkdir -p "$OUT"

echo "==> lms-player"
"$CXX" -std=c++17 -O2 -s -pthread -o "$OUT/lms-player" "$ROOT/lms-player/lms_player.cpp"

echo "==> ztctl"
"$CC" -std=gnu11 -Os -s -o "$OUT/ztctl" "$ROOT/zerotier/ztctl.c"

echo "==> bridge-ctl"
"$CXX" -x c -O2 -s -o "$OUT/bridge-ctl" "$ROOT/bridge/zx300_bridge_ctl.c"

if [ -z "${SONY_SYSROOT:-}" ] || [ -z "${SONY_LIBS:-}" ]; then
    echo "SONY_SYSROOT and/or SONY_LIBS not set; skipping libzx300_player_bridge.so (needs the device Sony libraries)" >&2
    exit 0
fi

echo "==> libzx300_player_bridge.so"
"$CXX" -std=c++17 -O2 -fPIC -shared -s \
    -I"$ROOT/bridge" -I/opt/zx300-toolchain/alsa/usr/include \
    "$ROOT/bridge/zx300_player_bridge.cpp" \
    -L"$SONY_SYSROOT/lib" -L"$SONY_SYSROOT" -L"$SONY_LIBS" -L/opt/zx300-toolchain/alsa/usr/lib \
    -lasound \
    -lPlayerServiceClient -lPlayerServiceClientUtil -lpstcore -ljson \
    -lc++ -lcxxrt -lpthread -ldl \
    -Wl,-rpath,/system/vendor/sony/lib:/system/lib \
    -o "$OUT/libzx300_player_bridge.so"

echo "done: $OUT"

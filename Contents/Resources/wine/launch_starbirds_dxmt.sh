#!/bin/bash
# launch_starbirds_dxmt.sh
# Launches StarBirds.exe with DXMT via Wine Stable + macdrv shim
#
# The macdrv_shim.so provides the "macdrv_functions" struct that DXMT
# needs by reimplementing the Metal view creation using ObjC runtime,
# bridging the gap between Wine Stable's stripped winemac.so and DXMT's
# dlsym-based symbol lookup.

WINE_DIR="/Applications/Wine Stable.app/Contents/Resources/wine"
WINE_BIN="${WINE_DIR}/bin/wine"
GAME_EXE="/Users/shashwath/Documents/WGBKP/Star.Birds.SteamRIP.com/StarBirds/StarBirds.exe"
SHIM_SO="${WINE_DIR}/lib/wine/x86_64-unix/macdrv_shim.so"

# Set Wine PATH
export PATH="${WINE_DIR}/bin:$PATH"

# Use default wine prefix
export WINEPREFIX="/Users/shashwath/.wine"

# CRITICAL: Inject the macdrv shim so DXMT can find macdrv_functions
export DYLD_INSERT_LIBRARIES="${SHIM_SO}"

# DXMT logging for debugging
export DXMT_LOG_LEVEL=info

# Don't set DLL overrides to native - DXMT is installed as builtin
# (replaces Wine's built-in d3d11.dll/dxgi.dll)

echo "=== Launching StarBirds with DXMT ==="
echo "Wine: ${WINE_BIN}"
echo "Shim: ${SHIM_SO}"
echo "Game: ${GAME_EXE}"
echo "DXMT Log Level: ${DXMT_LOG_LEVEL}"
echo ""

"${WINE_BIN}" "${GAME_EXE}" 2>&1

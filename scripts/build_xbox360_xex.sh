#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
XSDK_COMMIT="9e6de98f6b5d737bce0fecd2864edae94bdd2637"
XSDK_SOURCE="${RUNNER_TEMP:-/tmp}/xsdk"
PREFIX="${XSDK_TOOLCHAIN:-${RUNNER_TEMP:-/tmp}/xsdk-gcc}"
WORK="${XSDK_WORK:-${RUNNER_TEMP:-/tmp}/xsdk-gcc-work}"
BUILD_DIR="${RUNNER_TEMP:-/tmp}/gfn360-build"

if [[ ! -d "$XSDK_SOURCE/.git" ]]; then
    git init "$XSDK_SOURCE"
    git -C "$XSDK_SOURCE" remote add origin https://github.com/xenosworks/xsdk.git
fi

git -C "$XSDK_SOURCE" fetch --depth 1 origin "$XSDK_COMMIT"
git -C "$XSDK_SOURCE" checkout --detach FETCH_HEAD

if [[ ! -x "$PREFIX/bin/powerpc-xsdk-elf-gcc" ]]; then
    PREFIX="$PREFIX" WORK="$WORK" JOBS=2 bash "$XSDK_SOURCE/tools/toolchain/build.sh"
fi

make -C "$XSDK_SOURCE" -j2 TOOLCHAIN="$PREFIX/bin/powerpc-xsdk-elf-" \
    build/libxsdk.a build/host/libxsc.so

cmake -S "$ROOT/app" -B "$BUILD_DIR" -G Ninja \
    -DCMAKE_TOOLCHAIN_FILE="$XSDK_SOURCE/cmake/xsdk.cmake" \
    -DXSDK_TOOLCHAIN="$PREFIX" \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo

cmake --build "$BUILD_DIR"

XEX="$BUILD_DIR/gfn360.xex"
test -s "$XEX"
python3 - "$XEX" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
data = p.read_bytes()
if data[:4] != b"XEX2":
    raise SystemExit(f"Invalid XEX magic: {data[:4]!r}")
print(f"XEX2 verified: {p.name}, {len(data)} bytes")
PY

PACKAGE="$ROOT/dist/GEFORCE-NOW-X360-AURORA"
APP_DIR="$PACKAGE/GEFORCE-NOW-X360"
IMPORT_DIR="$PACKAGE/Aurora/User/Import/47464E58"

rm -rf "$PACKAGE"
mkdir -p "$APP_DIR" "$IMPORT_DIR" "$PACKAGE/licenses"
cp "$XEX" "$APP_DIR/GEFORCE-NOW-X360.xex"
python3 -m venv "$RUNNER_TEMP/art-venv"
"$RUNNER_TEMP/art-venv/bin/pip" install --disable-pip-version-check pillow cairosvg
"$RUNNER_TEMP/art-venv/bin/python" "$ROOT/tools/build_aurora_assets.py" \
    --source "$ROOT/assets/cover.svg" --output "$IMPORT_DIR"
cp "$XSDK_SOURCE/LICENSE" "$PACKAGE/licenses/LICENSE-xsdk"
cp "$XSDK_SOURCE/THIRD_PARTY_NOTICES.md" "$PACKAGE/licenses/THIRD_PARTY_NOTICES-xsdk.md"
cp "$ROOT/docs/AURORA-PACKAGE.md" "$PACKAGE/LEIA-ME.txt"
cp "$ROOT/assets/cover.svg" "$PACKAGE/cover-source.svg"

cd "$ROOT/dist"
python3 - <<'PY'
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile
folder = Path("GEFORCE-NOW-X360-AURORA")
with ZipFile("GEFORCE-NOW-X360-AURORA.zip", "w", ZIP_DEFLATED, compresslevel=9) as z:
    for path in folder.rglob("*"):
        if path.is_file():
            z.write(path, path.relative_to(folder.parent))
print("Package created: GEFORCE-NOW-X360-AURORA.zip")
PY

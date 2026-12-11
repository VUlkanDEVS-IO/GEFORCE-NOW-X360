#!/usr/bin/env bash
set -euo pipefail

ROOT="${GITHUB_WORKSPACE:-$(cd "$(dirname "$0")/.." && pwd)}"
PINNED_COMMIT="6be28d945d6a26919ec451db62c2b23bda0cd6a4"
SOURCE_DIR="${RUNNER_TEMP:-/tmp}/free60-libxenon"
PREFIX="${DEVKITXENON:-$ROOT/.cache/devkitxenon}"

if [[ ! -d "$SOURCE_DIR/.git" ]]; then
    git init "$SOURCE_DIR"
    git -C "$SOURCE_DIR" remote add origin https://github.com/Free60Project/libxenon.git
fi

git -C "$SOURCE_DIR" fetch --depth 1 origin "$PINNED_COMMIT"
git -C "$SOURCE_DIR" checkout --detach FETCH_HEAD

export DEVKITXENON="$PREFIX"
export PATH="$DEVKITXENON/bin:$DEVKITXENON/usr/bin:$PATH"

if [[ ! -x "$DEVKITXENON/bin/xenon-gcc" ]]; then
    (
        cd "$SOURCE_DIR/toolchain"
        PREFIX="$DEVKITXENON" PARALLEL=-j2 ./build-xenon-toolchain toolchain
    )
fi

if [[ ! -f "$DEVKITXENON/usr/lib/libxenon.a" ]]; then
    (
        cd "$SOURCE_DIR/toolchain"
        PREFIX="$DEVKITXENON" PARALLEL=-j2 ./build-xenon-toolchain libxenon
    )
fi

make -C "$ROOT/probe" clean
make -C "$ROOT/probe"

BINARY="$ROOT/probe/gfn360_probe.elf32"
mkdir -p "$ROOT/dist"
cp "$BINARY" "$ROOT/dist/"
readelf -h "$ROOT/dist/gfn360_probe.elf32" | tee "$ROOT/dist/elf-header.txt"

readelf -h "$ROOT/dist/gfn360_probe.elf32" | grep -q 'Class:.*ELF32'
readelf -h "$ROOT/dist/gfn360_probe.elf32" | grep -q 'Data:.*big endian'
readelf -h "$ROOT/dist/gfn360_probe.elf32" | grep -q 'Machine:.*PowerPC'

printf 'Free60 libxenon commit: %s\n' "$PINNED_COMMIT" > "$ROOT/dist/build-info.txt"
printf 'Output: gfn360_probe.elf32 (ELF32 big-endian PowerPC)\n' >> "$ROOT/dist/build-info.txt"

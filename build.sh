#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$ROOT/source"
BASE=adccb1f56405d993f8e87d33ec1749a9c522718c
LIBS=ebd7680c7f5c6675fdc3f4f61fa0911e7b6d2b44
if [[ ! -d "$SOURCE/.git" ]]; then
  git init "$SOURCE"
  git -C "$SOURCE" remote add origin https://github.com/phjoker/etlegacy.git
  git -C "$SOURCE" fetch --depth 1 origin "$BASE"
  git -C "$SOURCE" checkout --detach FETCH_HEAD
fi
[[ "$(git -C "$SOURCE" rev-parse HEAD)" == "$BASE" ]]
git -C "$SOURCE" submodule update --init libs
[[ "$(git -C "$SOURCE/libs" rev-parse HEAD)" == "$LIBS" ]]
if git -C "$SOURCE" apply --reverse --check "$ROOT/mapviewer.patch" >/dev/null 2>&1; then
  :
else
  git -C "$SOURCE" apply --check "$ROOT/mapviewer.patch"
  git -C "$SOURCE" apply "$ROOT/mapviewer.patch"
fi
if [[ "${1:-}" == "--source-only" ]]; then exit 0; fi
command -v emcmake >/dev/null
command -v cmake >/dev/null
command -v ninja >/dev/null
export CI_ETL_DESCRIBE=v2.86.2 CI_ETL_TAG=v2.86.2
emcmake cmake -S "$SOURCE" -B "$ROOT/build/client" -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build "$ROOT/build/client" --parallel 2
emcmake cmake -S "$SOURCE" -B "$ROOT/build/server" -G Ninja -DCMAKE_BUILD_TYPE=Release -DETL_EM_SERVER=ON
cmake --build "$ROOT/build/server" --parallel 2
OUT="$ROOT/output"
mkdir -p "$OUT/legacy" "$OUT/server/legacy"
cp "$ROOT/build/client/etl.js" "$ROOT/build/client/etl.wasm" "$OUT/"
cp "$ROOT/build/client/legacy/cgame.mp.wasm32.so" "$ROOT/build/client/legacy/ui.mp.wasm32.so" "$OUT/legacy/"
cp "$ROOT/build/server/etlded.js" "$ROOT/build/server/etlded.wasm" "$OUT/server/"
cp "$ROOT/build/server/legacy/qagame.mp.wasm32.so" "$OUT/server/legacy/"

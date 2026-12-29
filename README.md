# Wolfenstein ciTy Mapviewer Engine

ET: Legacy 2.86.2 WebAssembly engine, modified for Wolfenstein ciTy (rtcw-city.de), 2026-12-29.

- [Base source](https://github.com/phjoker/etlegacy/tree/adccb1f56405d993f8e87d33ec1749a9c522718c)
- [Library source](https://github.com/etlegacy/etlegacy-libs/tree/ebd7680c7f5c6675fdc3f4f61fa0911e7b6d2b44)
- [Original ET source](https://github.com/id-Software/Enemy-Territory)

`bash build.sh --source-only` obtains the pinned source and applies `mapviewer.patch`. To build the JS/WASM engine and game modules, use `bash build.sh` with Emscripten 7.0.5, CMake 4.3.3 and Ninja 1.13.2 on PATH. The complete rebuild has not yet been verified. No binaries or game media are included here.

GPL-3.0-or-later, with the original id Software additional terms; see `COPYING.txt`. Original copyright and third-party notices remain in the pinned source.

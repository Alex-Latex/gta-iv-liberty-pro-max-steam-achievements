#!/bin/bash
# Clones Liberty Pro Max, applies the patches of this repository and leaves it ready to build.
# Usage: ./apply.sh [folder]        (default folder: liberty-pro-max)
# LPM_REF=main ./apply.sh           (patches on the newest Liberty Pro Max instead of the tested commit)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-liberty-pro-max}"
REF="${LPM_REF:-b515cad}"   # the Liberty Pro Max commit these patches were made and tested on

[ -e "$DEST" ] && { echo "The folder '$DEST' already exists: give another name or remove it."; exit 1; }
command -v git >/dev/null || { echo "git is needed."; exit 1; }

echo "== Cloning Liberty Pro Max ($REF)"
git clone https://github.com/Awis13/liberty-pro-max "$DEST"
cd "$DEST"
git checkout -q "$REF"

echo "== Applying patches/liberty-pro-max.patch"
git apply --check "$HERE/patches/liberty-pro-max.patch" || { echo "The patch does not apply to $REF."; exit 1; }
git apply "$HERE/patches/liberty-pro-max.patch"

if [ -f "$HERE/patches/x86recomp.patch" ]; then
  echo "== Cloning x86recomp (the commit pinned in X86RECOMP) and applying patches/x86recomp.patch"
  mkdir -p vendor
  git clone -q --branch liberty https://github.com/Awis13/x86recomp vendor/x86recomp
  git -C vendor/x86recomp checkout -q "$(cut -d' ' -f2 X86RECOMP)"
  git -C vendor/x86recomp apply --check "$HERE/patches/x86recomp.patch" || { echo "The x86recomp patch does not apply."; exit 1; }
  git -C vendor/x86recomp apply "$HERE/patches/x86recomp.patch"
else
  echo "== Cloning x86recomp (the commit pinned in X86RECOMP)"
  mkdir -p vendor
  git clone -q --branch liberty https://github.com/Awis13/x86recomp vendor/x86recomp
  git -C vendor/x86recomp checkout -q "$(cut -d' ' -f2 X86RECOMP)"
fi

cat <<MSG

Ready in: $PWD
Now build it with your own GTA IV 1.0.8.0 (Builder, or by hand as docs/building.md says):

  brew install cmake ninja sdl3 ffmpeg llvm@22 glslang spirv-cross python
  export GTAIV_GAME_DIR="/path/to/Grand Theft Auto IV"
  cmake --preset release && cmake --build --preset release
  tools/lift.sh
  cmake --preset release && cmake --build --preset release

The app is out/build/release/Liberty Pro Max.app
MSG

#!/bin/bash
# Builds build/BasementFiles-<version>-Linux.zip. Needs Godot 4.8 with its Linux export template.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=$(sed -n 's/^config\/version="\(.*\)"/\1/p' game/project.godot)
grep -q "const VERSION := \"$VERSION\"" game/game.gd || { echo "game.gd and project.godot disagree on the version"; exit 1; }
[ -f "docs/changelog/$VERSION.md" ] || { echo "docs/changelog/$VERSION.md is missing"; exit 1; }
if grep -l "compress/mode=0" game/art/*.import; then echo "those pictures would go in at five times the size: compress/mode=1 and lossy_quality=0.82"; exit 1; fi
mkdir -p build
rm -rf build/BasementFiles "build/BasementFiles-$VERSION-Linux.zip"
mkdir -p build/BasementFiles
godot --headless --path game --import
XDG_DATA_HOME=$(mktemp -d) godot --headless --fixed-fps 60 --path game -s res://tests/ahead.gd # the shapes that town is made of, to be made while he's on the title screen
[ -s game/ahead.dat ]
godot --headless --path game --export-release Linux ../build/BasementFiles/BasementFiles.x86_64
[ -s build/BasementFiles/BasementFiles.x86_64 ]
godot --headless --path game -s res://tests/licenses.gd -- "$PWD/build/BasementFiles/LICENSES.txt"
sed "s/{VERSION}/$VERSION/" release/README.txt > build/BasementFiles/README.txt
cp release/install-basement-files.sh build/BasementFiles/
cp -r release/steam-art build/BasementFiles/steam-art
chmod +x build/BasementFiles/BasementFiles.x86_64 build/BasementFiles/install-basement-files.sh
(cd build && python3 - "BasementFiles-$VERSION-Linux.zip" <<'PY'
import os, sys, zipfile
with zipfile.ZipFile(sys.argv[1], "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for root, _, files in os.walk("BasementFiles"):
        for f in sorted(files):
            z.write(os.path.join(root, f))
PY
)
echo "build/BasementFiles-$VERSION-Linux.zip"

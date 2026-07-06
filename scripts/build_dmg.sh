#!/bin/bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$ROOT/build"; APP="$BUILD/SOJU.app"
[ -d "$APP" ] || { echo "먼저 build_app.sh 실행"; exit 1; }
STAGE="$BUILD/stage"; rm -rf "$STAGE"; mkdir -p "$STAGE/.background"
ditto "$APP" "$STAGE/SOJU.app"
ln -s /Applications "$STAGE/Applications"
cp "$BUILD/dmgicon.icns" "$STAGE/.VolumeIcon.icns" 2>/dev/null || true
python3 "$ROOT/scripts/build_dmg_bg.py" "$STAGE/.background/bg.png"
hdiutil create -volname "SOJU" -srcfolder "$STAGE" -ov -format ULMO "$BUILD/SOJU.dmg"
echo "완성: $BUILD/SOJU.dmg"

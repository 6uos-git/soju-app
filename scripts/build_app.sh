#!/bin/bash
# SOJU.app 빌드 (Wine Stable.app 설치 필요)
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WINE_SRC="/Applications/Wine Stable.app/Contents/Resources/wine"
[ -d "$WINE_SRC" ] || { echo "Wine Stable.app 이 필요합니다: https://wiki.winehq.org/MacOS"; exit 1; }
BUILD="$ROOT/build"; APP="$BUILD/SOJU.app"
rm -rf "$BUILD"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
# 1) 아이콘
python3 "$ROOT/scripts/build_icon.py"
cp "$BUILD/appicon.icns" "$APP/Contents/Resources/icon.icns"
# 2) Swift 컴파일
swiftc -O -o "$APP/Contents/MacOS/SOJU" "$ROOT/src/main.swift" -framework Cocoa
# 3) Info.plist
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>SOJU</string>
<key>CFBundleIdentifier</key><string>local.soju</string>
<key>CFBundleExecutable</key><string>SOJU</string>
<key>CFBundleIconFile</key><string>icon</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>LSMinimumSystemVersion</key><string>11.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
# 4) Wine 번들
ditto "$WINE_SRC" "$APP/Contents/Resources/wine"
# 용량 절감: 브라우저(gecko)/.NET(mono)/문서 제거
W="$APP/Contents/Resources/wine"
rm -rf "$W/share/wine/gecko" "$W/share/wine/mono" "$W/share/man" "$W/share/doc" "$W/include"
codesign --force --deep --sign - "$APP"
echo "완성: $APP"

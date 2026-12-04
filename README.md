# 🍾 SOJU

**English** | [한국어](README.ko.md)

A dead-simple Windows `.exe` launcher for macOS. **Wine is bundled inside the app**, so there is nothing else to install: drag a `.exe` onto the window and it runs.

## Features
- Wine bundled, fully self-contained: no Wine, Homebrew or bottles to set up
- Drag-and-drop window, or drop a `.exe` onto the app icon
- The Wine prefix (`~/.wine`) is created automatically on first launch
- Native Swift/Cocoa app, about 100 lines of source

## Install
1. Download `SOJU.dmg` (~87 MB) from [Releases](../../releases/latest).
2. Open it and drag **SOJU** into **Applications**.
3. First launch: the app is not notarized by Apple yet, so macOS will block it.
   Open **System Settings → Privacy & Security** and click **Open Anyway**.
   Or run this once in Terminal:
   ```bash
   xattr -dr com.apple.quarantine /Applications/SOJU.app
   ```

### Requirements
- macOS 11 (Big Sur) or later
- Apple Silicon Macs need **Rosetta 2** (the bundled Wine is x86_64). macOS asks to install it the first time.

## Usage
Open SOJU and drag a Windows `.exe` into the window. The first run takes a little longer while the Wine prefix is created.

## Limitations
- This is plain Wine, so programs that need hardware drivers or .NET may not work.
- Not meant for modern 3D games (no D3DMetal/DXVK layer).

## Build from source
> Requires [Wine Stable.app](https://wiki.winehq.org/MacOS), Xcode Command Line Tools, and Python (Pillow, numpy).
```bash
pip3 install pillow numpy
bash scripts/build_app.sh     # creates build/SOJU.app (with Wine bundled)
bash scripts/build_dmg.sh     # creates build/SOJU.dmg
```

## Test exe
`src/smiletest.c` is a small Win32 program that opens a "SUCCESS!" window.
```bash
x86_64-w64-mingw32-gcc -O2 -o SmileTest.exe src/smiletest.c -mwindows -lgdi32 -luser32
```

## Project layout
```
src/main.swift         SOJU app (drop window)
src/smiletest.c        Test exe source
scripts/build_*.sh     App / DMG build
scripts/build_icon.py  Icon generation (uses assets/soju.png)
assets/soju.png        Icon source
```

## License
SOJU's own code is released under the MIT License.

The app bundles [Wine](https://www.winehq.org/), which is licensed under the GNU LGPL 2.1 or later. Wine's source code is available at <https://gitlab.winehq.org/wine/wine>.

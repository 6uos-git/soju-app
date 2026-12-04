# 🍾 SOJU

[English](README.md) | **한국어**

macOS용 초간단 Windows `.exe` 실행기입니다. **Wine을 앱 안에 내장**해서 따로 설치할 것이 없고, 창에 `.exe`를 드래그하면 바로 실행됩니다.

## 특징
- Wine 내장(자립형): Wine, Homebrew, 별도 설정 불필요
- 드래그-드롭 실행 창, 앱 아이콘에 `.exe`를 떨어뜨려도 실행
- 첫 실행 시 Wine 프리픽스(`~/.wine`) 자동 생성
- Swift/Cocoa 네이티브 앱, 소스 약 100줄

## 설치
1. [Releases](../../releases/latest)에서 `SOJU.dmg`(약 87MB)를 다운로드합니다.
2. DMG를 열고 **SOJU**를 **Applications**로 드래그합니다.
3. 첫 실행: 아직 Apple 공증을 받지 않은 앱이라 macOS가 실행을 막습니다.
   **시스템 설정 → 개인정보 보호 및 보안**에서 **그래도 열기**를 누르세요.
   또는 터미널에서 한 번 실행합니다:
   ```bash
   xattr -dr com.apple.quarantine /Applications/SOJU.app
   ```

### 요구 사항
- macOS 11(Big Sur) 이상
- Apple Silicon Mac은 **Rosetta 2**가 필요합니다(내장 Wine이 x86_64용). 처음 실행할 때 macOS가 설치를 안내합니다.

## 사용법
SOJU를 열고 Windows `.exe` 파일을 창에 드래그하세요. 첫 실행은 Wine 프리픽스를 만드느라 조금 더 걸립니다.

## 한계
- 일반 Wine이라 하드웨어 드라이버나 .NET이 필요한 프로그램은 제대로 동작하지 않을 수 있습니다.
- 최신 3D 게임용이 아닙니다(D3DMetal/DXVK 미포함).

## 직접 빌드
> 빌드에는 [Wine Stable.app](https://wiki.winehq.org/MacOS), Xcode Command Line Tools, Python(Pillow, numpy)이 필요합니다.
```bash
pip3 install pillow numpy
bash scripts/build_app.sh     # build/SOJU.app 생성 (Wine 번들)
bash scripts/build_dmg.sh     # build/SOJU.dmg 생성
```

## 테스트 exe
`src/smiletest.c`는 실행하면 "SUCCESS!" 창이 뜨는 Win32 테스트 프로그램입니다.
```bash
x86_64-w64-mingw32-gcc -O2 -o SmileTest.exe src/smiletest.c -mwindows -lgdi32 -luser32
```

## 구조
```
src/main.swift         SOJU 앱(드롭 창) 소스
src/smiletest.c        테스트 exe 소스
scripts/build_*.sh     앱/DMG 빌드
scripts/build_icon.py  아이콘 생성(assets/soju.png 사용)
assets/soju.png        아이콘 원본
```

## 라이선스
SOJU 자체 코드는 MIT 라이선스입니다.

앱에는 [Wine](https://www.winehq.org/)이 포함되어 있으며, Wine은 GNU LGPL 2.1 이상으로 배포됩니다. Wine 소스 코드는 <https://gitlab.winehq.org/wine/wine>에서 받을 수 있습니다.

# 🍾 SOJU

macOS용 초간단 Windows exe 실행기. **Wine을 내장**해서 별도 설치 없이, 창에 `.exe`를 드래그하면 실행됩니다.

## 특징
- Wine 내장(자립형) — 사용자는 Wine 설치 불필요
- 드래그-드롭 실행 창
- 첫 실행 시 `~/.wine` 자동 초기화

## 설치 (배포판)
[Releases](../../releases)에서 `SOJU.dmg` 다운로드 → 열고 SOJU를 Applications로 드래그.

## 직접 빌드
> 빌드에는 [Wine Stable.app](https://wiki.winehq.org/MacOS)과 Xcode CLT, Python(Pillow/numpy)이 필요합니다.
```bash
pip3 install pillow numpy
bash scripts/build_app.sh     # build/SOJU.app 생성 (Wine 번들)
bash scripts/build_dmg.sh     # build/SOJU.dmg 생성
```

## 테스트 exe
`src/smiletest.c` — 실행하면 "SUCCESS!" 창이 뜨는 Win32 테스트 프로그램.
```bash
x86_64-w64-mingw32-gcc -O2 -o SmileTest.exe src/smiletest.c -mwindows -lgdi32 -luser32
```

## 구조
```
src/main.swift       SOJU 앱(드롭 창) 소스
src/smiletest.c      테스트 exe 소스
scripts/build_*.sh   앱/DMG 빌드
scripts/build_icon.py 아이콘 생성(assets/soju.png 사용)
assets/soju.png      아이콘 원본
```

## 주의
- 하드웨어 드라이버/.NET이 필요한 프로그램은 Wine 특성상 완전 동작하지 않을 수 있습니다.

## License
MIT

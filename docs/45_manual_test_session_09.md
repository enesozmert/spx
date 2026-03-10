# Manual Test Session 09

## Tarih

- 2026-03-09

## Ortam

- Host: Windows
- Build: CMake + MinGW Makefiles
- Binary: `X:\build-mingw\spx.exe`
- Runtime dogrulamasi: `spx-arch-tests:latest` container

## Lokal build dogrulamasi

Calistirilan komut:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
X:\build-mingw\spx.exe --video --help
```

Sonuc:

- Build basarili.
- `--video --help` usage'de generic `output` semantigi goruldu.

## Container icinde manuel runtime

Fixture:

- `ffmpeg testsrc` ile uretilmis kucuk `input.mp4`

Calistirilan komutlar:

```sh
./spx --video tests/.manual-video-formats/input.mp4 tests/.manual-video-formats/output.mkv 2
./spx --video tests/.manual-video-formats/input.mp4 tests/.manual-video-formats/output.mov 2
ffprobe -v error -show_entries format=format_name -of default=noprint_wrappers=1:nokey=1 tests/.manual-video-formats/output.mkv
ffprobe -v error -show_entries format=format_name -of default=noprint_wrappers=1:nokey=1 tests/.manual-video-formats/output.mov
```

## Sonuclar

- `output.mkv` probe sonucu: `matroska,webm`
- `output.mov` probe sonucu: `mov,mp4,m4a,3gp,3g2,mj2`
- Input boyutu: `2109`
- MKV output boyutu: `1675`
- MOV output boyutu: `1929`
- MKV stderr boyutu: `0`
- MOV stderr boyutu: `0`
- Output'lar input'tan binary olarak farkli uretildi.

## Yorum

Bu oturum, `.mp4` disindaki `mkv` ve `mov` output yollarinin da gercek
preview runtime'i ile calistigini dogruladi.

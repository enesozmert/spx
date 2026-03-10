# Manual Test Session 08

## Tarih

- 2026-03-09

## Ortam

- Host: Windows
- Build: CMake + MinGW Makefiles
- Binary: `X:\build-mingw\spx.exe`
- Input: `tests/.manual-local/input.png`

## Calistirilan komutlar

```powershell
X:\build-mingw\spx.exe --image tests/.manual-local/input.png tests/.manual-local/output-from-png.bmp 2
X:\build-mingw\spx.exe --image tests/.manual-local/input.png tests/.manual-local/output-from-png.jpg 2
```

## Sonuclar

- BMP output komutu `0` exit code ile gecti.
- JPEG output komutu `0` exit code ile gecti.
- `output-from-png.bmp` boyutu: `186`
- `output-from-png.jpg` boyutu: `695`
- BMP header imzasi: `42 4D`
- JPEG header imzasi: `FF D8`
- Iki output da input'tan binary olarak farkli uretildi.

## Yorum

Bu oturum, kullanicinin bekledigi BMP output yolunun lokal Windows binary
uzerinde gercekten calistigini ve JPEG output'un da ayni build ile
dogrulandigini gosterdi.

# Video Mode Results

## Tarih

- 2026-03-09

## Kapsam

`spx.exe` altina `--video` komut yolu eklendi.

Bu turun pratik sozlesmesi:

- ffmpeg'in decode edebildigi yaygin video input formatlari kabul edilir
- output `.mp4` olarak uretilir
- `cell` parametresi ile gorunur bir preview farki olusturulur
- pipeline deterministik olacak sekilde tek thread ffmpeg invocation'i kullanir

## Uygulanan degisiklikler

- `include/spx.h` icine `SPX_COMMAND_VIDEO` ve `video_cell_size` eklendi.
- `src/spx_args.c` icinde `--video <input> <output.mp4> [cell]` parse edildi.
- `src/spx_cli.c` icinde yeni command dispatch eklendi.
- `src/spx_video.c` icinde ffmpeg tabanli video preview pipeline yazildi.
- `Makefile` ve `CMakeLists.txt` yeni modulu derleyecek sekilde guncellendi.

## Red -> Green ozeti

Ilk red kosu:

- Toplam: 32
- Basarili: 29
- Basarisiz: 3
- Kirma noktasi:
  - `video_mode_help_and_errors`
  - `video_mode_output_formats`
  - `video_mode_build_equivalence`

Green kosu:

- Toplam: 32
- Basarili: 32
- Basarisiz: 0

## Dogrulama

Arch Linux container:

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

Windows + MinGW:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
X:\build-mingw\spx.exe --video --help
cmd /c subst X: /D
```

## Notlar

- Video mode runtime aninda `ffmpeg` gerektirir.
- Bu turda yalnizca ilk video stream islenir.
- Bu turda audio stream korunmaz; output sessiz MP4 preview olarak yazilir.

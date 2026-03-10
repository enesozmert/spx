# Video Output Formats Results

## Tarih

- 2026-03-09

## Kapsam

`--video` komutunun output tarafi `.mp4` ile sinirli durumdan common
container extension destegine genisletildi.

Bu turdaki destek:

- MP4
- MKV
- MOV

## Uygulanan degisiklikler

- `tests/arch/run.sh` unsupported output extension ve MKV/MOV output
  beklentileri ile guncellendi.
- `src/spx_video.c` output extension bazli ffmpeg profile dispatch ile
  guncellendi.
- `src/spx_args.c` usage metni generic output semantigine cekildi.

## Red -> Green ozeti

Red kosu:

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

Calistirilan komut:

```powershell
docker run --rm -v "${PWD}:/workspace" -w /workspace spx-arch-tests:latest sh tests/arch/run.sh
```

## Not

Bu tur, video output tarafini pragmatik sekilde genisletir. "Tum video
formatlari" gibi sinirsiz bir iddia kurmaz; kapsam ffmpeg ile guvenilir
sekilde dogrulanan container profilleriyle sinirlidir.

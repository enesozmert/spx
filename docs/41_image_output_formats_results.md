# Image Output Formats Results

## Tarih

- 2026-03-09

## Kapsam

`--image` komutunun output tarafi PNG-only durumdan common output extension
destegine genisletildi.

Bu turdaki destek:

- PNG
- BMP
- JPG
- JPEG
- TGA

## Uygulanan degisiklikler

- `tests/arch/run.sh` unsupported output extension ve BMP/JPEG output
  beklentileri ile guncellendi.
- `src/spx_image.c` output extension bazli writer dispatch ile guncellendi.
- JPEG output icin RGBA -> RGB buffer donusumu eklendi.
- `src/spx_args.c` usage metni generic output semantigine cekildi.

## Red -> Green ozeti

Ilk red kosu:

- Toplam: 32
- Basarili: 30
- Basarisiz: 2
- Kirma noktasi:
  - `image_mode_help_and_errors`
  - `image_mode_output_formats`

Green kosu:

- Toplam: 32
- Basarili: 32
- Basarisiz: 0

## Dogrulama

Calistirilan komut:

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

## Not

Bu tur, image output tarafini genisletir; "tum image formatlari" gibi
sinirsiz bir iddia kurmaz. Kapsam, mevcut encoder backend'in destekledigi
common output extension'larla sinirlidir.

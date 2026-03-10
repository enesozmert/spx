# Image Mode TDD

## Tarih

- 2026-03-09

## Hedef

BMP-only pilot yerine `spx.exe --image` altinda ortak bir image pipeline
acmak.

Bu turun pragmatic hedefi:

- common raster image input'larini kabul etmek
- output'u PNG olarak uretmek
- `cell` tabanli pixelate preview efekti uygulamak
- ayrik `spx_bmp_preview` binary'sini kapsam disina cikarmak

## Test-First Basliklar

### 1. CLI ve hata akisleri

- `spx --image --help`
- invalid cell size hata yolu
- non-image input hata yolu

### 2. Coklu input formatlari

- PNG input -> PNG output
- JPEG input -> PNG output
- BMP input -> PNG output

### 3. Build equivalence

- Make single-thread
- Make OpenMP
- CMake single-thread

uc build yolu ayni image-mode output'unu uretmeli.

## Teknik Not

Bu turda "tum image formatlari" ifadesi pratikte yaygin raster input
formatlari olarak yorumlanacak. Evrensel format kapsami iddia edilmeyecek.

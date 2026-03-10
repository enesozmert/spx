# BMP Adapter Results

## Tarih

- 2026-03-09

## Uygulanan Degisiklikler

- Ayrik `spx_bmp_preview` executable'i eklendi.
- 24-bit uncompressed BMP parser'i yazildi.
- Deterministik block-average pixelate preview efekti eklendi.
- Makefile ve CMake, yeni executable'i derleyecek sekilde guncellendi.

## Kirmizi -> Yesil Gecis

TDD fazinda ilk kosu:

- Toplam test: 29
- Basarili: 26
- Basarisiz: 3

Kirilan basliklar:

- BMP preview CLI
- BMP preview output
- BMP preview build equivalence

Implementasyondan sonra ikinci kosu:

- Toplam test: 29
- Basarili: 29
- Basarisiz: 0

## Dogrulanan Davranislar

- `spx_bmp_preview --help` calisiyor.
- Gecersiz cell size temiz hata veriyor.
- BMP olmayan input temiz hata veriyor.
- BMP output valid dosya boyutu ve header'i koruyor.
- Pixel data degisiyor.
- Make single-thread, Make OpenMP ve CMake build'leri ayni ciktiyi veriyor.

## Calistirilan Komut

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

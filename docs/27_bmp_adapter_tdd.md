# BMP Adapter TDD

## Tarih

- 2026-03-09

## Neden BMP ile Baslaniyor

Image adapter fazinin ilk implementasyonu BMP ile aciliyor. Cunku:

- dependency gerektirmez
- parser kurallari nettir
- gecerli output dogrulamasi kolaydir
- CMake ve Makefile entegrasyonu sorunsuz kalir

PNG/JPEG destegi, kutuphane secimi yapildiktan sonra ayrica eklenecek.

## Test-First Hedefler

### 1. CLI ve hata akisleri

- `--help` calissin
- gecersiz cell size temiz hata versin
- BMP olmayan input temiz hata versin

### 2. Valid output

- input BMP -> output BMP
- dosya boyutu korunsun
- BMP header degismeden kalsin
- pixel data degissin

### 3. Build equivalence

- Make single-thread
- Make OpenMP
- CMake single-thread

uc build yolundaki `spx_bmp_preview` binary'leri ayni girdide ayni ciktiyi
vermeli.

## Ilk CLI Sozlesmesi

```text
spx_bmp_preview <input.bmp> <output.bmp> [cell]
spx_bmp_preview --help
```

## Beklenen Kirmizi Durum

Kod henuz yokken yeni BMP testleri fail durumunda olacak. Sonra adapter
implementasyonu yazilacak.

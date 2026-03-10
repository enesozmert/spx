# Image Mode Results

## Tarih

- 2026-03-09

## Uygulanan Degisiklikler

- Ayrik BMP binary kapsamdan cikarildi.
- `spx.exe --image` komut yolu eklendi.
- `stb_image` ile common raster input decode katmani vendor edildi.
- `stb_image_write` ile PNG output yazimi eklendi.
- Makefile ve CMake yeni image mode kaynaklarini derleyecek sekilde
  guncellendi.

## Kirmizi -> Yesil Gecis

Image mode test-first kosusu:

- Toplam test: 29
- Basarili: 26
- Basarisiz: 3

Kirilan basliklar:

- image mode CLI
- image mode output formatlari
- image mode build equivalence

Implementasyon sonrasi:

- Toplam test: 29
- Basarili: 29
- Basarisiz: 0

## Dogrulanan Davranislar

- `spx --image --help` calisiyor.
- invalid cell size temiz hata veriyor.
- non-image input temiz hata veriyor.
- PNG, JPEG ve BMP input'lari kabul ediliyor.
- output PNG olarak yaziliyor.
- Make single-thread, Make OpenMP ve CMake build'leri ayni output'u veriyor.

## Diger Notlar

- Image mode, common raster input'lari destekleyen pragmatic bir ilk
  implementasyondur.
- Evrensel "tum image formatlari" iddiasi belgeye eklenmedi.

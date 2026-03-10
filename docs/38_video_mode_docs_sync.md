# Video Mode Docs Sync

## Tarih

- 2026-03-09

## Hedef

`--video` implementasyonu tamamlandiktan sonra kullanici ve teknik
dokumanlarin mevcut kod tabaniyla birebir ayni seyi anlatmasini saglamak.

## Guncellenen dokumanlar

- `docs/README.md`
- `docs/USERMANUEL.md`
- `docs/04_build_and_portability.md`
- `docs/07_test_results.md`

## Yapilan senkronlar

- `spx --video <input> <output.mp4> [cell]` sozlesmesi eklendi.
- Windows + MinGW hizli baslangic komutlari `--video --help` ile guncellendi.
- `ffmpeg` runtime bagimliligi acikca yazildi.
- Video mode'un su an sessiz MP4 preview urettigi not edildi.
- Test sonucu `32/32 PASS` seviyesine cekildi.

## Not

Bu tur docs-only idi; kod veya test runner degistirilmedi.

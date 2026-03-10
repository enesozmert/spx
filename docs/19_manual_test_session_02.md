# Manual Test Session 02

## Tarih

2026-03-09

## Konu

Range transform modunun manuel dogrulamasi

## Calistirilan akış

1. Ornek text dosyasi olusturuldu.
2. `--offset 5 --length 12` ile range encrypt calistirildi.
3. Prefix ve suffix kisimlari gozle kontrol edildi.
4. Ayni parametrelerle range decrypt calistirildi.

## Ozet sonuc

- encrypt exit code: `0`
- decrypt exit code: `0`
- Prefix aynen korundu: `ABCDE`
- Suffix aynen korundu: `STUVWXYZ0123456789`
- Orta aralik degisti:
  - input: `ABCDEFGHIJKLMNOQRSTUVWXYZ0123456789`
  - enc:   `ABCDEHIFGMJKLOQRNSTUVWXYZ0123456789`
- decrypt sonrasinda orijinal veri birebir geri geldi:
  - `range_roundtrip=yes`

## Yorum

Bu manuel oturum, range modunun sadece secilen byte araligina dokundugunu
ve ayni range ile geri cozuldugunde dosyayi eksiksiz toparladigini gosterdi.

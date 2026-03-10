# Manual Test Session 04

## Tarih

- 2026-03-09

## Amac

Yeni `spx_bmp_preview` binary'sinin temel yardim ve output davranisini elle
dogrulamak.

## Help Komutu

```sh
./spx_bmp_preview --help
```

## Help Ciktisi

```text
Usage: ./spx_bmp_preview <input.bmp> <output.bmp> [cell]
       ./spx_bmp_preview <help|-h|--help>
Default cell size: 2
```

## Preview Oturumu

4x4, 24-bit BMP fixture ile `cell=2` kullanildi.

Manuel kontrol sonucu:

- `INPUT_SIZE=102`
- `OUTPUT_SIZE=102`
- `HEADER_MATCH=yes`
- `PIXELS_CHANGED=yes`

## Sonuc

BMP pilotu beklenen gibi:

- dosyayi acilabilir BMP olarak tutuyor
- header'i koruyor
- pixel verisini gorunur sekilde degistiriyor

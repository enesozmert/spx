# Range Mode Results

## Sonuc

Guvenli `range transform` modu eklendi.

## Saglanan davranis

- `--offset` ve `--length` birlikte verilirse yalnizca secilen byte araligi
  donusturulur.
- Aralik disindaki prefix ve suffix aynen korunur.
- `offset=0` ve `length=file_size` oldugunda tam-dosya moduyla ayni sonuc
  uretilir.
- `length=0` oldugunda islem no-op olur ve dosya aynen kopyalanir.

## CLI sozlesmesi

```text
spx enc <input> <output> <seed> [block] --offset <n> --length <n>
spx dec <input> <output> <seed> [block] --offset <n> --length <n>
```

## Teknik degisiklikler

1. `t_spx_options` icine `range_offset`, `range_length`, `has_range`
   alanlari eklendi.
2. CLI parser optional `--offset` / `--length` ciftini destekler hale
   getirildi.
3. Stream katmani:
   - prefix copy
   - range transform
   - suffix copy
   akisi ile genislestirildi.

## Dogrulama

- Arch container icinde tam test suiti calistirildi.
- Sonuc: 23/23 PASS
- Stil taramasi:
  - 80 karakter uzeri satir yok
  - `for` dongusu yok
  - yorum yok

## Guvenlik notu

Bu ozellik README'deki stealth header-preserving kullanim yerine guvenli
ve acik bir byte-range donusum araci olarak tasarlandi.

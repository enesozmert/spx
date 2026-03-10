# Manual Test Session 05

## Tarih

- 2026-03-09

## Amac

Yeni `spx --image` akisini hem help hem de gercek preview komutu ile elle
dogrulamak.

## Help Komutu

```powershell
X:\build-mingw\spx.exe --image --help
```

## Help Sonucu

- usage metni icinde `--image <input> <output.png> [cell]` satiri goruldu

## Preview Oturumu

Kucuk PNG fixture ile `cell=2` kullanildi.

Manuel kontrol sonucu:

- `INPUT_SIZE=156`
- `OUTPUT_SIZE=93`
- `DIFFER=True`

## Sonuc

Image mode beklenen gibi:

- help uzerinden erisilebilir
- input image'i donusturup PNG output uretiyor
- output, input'tan olceklenebilir bicimde farkli

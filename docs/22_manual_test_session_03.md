# Manual Test Session 03

## Tarih

- 2026-03-09

## Amac

Otomatik suite disinda yeni `dry-run` ve `manifest` akislarini elle gormek.

## Dry-Run Komutu

```sh
./spx enc sample.bin sample.enc 77 8 --offset 12 --length 20 --dry-run
```

## Dry-Run Ciktisi

```text
command: enc
input: sample.bin
output: sample.enc
seed: 77
block_size: 8
dry_run: yes
range_enabled: yes
range_offset: 12
range_length: 20
backend: single-thread
threads: 1
```

Beklenen sonuc alindi:

- output dosyasi uretilmedi
- secilen range bilgisi acikca goruldu

## Manifest Komutu

```sh
./spx enc sample.bin sample.enc 77 8 --offset 12 --length 20 --manifest sample.manifest
```

## Manifest Ciktisi

```text
spx_version=0.1.0
command=enc
input=sample.bin
output=sample.enc
seed=77
block_size=8
dry_run=no
range_enabled=yes
range_offset=12
range_length=20
backend=single-thread
threads=1
```

Ek kontrol:

- `sample.enc` boyutu `36` byte
- manifest dosyasi beklendigi gibi acik metadata anahtarlari yazdi

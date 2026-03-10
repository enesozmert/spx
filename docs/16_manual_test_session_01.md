# Manual Test Session 01

## Tarih

2026-03-09

## Ortam

- Docker Desktop
- Arch Linux container
- single-thread build

## Manuel olarak calistirilan akışlar

1. `./spx --help`
2. `./spx --version`
3. `./spx --info`
4. Kucuk bir text dosyasi ile `enc` / `dec` roundtrip
5. Ayni input/output path guard testi

## Ozet sonuc

- `help` ciktisi dogru usage bilgisini basti.
- `version` ciktisi `spx 0.1.0` olarak geldi.
- `info` ciktisi backend, thread count, default block ve target buffer
  bilgisini dogru basti.
- 28 byte'lik ornek dosyada:
  - encrypt exit code: `0`
  - decrypt exit code: `0`
  - encrypted dosya boyutu degismedi
  - decrypt sonrasi orijinal veri birebir geri geldi
  - encrypted veri orijinal veriden farkliydi
- Same-path guard testinde:
  - exit code: `1`
  - hata mesaji: `Error: input and output must be different files.`
  - orijinal dosya korunmus kaldi

## Komut akisi

Komutlar container icinde tek oturumda manuel olarak calistirildi; amac
otomatik test suite disinda kullanici akislarini gozle dogrulamakti.

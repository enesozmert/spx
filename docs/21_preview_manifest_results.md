# Preview And Manifest Results

## Tarih

- 2026-03-09

## Uygulanan Degisiklikler

- CLI parser'a `--dry-run` destegi eklendi.
- CLI parser'a `--manifest <path>` destegi eklendi.
- `dry-run` modunda plan bilgisi stdout'a yazdirildi.
- Basarili kosularda istege bagli metadata manifest dosyasi uretildi.
- Build sistemleri yeni `src/spx_preview.c` dosyasini derleyecek sekilde
  guncellendi.

## Kirmizi -> Yesil Gecis

Kod yazilmadan once yeni testler su durumda kaldi:

- Toplam test: 26
- Basarili: 23
- Basarisiz: 3

Kirilan basliklar:

- invalid `--manifest` path error mesaji
- `--dry-run` preview cikisi
- `--manifest` dosya uretimi

Implementasyondan sonra Arch container icinde tekrar kosuldu:

- Toplam test: 26
- Basarili: 26
- Basarisiz: 0

## Dogrulanan Davranislar

- `--manifest` path verilmezse acik hata mesaji doner.
- `--dry-run` dosya uretmeden islem planini gosteren basarili bir akis sunar.
- `--manifest` normal transform akisi sonunda metadata dosyasi uretir.
- Makefile single-thread, Makefile OpenMP ve CMake build yollari birlikte
  dogrulanmaya devam eder.

## Calistirilan Komut

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

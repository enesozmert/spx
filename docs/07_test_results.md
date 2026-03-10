# SPX Test Results

## 2026-03-09

Testler Docker uzerinden Arch Linux container icinde gercekten calistirildi.

## Ortam

- Host: Windows
- Runner: Docker Desktop
- Guest: `archlinux:latest`
- Toolchain: `gcc`, `make`, `cmake`, `ffmpeg`, `ffprobe`

## Sonuc

- Toplam test: 32
- Basarili: 32
- Basarisiz: 0

## Dogrulanan basliklar

- CLI error handling
- explicit help/version CLI behavior
- explicit info CLI behavior
- parser edge-case'leri
- explicit range option validation
- explicit dry-run preview behavior
- explicit manifest metadata output
- `spx --image` CLI and multi-format output validation
- `spx --video` CLI and MP4/MKV input with MP4/MKV/MOV output validation
- same input/output path guard
- empty / one-byte / two-byte / tail-only roundtrip
- range roundtrip, range boundaries ve zero-length no-op
- size preservation
- deterministic output ve seed sensitivity
- binary-safe rotation
- exact-block sifreleme farki
- default `4096` block esitligi
- cok buyuk block fallback yolu
- `encrypt` / `decrypt` synonym destegi
- bosluklu path'lerde dogru calisma
- Makefile single-thread / Makefile OpenMP / CMake single-thread cikti esitligi
- 64 MiB uzeri multi-chunk roundtrip

## Calistirilan komut

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

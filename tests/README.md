# SPX Tests

Bu klasor proje icin integration test altyapisini tutar.

## Yapi

- `arch/`: Arch Linux tabanli build ve test runner.
- `bench/`: benchmark runner ve wrapper'lari.
- `lib/`: shell assertion yardimcilari.

## Calistirma

### Arch container ile

Windows host tarafinda Docker varken:

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

### Dogrudan Arch / Unix icinde

```sh
sh tests/arch/run.sh
```

### Benchmark

Docker ile:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

Windows + lokal MinGW fallback:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

## Kapsam

- CLI hata akisleri
- explicit help/version komutlari
- explicit info komutu
- explicit range transform modu
- explicit dry-run preview modu
- explicit manifest metadata dosyasi
- ayni input/output path korumasi
- round-trip dogrulugu
- size preservation
- determinism ve seed sensitivity
- binary-safe davranis
- tail block ve exact block davranisi
- default block davranisi
- 64 MiB chunk siniri
- Makefile / CMake build yollari
- single-thread ve OpenMP backend esitligi
- `spx --image` mode'u ile common image format input'lari
- `spx --video` mode'u ile common video format input/outputlari

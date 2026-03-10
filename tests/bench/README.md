# SPX Benchmark Runner

Bu klasor performans odakli benchmark runner'larini tutar.

## Kullanim

Arch / Unix:

```sh
sh tests/bench/run.sh
```

Windows + Docker:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

Windows + local MinGW fallback:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

## Urettigi ciktilar

- `tests/.bench/results/benchmark.tsv`: ham medyan sure verisi
- `tests/.bench/results/benchmark-summary.md`: insan-okur ozet tablo
- `tests/.bench/local-results/benchmark-summary.md`: Windows lokal fallback

Arch runner, buyuk benchmark workload'larini container icindeki
`/tmp/spx-bench` altinda olusturur. Boylece Docker bind mount I/O cezasi
olcumleri bozmaz; sadece ozet ve log dosyalari repo'ya geri yazilir.

## Kapsam

- `make` single-thread core throughput
- `make USE_OPENMP=1` core throughput
- default `cmake` build throughput
- block size sweep
- range mode overhead
- image mode latency
- video mode latency
- Windows'ta Docker kapaliysa CMake + MinGW fallback baseline'i

# Benchmark Baseline Results

## Kosu notu

Planlanan ana yol `tests/bench/run.sh` ile Arch Docker benchmark'iydi.
Ancak bu makinede benchmark aninda Docker daemon kapaliydi. Bu nedenle ilk
baseline, ayni benchmark fazinin lokal fallback'i olan
`tests/bench/run-local.ps1` ile Windows + MinGW ortaminda alindi.

## Komut

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

## Ortam

- host: `DESKTOP-8GT09CM`
- compiler: `gcc.exe (MinGW.org GCC-6.3.0-1) 6.3.0`
- backend: single-thread
- workload: `enc`, 128 MiB random input
- run count: 3
- metric: medyan wall-clock ve MiB/s

## Baseline tablo

| Scenario | Median ms | MiB/s |
| --- | ---: | ---: |
| `cmake-default-core-128m-block4096` | `665.50` | `192.34` |
| `cmake-release-core-128m-block4096` | `446.67` | `286.57` |
| `cmake-default-core-128m-block16384` | `458.32` | `279.28` |
| `cmake-release-core-128m-block16384` | `297.89` | `429.69` |

## Ilk analiz

Release build ayni kodu daha hizli calistirdi:

- block `4096` senaryosunda yaklasik `%49`
- block `16384` senaryosunda yaklasik `%54`

Bu tablo, ilk odagin algoritma degil build konfigrasyonu olmasi gerektigini
gosterdi. Varsayilan CMake build yolunda optimizasyon seviyesi dusuk
kaliyor, explicit `Release` ise beklenen throughput bandina cikiyordu.

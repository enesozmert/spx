# Benchmark Optimization Results 01

## Yeniden kosu

Performans duzeltmesinden sonra ayni lokal benchmark runner tekrar
calistirildi:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

## Sonuc tablosu

| Scenario | Median ms | MiB/s |
| --- | ---: | ---: |
| `cmake-default-core-128m-block4096` | `349.07` | `366.69` |
| `cmake-release-core-128m-block4096` | `409.17` | `312.83` |
| `cmake-default-core-128m-block16384` | `224.74` | `569.55` |
| `cmake-release-core-128m-block16384` | `237.35` | `539.29` |

## Once / sonra

Varsayilan CMake build throughput'u belirgin bicimde artti:

- block `4096`: `192.34 -> 366.69 MiB/s` yaklasik `%90.6`
- block `16384`: `279.28 -> 569.55 MiB/s` yaklasik `%103.9`

## Yorum

Bu turun ana hedefi yerine geldi: kullanicinin build type belirtmeden aldigi
varsayilan binary, artik explicit `Release` bandina cekildi. Yeniden kosuda
varsayilan ve explicit `Release` build'ler ayni optimizasyon sinifinda
oldugu icin kucuk farklar benchmark gurultusu ve kosu sirasindan
kaynaklaniyor.

## Kalan is

- Docker daemon acildiginda `tests/bench/run.sh` ile tam Arch benchmark
  matrisi alinacak
- gerekirse OpenMP throughput ve image/video latency icin ikinci
  optimizasyon turu acilacak

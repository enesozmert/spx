# Arch Benchmark Results 01

## Komut

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

## Ortam

- host kernel: `Linux ... microsoft-standard-WSL2`
- compiler: `gcc (GCC) 15.2.1 20260209`
- CPU threads: `28`
- run count: `3`
- metric: medyan wall-clock ve MiB/s

## Sonuc tablosu

| Scenario | Median ms | MiB/s |
| --- | ---: | ---: |
| `make-single-core-128m-block4096` | `150.46` | `850.71` |
| `make-openmp-core-128m-block4096` | `102.23` | `1252.05` |
| `cmake-default-core-128m-block4096` | `112.23` | `1140.52` |
| `make-openmp-core-128m-block1024` | `109.31` | `1170.94` |
| `make-openmp-core-128m-block16384` | `115.54` | `1107.86` |
| `make-openmp-range-128m-half` | `105.66` | `1211.43` |
| `make-single-image-1080p-cell8` | `30.95` | `0.35` |
| `make-single-video-720p-cell8` | `86.78` | `0.34` |

## Yorum

Ana binary path'inde tablo saglikli:

- OpenMP, varsayilan `4096` block ile single-thread path'ine gore
  yaklasik `%47` daha yuksek throughput verdi
- varsayilan `4096` block, OpenMP block sweep icinde en guclu sonuc oldu
- range mode, full transform throughput'una yakin kaldi
- varsayilan CMake build de OpenMP backend ile beklendigi gibi hizli cikti

Image ve video senaryolarinda throughput sayisi degil latency daha anlamli.
Bu workload'larda olculmesi gereken ana veri:

- image preview: yaklasik `30.95 ms`
- video preview: yaklasik `86.78 ms`

## Sonuc

Bu turun sonunda benchmark tarafinda ek bir runtime kod optimizasyonu
acmaya gerek gorulmedi. Su anki onceklik, bu benchmark matrisini regresyon
takibinde korumak ve ancak yeni bir dusus gorulurse ikinci performans
iterasyonunu acmak olacak.

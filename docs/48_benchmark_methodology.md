# Benchmark Methodology

## Ortam

Benchmark'lar mevcut Arch Linux Docker imaji uzerinden alinacak. Boylece:

- toolchain sabit kalir
- Windows host farklari benchmark senaryosunu bozmaz
- Makefile ve CMake ayni container icinde olculur

Docker Desktop altinda bind-mounted host path uzerine buyuk benchmark
dosyalari yazmak end-to-end throughput'u bozar. Bu nedenle benchmark
runner'in gecici workload alani container-ici `/tmp/spx-bench` olarak
tanimlandi; sadece sonuc ozetleri repo altindaki `tests/.bench/results`
konumuna geri kopyalanir.

## Runner karari

Benchmark suite normal integration test runner'dan ayrildi:

- `tests/arch/run.sh`: dogruluk ve regresyon
- `tests/bench/run.sh`: performans ve throughput

Bu ayrim benchmark kodunun test suite'ini yavaslatmasini engeller.

## Olcum teknigi

- her scenario 3 kez kosulur
- wall-clock sure `date +%s%N` ile olculur
- medyan sure kullanilir
- throughput `MiB/s` olarak raporlanir

## Ilk workload matrisi

1. `make` single-thread, `enc`, 128 MiB, block `4096`
2. `make USE_OPENMP=1`, `enc`, 128 MiB, block `4096`
3. varsayilan `cmake`, `enc`, 128 MiB, block `4096`
4. OpenMP, 128 MiB, block `1024`
5. OpenMP, 128 MiB, block `16384`
6. OpenMP range mode, 128 MiB input, orta 64 MiB transform
7. image mode, 1080p PNG input, cell `8`
8. video mode, 720p MP4 input, cell `8`

## Yorumlama kurallari

- OpenMP single-thread'den daha yavas kalirsa once build/optimizasyon
  ayarlari kontrol edilir.
- CMake default build anlamli bicimde geri kalirsa build-type politikasi
  tekrar ele alinir.
- image/video sonucunda ana belirleyici codec ve I/O olacagi icin bunlar
  cekirdek binary throughput ile dogrudan karsilastirilmaz.

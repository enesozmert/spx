# Benchmark Scope

## Amac

Bu fazin amaci SPX'in mevcut performansini olcmek, yavas kalan alanlari
tespit etmek ve gerekiyorsa kucuk ama savunulabilir duzeltmeler uygulayip
yeniden benchmark almaktir.

## Odak alanlari

- cekirdek binary `enc` throughput'u
- Makefile single-thread build davranisi
- Makefile OpenMP build davranisi
- varsayilan CMake build davranisi
- block size degisiminin throughput etkisi
- range mode'un end-to-end maliyeti
- `--image` ve `--video` modlarinin latency profili

## Bu fazda ne yok

- stealth veya evasion odakli herhangi bir optimizasyon
- algoritma semantigini degistiren riskli yeniden tasarim
- format-aware pipeline'i codec seviyesinde yeniden yazma
- platforma ozgu assembly / SIMD calismasi

## Basari olcutleri

- tekrar uretilebilir benchmark komutlari
- medyan sure ve MiB/s tablosu
- performans sorunu gorulurse once nedenin yazili analizi
- duzeltme sonrasi ayni workload ile yeniden olcum

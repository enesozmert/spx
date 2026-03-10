# Benchmark Optimization Iteration 01

## Problem

Baseline benchmark, varsayilan build yolunun explicit `Release` profile
gore gereksiz yere yavas oldugunu gosterdi. Sorun runtime algoritmadan once
build konfigrasyonundaydi.

## Secilen duzeltme

Dusuk riskli iki degisiklik secildi:

1. `Makefile` varsayilan `CFLAGS` degerine `-O3 -DNDEBUG` eklemek
2. `CMakeLists.txt` icinde build type verilmemisse varsayilan olarak
   `Release` secmek

## Neden bu yol

- Kod semantigini degistirmez
- Tasinabilirligi bozmaz
- Kullanicinin explicit `Debug` secmesini engellemez
- Benchmark farkini dogrudan hedefler
- OpenMP ve single-thread path'leri ayni sekilde fayda gorur

## Kapsam disi birakilanlar

- rotation algoritmasini yeniden yazmak
- SIMD veya assembly seviyesi optimizasyon
- I/O katmanini `read` / `write` sistem cagrisina tasimak
- image/video path'lerini codec seviyesinde optimize etmek

Bu turda once build-default sorunu kapatildi; daha derin runtime
optimizasyonlari, ancak bu duzeltmeden sonra halen belirgin darbo gaz
kalirsa ele alinacak.

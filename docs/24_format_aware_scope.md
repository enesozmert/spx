# Format-Aware Scope

## Tarih

- 2026-03-09

## Problem Tanimi

Kullanici beklentisi su yonde:

- dosya acilmaya devam etsin
- ama orijinali gibi gorunmesin veya duyulmasin
- bunun daha genel bir mimariye tasinmasi mumkun olsun

Ham byte kaydirma ile bunu "her uzanti" icin guvenilir sekilde yapmak
mumkun degildir. Cunku pek cok format:

- yapisal header alanlari
- uzunluk tablolari
- checksum veya CRC alanlari
- index tablolari
- codec veya compression katmanlari

icerir.

## Guvenli Teknik Yorum

Bu ihtiyac yalnizca format-aware bir pipeline ile saglikli ele alinabilir:

1. dosyayi ilgili parser/decoder ile ac
2. icerigi semantic seviyede donustur
3. gecerli format olarak yeniden encode et

## Kapsama Dahil Olanlar

- image preview bozulmalari
- audio degradation efektleri
- video preview bozulmalari
- text/document preview donusumleri

## Kapsama Dahil Olmayanlar

- executable veya script dosyalari
- installer formatlari
- header-preserving stealth akislar
- imza atlatma, YARA/AV kacirma veya DPI saklama
- "masum dosya gibi gorunmeye devam etsin" amacli generic binary mutasyon

## Mimari Karar

Ana `spx` cekirdegi ham binary transform araci olarak kalir. Format-aware
preview ihtiyaci ayrik adapter katmani veya ayri target'lar ile cozulur.

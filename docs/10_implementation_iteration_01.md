# Implementation Iteration 01

## Hedef

Test-first asamadan sonra ana kodu daha guvenli ve daha moduler hale
getirmek.

## Bu turdaki teknik is

1. Chunk donusum mantigini stream loop'tan ayirmak
2. Ayni dosyanin hem input hem output olarak verilmesini reddetmek

## Neden gerekli

- Algorithm ve file I/O ayrimi test edilebilirligi artirir.
- Ayni path ile calisma mevcut haliyle kaynak dosyayi truncate ederek veri
  kaybina yol acabilir.
- Bu guard, CLI seviyesinde beklenen davranisi netlestirir.

## Beklenen sonuc

- Stream loop daha sade olacak.
- Byte donusum mantigi ayri bir modulde kalacak.
- Kullanici ayni dosyayi iki kez verirse islem erken fail edecek.

# README Realignment

## Tarih

- 2026-03-09

## Neden Guncellendi

Eski `docs/README.md` iki temel sorun tasiyordu:

- desteklenmeyen ozellikleri sanki mevcutmus gibi anlatiyordu
- encoding bozulmasi yuzunden okunurlugu zayiflatiyordu

## Kaldirilan veya Duzeltilen Iddialar

- `stdin` / `stdout` pipe tabanli kullanim
- `_O_BINARY` zorlamasi
- `getopt` tabanli `-e/-d/-l/-s` arayuzu
- malware, YARA, DPI ve executable bozma senaryolari
- stealth "header-preserving" anlatimi
- evrensel matematiksel derangement iddiasi

## Yeni README'de Eklenenler

- gercek CLI sozlesmesi
- gercek build komutlari
- gercek test komutlari
- guvenli kapsam ve non-goal bolumu
- mevcut limitler bolumu
- guncel test sonucu ozeti

## Sonuc

`docs/README.md` artik repo'nun bugunku uygulama durumunu acik sekilde
temsil ediyor. Belge ile kod tabani arasindaki fark azaltildi.

## Not

Bu tur docs-only bir duzeltmedir; kaynak kod veya test davranisi
degistirilmedi.

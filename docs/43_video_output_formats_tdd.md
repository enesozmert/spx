# Video Output Formats TDD

## Tarih

- 2026-03-09

## Tetikleyici

Kullanici, image tarafinda yapilan output extension genisletmesinin benzerini
video mode icin de talep etti.

Mevcut durum, `--video` komutunu `.mp4` output ile sinirliyordu.

## Hedef

`--video` komutunun output tarafinda common container extension'larini kabul
edebilmesi.

Bu turun pratik hedefi:

- `.mp4` destegini korumak
- `.mkv` output eklemek
- `.mov` output eklemek
- unsupported extension icin temiz hata vermek

## Test-First basliklar

### 1. Hata akisleri

- unsupported video output extension red

### 2. Output formatlari

- MP4 input -> MP4 output
- MKV input -> MKV output
- MP4 input -> MOV output

### 3. Regresyon kontrolu

- build equivalence yeni output profili uzerinde de yesil kalmali
- mevcut binary, image ve parser suite bozulmamali

## Sinir

Bu tur "tum video formatlari" gibi sinirsiz bir iddia kurmaz. Hedef,
guvenilir ffmpeg container profilleri ile output tarafini pragmatik olarak
genisletmektir.

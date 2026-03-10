# Video Mode TDD

## Tarih

- 2026-03-09

## Hedef

`spx.exe --video` altinda format-aware bir video preview pipeline acmak.

Bu turun pragmatic hedefi:

- common video input'larini kabul etmek
- output'u MP4 olarak uretmek
- `cell` benzeri bir parametre ile gorunur preview farki olusturmak
- ffmpeg tabanli decoder/encoder akisiyla calismak

## Test-First Basliklar

### 1. CLI ve hata akisleri

- `spx --video --help`
- invalid cell size hata yolu
- non-video input hata yolu

### 2. Coklu input formatlari

- MP4 input -> MP4 output
- MKV input -> MP4 output

### 3. Build equivalence

- Make single-thread
- Make OpenMP
- CMake single-thread

## Teknik Not

Bu turda "her video formati" ifadesi, ffmpeg'in decode edebildigi yaygin
video input formatlari olarak yorumlanacak. Evrensel codec/container kapsami
iddia edilmeyecek.

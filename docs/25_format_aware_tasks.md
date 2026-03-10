# Format-Aware Tasks

## Tarih

- 2026-03-09

## Hedef

Ham `spx` cekirdegi bozulmadan, acilabilir preview cikisi uretebilen
format-aware adapter katmanlari icin backlog tanimlamak.

## Faz 1. Scope ve API

- hangi format ailelerinin desteklenecegini netlestir
- `spx` cekirdegi ile adapter katmani arasindaki siniri ciz
- CMake tarafinda opsiyonel target stratejisini belirle
- external dependency politikasini yaz

## Faz 2. Image Adapter

- PNG/JPEG/BMP icin decode/encode kutuphanesi sec
- image preview CLI sozlesmesini belirle
- pixelate, blur, noise ve degrade modlarini ayir
- gecerli output garantisini test-first dogrula

## Faz 3. Audio Adapter

- WAV gibi kolay formatlarla basla
- sample-rate, noise, clipping ve low-pass benzeri benign modlari tanimla
- decode/encode akisini test-first dogrula

## Faz 4. Video Adapter

- container ve codec karmasikligini ayri ele al
- ilk asamada frame bazli basit pipeline sec
- valid output ve seek davranisini test et

## Faz 5. Text / Document Preview

- plain text ve markdown ile basla
- encoding bozmadan gorunur preview donusumu uygula
- office/pdf benzeri formatlari ancak parser netlesirse dahil et

## Faz 6. Packaging

- CMake opsiyonlarini ayir
- dependency yoksa core `spx` build'in bozulmamasini sagla
- test fixture klasorlerini duzenle

## Faz 7. Docs ve Ornekler

- README genisleme notlarini guncelle
- kullanim ornekleri ekle
- platform sinirlarini ve non-goal bolumunu koru

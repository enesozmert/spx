# Benchmark Tasks

## Faz 1. Olcum altyapisini kur

- `tests/bench` klasorunu ac
- benchmark runner script'ini yaz
- Docker uzerinden Windows'tan calisacak wrapper ekle
- ham sonuc ve ozet tablo ureten cikti formatini belirle

## Faz 2. Baseline benchmark al

- single-thread `make` build'i benchmark et
- OpenMP `make` build'i benchmark et
- varsayilan `cmake` build'i benchmark et
- block-size sweep sonuclarini topla
- range/image/video workload'larini olc

## Faz 3. Sonucu analiz et

- bariz darbo gazlari belirle
- yavasligin build konfigrasyonu mu yoksa runtime mi oldugunu ayir
- degisiklik oncesi tabloyu belgeye yaz

## Faz 4. Duzeltme uygula

- en dusuk riskli ve en yuksek etkili degisikligi sec
- kod veya build sistemi iyilestirmesini yap
- mevcut test suiti ile davranis korunumu kontrol et

## Faz 5. Yeniden benchmark al

- ayni runner ve ayni workload seti ile tekrar olc
- once/sonra farkini tablo halinde yaz
- dokumantasyonu ve worklog'u guncelle

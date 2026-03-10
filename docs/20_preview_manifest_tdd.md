# Preview And Manifest TDD

## Tarih

- 2026-03-09

## Amac

Guvenli `range transform` modunu iki yeni davranisla genisletmek:

- `--dry-run`: islenecek plani gostersin, dosya uretmesin
- `--manifest <path>`: acik ve izlenebilir bir metadata raporu yazsin

Bu faz, README'deki stealth "Kismi Karartma" hattina girmeden,
tamamen acik ve denetlenebilir bir CLI davranisi hedefler.

## Test-First Kapsam

### 1. Invalid preview option

- Komut: `spx enc input output 7 --manifest`
- Beklenti:
  - exit code non-zero
  - stderr icinde `Error: --manifest requires a path.`

### 2. Dry-run mode

- Komut:
  - `spx enc input output 77 8 --offset 12 --length 20 --dry-run`
- Beklenti:
  - exit code `0`
  - stdout icinde `dry_run: yes`
  - stdout icinde `range_offset: 12`
  - stdout icinde `range_length: 20`
  - output dosyasi olusmamali

### 3. Manifest output

- Komut:
  - `spx enc input output 501 16 --offset 10 --length 30 --manifest manifest.txt`
- Beklenti:
  - exit code `0`
  - output dosyasi olusmali
  - manifest dosyasi olusmali
  - manifest icinde:
    - `command=enc`
    - `range_enabled=yes`
    - `range_offset=10`
    - `range_length=30`

## Sonraki Adim

Bu testler kirmizi durumda eklenecek, sonra parser ve execute akisina
preview/manifest destegi uygulanacak.

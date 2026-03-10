# Image Output Formats TDD

## Tarih

- 2026-03-09

## Tetikleyici

Kullanici, `spx.exe --image deneme.bmp deneme_out.bmp 333` komutunda
`Error: image output must use a .png path.` hatasini aldi.

Bu geri bildirim, image mode'un output tarafinda gereksiz derecede dar
kaldigini gosterdi.

## Hedef

`--image` komutunun input formatindan bagimsiz olarak common raster output
extension'larini yazabilmesi.

Bu turdaki pratik hedef:

- PNG output destegini korumak
- BMP output eklemek
- JPG/JPEG output eklemek
- unsupported extension icin temiz hata vermek

## Test-First basliklar

### 1. Hata akisleri

- unsupported image output extension red

### 2. Output formatlari

- PNG input -> PNG output
- JPEG input -> JPEG output
- BMP input -> BMP output

### 3. Regresyon kontrolu

- mevcut image build equivalence testi yesil kalmali
- mevcut video ve binary suite bozulmamali

## Sinir

Bu turda "tum image formatlari" iddiasi kurulmayacak. Hedef, mevcut
encoder backend'in guvenle yazabildigi common output formatlariyla
genislemektir.

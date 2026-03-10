# SPX Teknik Tanimi

## Kisa tanim

SPX, C11 ile yazilmis, deterministik, geri cozulur ve boyut koruyan bir
binary transform aracidir. Cekirdek akis, dosya-tabanli `enc` / `dec`
islemleri uzerinden calisir; ek olarak format-aware `image` ve `video`
preview modlari sunar.

## Teknik olarak ne yapar

SPX cekirdegi, girdiyi belirli bir `block size` degerine gore bloklara
boler. Her blok icin:

- `seed`
- global block index
- blok uzunlugu

kullanilarak deterministik bir shift uretilir ve bu shift, blok icinde
rotation mantigi ile uygulanir.

Bu modelin temel ozellikleri sunlardir:

- ayni girdi + ayni parametreler = ayni cikti
- `enc` ve `dec` ayni parametrelerle ters islemdir
- dosya boyutu korunur
- binary veri metin gibi ele alinmaz

## Mimari tanim

Proje teknik olarak dort ana katmandan olusur:

- CLI ve arguman parse katmani
- runtime / stream processing katmani
- block rotation ve backend katmani
- format-aware preview katmani

Bu ayrim sayesinde parser, I/O, cekirdek transform ve medya preview
akislari birbirinden bagimsiz gelistirilebilir.

## Cekirdek is modeli

SPX'in ana is modeli su sekildedir:

1. girdi dosyasi binary modda acilir
2. veri, hedef buffer boyutuna uygun chunk'lar halinde okunur
3. her chunk icinde tam bloklar ve tail ayristirilir
4. her blok icin deterministik shift hesaplanir
5. rotation islemi in-place uygulanir
6. sonuc cikti dosyasina binary olarak yazilir

Range mode aktifse bu donusum yalnizca belirtilen byte araligina uygulanir;
range disindaki prefix ve suffix veri oldugu gibi korunur.

## Backend tanimi

SPX iki backend davranisina sahiptir:

- single-thread
- OpenMP destekliyse parallel backend

OpenMP mevcut oldugunda bloklar thread'ler arasinda paylastirilir. OpenMP
yoksa ayni algoritma tek thread fallback ile calisir. Hedef, davranis
esitligini korurken performansi artirmaktir.

## Preview modlari

SPX cekirdek binary transform'a ek olarak iki format-aware preview yolu
sunar:

- `spx --image`
- `spx --video`

`--image` modu, desteklenen raster image girdilerini okuyup piksel verisi
uzerinde preview etkisi uygular ve desteklenen output formatlarina yazar.

`--video` modu, `ffmpeg` araciligiyla video girdisini decode eder, ilk video
stream uzerinde preview etkisi uygular ve desteklenen container formatlarina
yazar.

Bu modlar, cekirdek byte transform modelinden farkli olarak format-aware
akislardir; yani ham binary mutation yerine decode -> transform -> re-encode
yolunu izlerler.

## Build ve calisma modeli

Proje su teknik yollari destekler:

- GNU Make
- CMake
- Windows + MinGW
- Arch Linux / genel Unix

Kod tabani C11 hedefler. OpenMP opsiyoneldir. Binary I/O davranisi dosya
modlarinda `rb` / `wb` secilerek korunur.

## Test ve dogrulama modeli

SPX teknik olarak test-first kulturle buyutulmustur. Dogrulama katmani:

- Arch integration test suite
- Windows lokal smoke testleri
- benchmark runner

uzerinden calisir. Bu sayede yalnizca fonksiyonel dogruluk degil,
build-esitligi, backend-esitligi ve performans profili de olculur.

## Ne degildir

SPX'in teknik tanimini dogru kurmak icin ne olmadigini da acik belirtmek
gerekir:

- kriptografik guvenlik saglayan bir sifreleme kutuphanesi degildir
- genel stealth / evasion araci degildir
- stdin/stdout pipe merkezli bir stream obfuscator degildir
- her dosya turu icin "acilsin ama farkli gorunsun" garantisi veren genel bir
  mutasyon motoru degildir

## Sonuc

Teknik olarak SPX su sekilde tanimlanabilir:

"SPX, C ile yazilmis, dosya-tabanli, deterministik ve geri cozulur bir block
rotation transform motoru; buna ek olarak format-aware image/video preview
yollari ve benchmark ile dogrulanmis build/runtime altyapisi sunan moduler
bir sistem aracidir."

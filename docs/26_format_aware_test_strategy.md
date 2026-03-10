# Format-Aware Test Strategy

## Tarih

- 2026-03-09

## Test-First Ilke

Format-aware preview katmani, ham binary transform'tan daha kirilgan
olacagi icin once test yazilacak, sonra implementasyon gelecek.

## Genel Kabul Kriterleri

Bir adapter testi en az su sorulari cevaplamali:

- output dosyasi ilgili format parser'i tarafindan aciliyor mu
- output metadata yapisi halen gecerli mi
- output icerigi giristen olceklenebilir bicimde farkli mi
- ayni parametrelerle deterministik mi
- invalid girdi veya eksik dependency durumunda temiz hata veriyor mu

## Image Adapter Testleri

1. valid PNG input -> valid PNG output
2. valid JPEG input -> valid JPEG output
3. output dimension korunumu
4. output pixel hash'inin input'tan farkli olmasi
5. `pixelate` modunun gorunur fark uretmesi
6. `blur` modunun gorunur fark uretmesi
7. `noise` modunun gorunur fark uretmesi
8. bozuk image input icin temiz hata
9. unsupported format icin temiz hata
10. dependency devre disiyken target'in atlanmasi veya disable edilmesi

## Audio Adapter Testleri

1. valid WAV input -> valid WAV output
2. sample count korunumu
3. waveform fark dogrulamasi
4. clipping/noise modlarinin valid kalmasi
5. invalid header hata yolu

## Video Adapter Testleri

1. valid input -> playable output
2. frame count veya temel metadata kontrolu
3. gorunur frame farki
4. invalid container hata yolu

## Test Ortami

- core `tests/arch/run.sh` suiti bozulmadan kalmali
- format-aware adapter testleri ayrik runner olarak eklenmeli
- fixture dosyalari kucuk ve lisans problemi olmayan sample'lar olmali

## Ilk Uygulama Onceligi

Ilk gercek kod hedefi image adapter olmalidir. Cunku:

- parser/encoder ekosistemi daha basit
- gecerli output kontrolu daha kolay
- "acilsin ama farkli gorunsun" beklentisine en temiz cevap orada verilir

# README Alignment

## Okunan hedef

`docs/README.md` teknik olarak boyut koruyan, hizli ve geri donusturulebilir
bir binary donusum motoru hedefliyor.

## Bu projede kabul edilen kapsam

Bu repo icinde hedef su sekilde yorumlanacak:

- key/seed tabanli deterministik byte donusumu
- dosya boyutunu birebir koruyan cikti
- binary-safe encode / decode akisleri
- buyuk dosyalarda tasinabilir ve test edilebilir implementasyon
- 42 norm'a yakin, moduler ve belgeli C kodu

## Bu repo icinde dislanan kullanimlar

Asagidaki alanlara yardim edilmeyecek ve test yazilmayacak:

- malware gizleme
- antivirus veya YARA imzasi atlatma
- DPI kacirma veya veri sizdirma senaryolari
- gercek sistem executable'larini bozup tekrar calistirma denemeleri

## TDD karari

Bu README baglaminda ilk asama test-first ilerleyecek:

1. reversibility
2. size preservation
3. determinism
4. seed sensitivity
5. build equivalence
6. path and parser edge-case'leri

Kod degisikligi ancak bu guvenli teknik hedefleri testlerle caktiktan
sonra yapilacak.

# LinkedIn Post Taslagi - SPX Ne Is Yapar, Neden Yapildi?

Son donemde uzerinde calistigim projelerden biri SPX oldu.

Kisa teknik tanim su:

SPX, binary dosyalar uzerinde deterministik, geri cozulur ve boyut koruyan
bir transform uygulayan; buna ek olarak image ve video preview ureten
moduler bir C araci.

Ama asil soru teknik tanim degil:

"Boyle bir projeyi neden yaparsin?"

Cunku gercek hayatta bir seyin sadece "calismasi" yetmiyor.
Ozellikle bugunun dunyasinda:

- buyuk medya dosyalariyla calisiyoruz
- Linux ve Windows arasinda ayni projeyi derlemek istiyoruz
- bir islemin tekrar uretilebilir olmasini bekliyoruz
- performansi hisle degil olcumle yonetmek istiyoruz

SPX'i yapma nedenim tam olarak buydu:

tek dosyali, kirilgan, prototip seviyesinde bir C kodunu alip;

- moduler
- test edilen
- benchmark edilen
- build sistemi duzgun
- davranisi tanimli

bir araca donusturmek.

SPX ne is yapiyor?

- binary dosyalarda block rotation tabanli deterministik transform uyguluyor
- ayni parametrelerle islemi geri alabiliyor
- dosya boyutunu koruyor
- image ve video tarafinda format-aware preview uretiyor

Yani mesele sadece "bir dosyayi degistirmek" degil.
Mesele, bunu kontrollu, olculebilir ve tasinabilir sekilde yapmak.

Bu bence bugunun yazilim dunyasinda cok tanidik bir ihtiyac.

Mesela bir urun ekibinde:

- asset pipeline kuruyorsun
- preview uretiyorsun
- medya dosyalarini farkli ortamlarda isliyorsun
- ayni davranisin CI'da, lokal makinede ve farkli toolchain'lerde bozulmamasini istiyorsun

Iste SPX'i bu yuzden onemli buluyorum.
Bu proje bana sunu tekrar gosterdi:

Iyi muhendislik, sadece bir algoritma yazmak degil.
Iyi muhendislik:

- davranisi tanimlamak
- kapsami cizmek
- testi once dusunmek
- build zincirini ciddiye almak
- performansi olcmek

SPX'in benim icin degeri tam burada.

Bu proje, "tek dosyali bir deneme" ile "savunulabilir bir sistem" arasindaki
farki cok net gosterdi.

Bugun bir projeye bakarken en cok su soruyu onemsiyorum:

"Bu sistem yalnizca calisiyor mu, yoksa gercekten guvenilir mi?"

SPX'i yapma nedenim tam olarak buydu.

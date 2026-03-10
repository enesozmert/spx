# SPX Nedir, Neden Yapildi? Bir C Projesini Gercek Ihtiyac Uzerinden Kurmak

## Ozet

Bazi projeler bir ozellik listesinden degil, gercek bir ihtiyactan dogar.
SPX benim icin tam boyle bir proje oldu.

Kagit uzerinde teknik tanim basit:

SPX, binary dosyalar uzerinde deterministik, geri cozulur ve boyut koruyan
bir transform uygulayan; buna ek olarak image ve video preview ureten
moduler bir C aracidir.

Ama asil mesele bu teknik cumle degil.
Asil mesele su:

Boyle bir projeyi neden yaparsin?

Bu yazida SPX'in ne yaptigini, neden gelistirildigini ve bugunun yazilim
dunyasiyla nasil baglandigini anlatiyorum.

## Baslangic noktasi: tek dosyali prototipten fazlasi lazimdi

SPX'in ilk hali tanidikti:

- tek dosyali bir `main.c`
- hard-coded parametreler
- modulsuz akis
- test yok
- build zinciri disiplinli degil

Bu tip kodlar ilk demoda ise yarar. Ama gercek hayata cikinca zorluk hemen
baslar.

Cunku bugunun dunyasinda bir proje icin sadece "calisiyor" demek yetmiyor.
Sunlari da istiyoruz:

- tekrar uretilebilir davranis
- farkli platformlarda ayni sonuc
- olculebilir performans
- testle korunmus degisiklikler
- acik kapsam ve savunulabilir mimari

SPX'i yapma nedeni tam olarak buydu:
tek dosyali, kirilgan bir denemeyi alip gercek dunyada tasinabilir ve
guvenilir bir araca donusturmek.

## SPX tam olarak ne is yapiyor?

SPX'in cekirdek modeli block rotation mantigina dayaniyor.

Bir dosya aliyor.
Veriyi belirli bloklara ayiriyor.
Her blok icin `seed` ve block index uzerinden deterministik bir shift
hesapliyor.
Sonra bu veriyi kontrolu kaybetmeden donusturuyor.

Bunun pratik anlami su:

- ayni girdi + ayni parametreler = ayni cikti
- ayni parametrelerle islem geri alinabiliyor
- dosya boyutu korunuyor
- binary veri oldugu gibi ele aliniyor

Ama proje yalnizca binary cekirdekle sinirli degil.
SPX ayni zamanda:

- `--image` ile format-aware image preview
- `--video` ile format-aware video preview

uretiyor.

Yani proje sadece "dosya uzerinde bir sey yapan" bir arac degil.
Kontrollu transform, preview, portability ve performans gibi ihtiyaclari bir
arada ele alan bir sistem.

## Neden boyle bir projeye ihtiyac duydum?

Cunku gercek hayatta su tip problemlerle cok sik karsilasiyoruz:

- buyuk medya dosyalariyla calismak
- Linux ve Windows arasinda ayni araci derlemek
- lokal makine ile CI ortaminda ayni davranisi korumak
- bir dosya isleme pipeline'inin sonucunu tekrar uretebilmek
- performans hakkinda tahmin degil veriyle konusmak

Aslinda bu problem yalnizca C projelerine ait degil.
Bugun bir urun ekibinde ya da altyapi tarafinda da benzer seyleri
yasiyoruz.

Ornegin bir ekipte:

- media asset pipeline kurarsin
- preview veya thumbnail uretirsin
- ayni girdinin farkli ortamlarda ayni sonucu vermesini beklersin
- build zincirinin rastgele degil tanimli olmasini istersin
- performans dusunce "hissediyorum" degil "olctum" demen gerekir

SPX'i benim icin degerli yapan sey tam burada.
Bu proje, bugunun yazilim ihtiyaclarina cok tanidik bir cevap veriyor:

kontrolsuz prototip yerine, davranisi tanimli bir sistem.

## Ilk buyuk karar: ozellik eklemeden once yapinin kurulmasi

Projeyi buyuturken ilk hedef yeni komutlar eklemek olmadi.
Ilk hedef, zemini kurmak oldu.

Bu yuzden proje su katmanlara ayrildi:

- `include/`: public API
- `src/`: parse, runtime, process, backend ve preview modulleri
- `tests/`: integration ve benchmark runner'lari
- `docs/`: kararlar, sonuc raporlari ve teknik hafiza

Bu ayrim cok kritik bir sey sagladi:

SPX artik yalnizca calisan bir kod parcasi degil, uzerinde dusunulebilen bir
sistem haline geldi.

Bir sorun ciktiginda artik soru su olmadi:

"Bu dev dosyanin neresine bakacagim?"

Soru sunu oldu:

"Sorun parser'da mi, runtime'da mi, backend'de mi, yoksa preview hattinda mi?"

Iyi mimari bazen yeni ozellikten daha degerlidir.
Cunku sonraki on ozelligin maliyetini o belirler.

## 42 disiplini neden burada onemliydi?

SPX'i yazarken 42 disiplini sadece stil meselesi olarak ele almadim.
Kucuk fonksiyonlar, sade akis ve sinirli sorumluluk anlayisi burada teknik
bir avantaj urettti.

Bu disiplin sayesinde:

- uzun ve kirilgan akislar kuculdu
- isleme adimlari birbirinden ayrildi
- fonksiyonel hata takibi kolaylasti
- tasarim daha savunulabilir hale geldi

Bu bence kritik bir nokta.
Bazen insanlar temiz kodu "estetik tercih" gibi goruyor.
Ama belirli bir olcegin ustunde temiz kod, dogrudan operasyonel avantajdir.

## Test-first yaklasim projeyi nasil degistirdi?

SPX'in gercek kirilimi test-first kulturle geldi.

Her anlamli genisleme su sirayla ilerledi:

1. once test
2. sonra implementasyon
3. sonra gercek kosu
4. sonra dokumantasyon

Bu yaklasim sayesinde proje su ozellikleri rastgele degil, tanimli sekilde
buyuttu:

- help / version / info
- range mode
- dry-run
- manifest
- image mode
- video mode
- output format genislemeleri
- benchmark runner

Bir noktadan sonra testler yalnizca "bug yakalama" katmani olmadi.
Projenin teknik sozlesmesi haline geldi.

Bu bugunun yazilim dunyasinda cok onemli.
Cunku buyuyen bir sistemde asil soru yeni kod yazmak degil,
eski davranisi bozmadan yeni kod yazabilmektir.

## Kapsam secimi: neyi yapmayacagina karar vermek

SPX'in gelisimi sirasinda belki de en onemli kararlardan biri, projeyi
neye donusturmeyecegime karar vermekti.

Ham binary mutation ile her dosya turu icin "acilsin ama farkli gorunsun"
gibi bir vaadi guvenilir sekilde vermek teknik olarak dogru degil.
Bu nedenle proje, format-aware hatta kaydirildi:

- image preview
- video preview
- decode -> transform -> re-encode akisi

Bu tercih iki avantaj sagladi:

- teknik olarak daha savunulabilir bir model kuruldu
- proje genel ve belirsiz bir iddia yerine acik kapsamli bir sisteme donustu

Bugun iyi muhendislikte kapsam secimi en az implementasyon kadar onemli.
"Her seyi yapsin" diyen sistemler genelde ya kirilir ya da ne yaptigi
belirsiz hale gelir.

## Build sistemi neden projenin bir parcasi?

SPX bana bir seyi tekrar gosterdi:
Build sistemi, uygulamanin disindaki bir ayrinti degildir.
Projenin bizzat kendisidir.

Bu nedenle proje iki yoldan derlenebilir hale getirildi:

- `Makefile`
- `CMakeLists.txt`

Bu ikili sayesinde:

- Unix ve Arch ortaminda hizli derleme
- Windows + MinGW tarafinda tasinabilir derleme
- tek backend ve OpenMP backend arasinda kontrollu gecis

mumkun oldu.

Daha da onemlisi, benchmark fazinda build politikasinin performansi nasil
dogrudan etkiledigi goruldu.
Varsayilan build ayarlarini duzeltmek, algoritmaya dokunmadan ciddi kazanc
getirdi.

Bu da gercek hayattaki cok tanidik bir dersi tekrar verdi:

Bazen sorun kodun icinde degil, onu nasil derledigindedir.

## Benchmark neden bu projenin merkezine girdi?

Cunku performans hakkinda dusunceler genelde guvenilmezdir.
Olcum daha guvenlidir.

SPX'te benchmark fazi yalnizca "hizli mi?" sorusunu cevaplamak icin
yapilmadi.
Su sorulari da cevaplamak icin yapildi:

- varsayilan build politikasi dogru mu?
- OpenMP gercekten fark yaratiyor mu?
- block size secimi throughput'u nasil etkiliyor?
- range mode ek maliyet getiriyor mu?
- image/video tarafinda throughput mu yoksa latency mi onemli?

Sonucta tablo netlesti:

- single-thread core path saglam
- OpenMP belirgin kazanc sagliyor
- varsayilan `4096` block en guclu bantta
- image/video tarafinda latency daha anlamli metrik

Ama benchmark fazinin en ogretici tarafi sayilar degildi.
Asil ders, metodolojiden geldi.

Ilk Arch kosusunda sayilar beklenenden dusuktu.
Sorun algoritma sanilabilirdi.
Ama sorun, benchmark dosyalarinin Docker bind mount uzerinden yaziliyor
olmasiydi.

Runner duzeltilince gercek tablo ortaya cikti.

Bu bence bugunun butun sistem tasarimlari icin de gecerli:

Bazen sorun urunun kendisi degil, onu nasil olctugundur.

## Dokumantasyon neden bu kadar onemliydi?

SPX'te her anlamli adim `docs/` altina yazildi.
Bu, disaridan bakinca "fazla disiplinli" gorunebilir.
Ama uzun sureli bir projede bunun degeri cok buyuktu.

Yazili teknik hafiza sayesinde:

- neden belirli bir karar verildigi kaybolmadi
- once/sonra farki gorunur oldu
- yeni bir iterasyonda baglam toplama maliyeti dustu
- proje yalnizca calisan degil, anlatilabilir hale geldi

Ozellikle benchmark, portability ve kapsam kararlarinda bu belgeler olmasa
proje hafizasi eksik kalirdi.

## SPX bana ne ogretti?

Bu proje sonunda aklimda kalan temel fikir su:

Iyi bir sistem, sadece algoritmadan ibaret degildir.

Gercek bir sistemi iyi yapan seyler birlikte calisir:

- acik kapsam
- moduler mimari
- test-first yaklasim
- dogru build stratejisi
- olculen performans
- yazili teknik hafiza

SPX'i yapma nedenim de tam buydu.
Bir dosya uzerinde donusum uygulayan arac yazmak degil;
gercek hayatta savunulabilir bir sistem kurmak.

## Kapanis

Bugun SPX benim icin su anlama geliyor:

tek dosyali bir prototipten,

- ne yaptigi belli
- neden var oldugu belli
- nasil derlenecegi belli
- nasil test edilecegi belli
- nasil olculecegi belli

bir sisteme gecis.

Ve bence iyi muhendisligin ozeti tam olarak bu:

Bir seyin yalnizca calismasi degil,
guvenilir, tekrar uretilebilir ve acikca tanimli olmasi.

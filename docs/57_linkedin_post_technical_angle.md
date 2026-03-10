# LinkedIn Post Taslagi - Teknik Yaklasim Odakli

Bir sistemi iyilestirmeye calisirken en tehlikeli cumlelerden biri su:

"Kod yavas."

Cunku bazen sorun kodda degildir.
Bazen sorun, sistemi nasil kurdugunda, nasil olctugunde ve neyi optimize
etmeye calistigindadir.

Son donemde uzerinde calistigim C tabanli bir projede bunu cok net gordum.

Baslangicta ortada klasik bir manzara vardi:

- tek dosyali bir prototip
- hard-coded akis
- test yok
- build var ama strateji yok

Bunu sadece "duzenli kod"a cevirmedim.
Su teknik yaklasimla yeniden kurdum:

- moduler mimari
- test-first gelisim
- Makefile + CMake build disiplini
- OpenMP / single-thread esitlik dogrulamasi
- gercek benchmark olcumleri

Ve asil ilginc nokta benchmark tarafinda geldi.

Ilk sonuclar dusuktu.
Refleks olarak herkesin aklina gelen sey ayniydi:

"Algoritma yavas."

Ama gercek hayat da tam burada basliyor.

Sorun algoritma degildi.
Sorun, benchmark dosyalarinin Docker bind-mount uzerinden yaziliyor olmasiydi.
Yani olctugum sey, kodun ham performansi degil; ortam maliyetiydi.

Bu bana cok guncel bir gercegi tekrar hatirlatti:

Bir e-ticaret sisteminde yavaslik gordugunde her zaman uygulama kodu suclu
olmayabilir.
Sorun bazen:

- yanlis cache politikasi
- disk I/O
- container volume yapisi
- network gecisi
- hatali benchmark senaryosu

olur.

SPX tarafinda benchmark runner'i container-ici gecici diske tasiyinca tablo
bir anda degisti:

- single-thread: `850.71 MiB/s`
- OpenMP: `1252.05 MiB/s`

Yani sorun "kod neden yavas?" sorusu degildi.
Asil soru suydu:

"Biz tam olarak neyi olcuyoruz?"

Bence iyi muhendislik tam da burada basliyor.

Kod yazmak onemli.
Ama daha onemlisi:

- siniri dogru cizmek
- mimariyi dogru kurmak
- testi once dusunmek
- olcumu dogru yapmak
- sonra optimize etmek

Cunku bazen en buyuk performans kazanci yeni bir algoritmadan degil,
yanlis soruyu sormayi birakmaktan gelir.

Senin de yakin zamanda "ilk bakista kod problemi gibi gorunen ama aslinda
ortam, build ya da olcum problemi cikan" bir deneyimin oldu mu?

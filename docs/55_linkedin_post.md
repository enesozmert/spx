# LinkedIn Post Taslagi

Gecenlerde tek dosyali bir C prototipini alip bastan duzenledim.

Baslangicta durum cok tanidikti:

- tek `main.c`
- hard-coded degerler
- test yok
- build var ama disiplin yok

Bunu adim adim moduler bir yapiya, test-first akisina, CMake + Makefile
destegine ve gercek benchmark raporlarina sahip bir projeye cevirdim.

En ilginc ders ise koddan degil benchmark'tan geldi.

Ilk olcumlerde performans bekledigimden dusuktu. Ilk refleks, "algoritma
yavas" demekti. Ama sorun kodda degil, olcum metodundaydi: Docker
bind-mount uzerinden yazilan buyuk benchmark dosyalari sonucu bozuyordu.

Runner'i container-ici gecici diske tasiyinca tablo bir anda degisti:

- single-thread: `850.71 MiB/s`
- OpenMP: `1252.05 MiB/s`

Gercek hayatta da bu cok tanidik bir durum:

Bazen sorun urunun kendisi degil, onu olctugun sistemdir.

Bu proje bana sunu tekrar hatirlatti:

"Kod yazmak" ile "savunulabilir bir sistem kurmak" ayni sey degil.

Iyi bir teknik is icin su dort sey birlikte gerekiyor:

- temiz mimari
- test-first dusunce
- dogru build politikasi
- dogru benchmark metodolojisi

Kucuk bir C prototipinden cikan en buyuk ders buydu.

Senin de yakin zamanda "sorun koddaymis gibi gorunup aslinda ortam veya
olcum problemi cikan" bir deneyimin oldu mu?

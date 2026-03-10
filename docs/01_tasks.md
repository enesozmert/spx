# SPX Task Breakdown

## Hedef

Tek dosyalik mevcut prototipi, 42 ogrencisi seviyesinde daha profesyonel
ve bakimi kolay bir C projesine donusturmek.

## Ana teslimler

1. Moduler klasor yapisi: `src/`, `include/`, `docs/`.
2. 42 odakli kod disiplini: kucuk fonksiyonlar, `while` tabanli donguler,
   acik sorumluluk ayrimi.
3. Tasinabilir arayuz: komut satiri argumanlari ile calisan bir `spx`
   executable.
4. Iki derleme yolu:
   - `Makefile` ile GNU toolchain odakli hizli build.
   - `CMakeLists.txt` ile Unix, Arch Linux ve Windows tarafinda daha
     tasinabilir build.
5. Dokumantasyon:
   - gorev listesi
   - is akisi
   - mimari
   - build/portability notlari
   - uygulama logu

## Asamalar

1. Mevcut `main.c` prototipini analiz et.
2. Yeni klasor mimarisini kur.
3. Kod tabanini modullere bol.
4. CLI ve hata yonetimini ekle.
5. Makefile ve CMake dosyalarini yaz.
6. Build testleri yap.
7. Son durumu `docs/` altinda raporla.

## Kalite kriterleri

- Kod `-Wall -Wextra -Werror` ile derlenmeli.
- OpenMP mevcutsa paralel backend kullanabilmeli.
- OpenMP yoksa tek thread fallback ile calismali.
- Dosya isleme binary-safe olmali (`rb` / `wb`).
- Belgeler, repo icinde yeni gelen birisinin projeyi anlamasina yardim
  etmeli.

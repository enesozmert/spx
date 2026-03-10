# SPX

SPX, C ile yazilmis deterministik ve boyut koruyan bir binary donusum
aracidir. Proje; buyuk dosyalarda geri cozulur, test edilebilir ve
tasinabilir bir transform motoru sunmayi hedefler.

Bu repo icindeki mevcut kapsam aciktir:

- file-to-file `enc` / `dec` akisi
- seed ve block size tabanli deterministik donusum
- exact size preservation
- binary-safe calisma
- OpenMP destekliyse parallel backend, degilse single-thread fallback
- explicit range transform
- `dry-run` preview ve `manifest` metadata cikisi
- `spx --image` ile format-aware image preview mode'u
- `spx --video` ile format-aware video preview mode'u

Bu arac sifreleme kutuphanesi degildir. AES, RSA veya benzeri bir
kriptografik koruma iddiasi yoktur.

## Guncel Ozellikler

- Moduler `src/` ve `include/` yapisi
- 42 odakli, kucuk fonksiyonlu C tasarimi
- `Makefile` ve `CMakeLists.txt` ile derleme
- Arch Linux tabanli izole integration test suiti
- yardim (`help`), surum (`version`) ve bilgi (`info`) komutlari
- explicit range transform:
  - `--offset <n>`
  - `--length <n>`
- explicit preview:
  - `--dry-run`
- explicit metadata raporu:
  - `--manifest <path>`

## Algoritmik Ozet

SPX, girdiyi secilen block size degerine gore bloklara ayirir. Her blok
icin, seed ve global block index uzerinden deterministik bir shift
hesaplanir. Donusum, yerinde rotation mantigiyla uygulanir.

Pratik garantiler:

- ayni girdi + ayni seed + ayni block size = ayni cikti
- ayni parametrelerle `enc` ve `dec` ters islemlerdir
- dosya boyutu korunur
- binary veri metin gibi davranmaya zorlanmaz

Sinir notu:

- `length <= 1` olan tail durumlarinda anlamli bir rotation yapilamaz;
  dolayisiyla evrensel bir "tam derangement" iddiasi yoktur

## Komut Satiri Arayuzu

Temel kullanim:

```sh
./spx enc <input> <output> <seed> [block]
./spx dec <input> <output> <seed> [block]
```

Image preview:

```sh
./spx --image <input> <output> [cell]
```

Video preview:

```sh
./spx --video <input> <output> [cell]
```

Ek komutlar:

```sh
./spx --help
./spx --version
./spx --info
```

Range transform:

```sh
./spx enc input.bin output.bin 1071 4096 --offset 128 --length 2048
./spx dec output.bin restored.bin 1071 4096 --offset 128 --length 2048
```

Dry-run:

```sh
./spx enc input.bin output.bin 1071 --dry-run
```

Manifest:

```sh
./spx enc input.bin output.bin 1071 --manifest run.manifest
```

## Hizli Baslangic

Windows + MinGW:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
X:\build-mingw\spx.exe --help
X:\build-mingw\spx.exe --image --help
X:\build-mingw\spx.exe --video --help
```

Image preview denemesi:

```powershell
X:\build-mingw\spx.exe --image .\input.png .\output.bmp 2
```

Video preview denemesi:

```powershell
X:\build-mingw\spx.exe --video .\input.mp4 .\output.mkv 2
```

Bitince gecici surucu harfini kapat:

```powershell
cmd /c subst X: /D
```

## Derleme

Makefile:

```sh
make
make USE_OPENMP=1
make clean
make fclean
```

CMake:

```sh
cmake -S . -B build
cmake --build build
```

## Test

Windows host + Docker:

```powershell
powershell -ExecutionPolicy Bypass -File tests/arch/run-docker.ps1
```

Arch / Unix:

```sh
sh tests/arch/run.sh
```

Benchmark:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

Docker daemon kapaliysa lokal MinGW fallback:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

2026-03-09 tarihli guncel sonuc:

- `32/32 PASS`

Detaylar icin:

- `docs/06_testing.md`
- `docs/07_test_results.md`

## Su An Bilincli Olarak Desteklenmeyenler

Bu repo icinde su alanlar hedeflenmez ve belge dili de buna gore
sinirlandirilir:

- malware gizleme
- antivirus veya YARA imzasi atlatma
- DPI kacirma veya veri sizdirma senaryolari
- gercek sistem executable dosyalarini bozup tekrar calistirma denemeleri
- dosyayi disaridan hala "masum/gecerli" gostermeye calisan stealth
  header-preserving akislari

## Mevcut Sinirlar

- su anki arayuz file-path tabanlidir; `stdin` / `stdout` pipe arayuzu yok
- `_O_BINARY` zorlamasi ve pipe chaining destegi yok
- `getopt` tabanli `-e/-d/-l/-s` arayuzu yok; mevcut CLI positional arguman
  modelini kullanir
- output, orijinal dosya turu gibi gorunmeye calisan bir format degildir
- `--image` mode'u format-aware calisir ve `png`, `bmp`, `jpg`, `jpeg`,
  `tga` output yazabilir
- `--video` mode'u ilk video stream uzerinde calisir, sessiz bir preview
  output uretir ve runtime'da `ffmpeg` gerektirir
- desteklenen output container'lari: `mp4`, `mkv`, `mov`

## Guvenli Genisleme Yonu

Genel bir "her uzanti acilsin ama farkli gorunsun" modu ham byte
manipulasyonuyla guvenilir ve guvenli sekilde tanimlanamaz. Bunun yerine
ilerleme yonu su sekilde tutulur:

- format-aware adapter'lar
- decode -> transform -> re-encode akisi
- yalnizca benign media ve belge turleri
- executable, script, installer veya stealth amacli formatlar disarida

Ilk mantikli genisleme sirasi:

1. image adapter
2. video adapter
3. audio adapter
4. text/document preview adapter

Bu yol, dosyanin acilabilir ve gecerli kalmasini hedefler; fakat bunu ham
header koruma veya stealth yoluyla degil, formatin kendi yapisina uygun
islemle yapar.

## Dizinler

- `include/`: public header'lar
- `src/`: uygulama modulleri
- `tests/`: integration test altyapisi
- `docs/`: kararlar, raporlar ve teknik kayitlar

## Ilgili Dokumanlar

- `docs/USERMANUEL.md`
- `docs/08_readme_alignment.md`
- `docs/05_worklog.md`
- `docs/21_preview_manifest_results.md`
- `docs/24_format_aware_scope.md`
- `docs/25_format_aware_tasks.md`
- `docs/26_format_aware_test_strategy.md`
- `docs/33_image_mode_results.md`
- `docs/34_manual_test_session_05.md`
- `docs/36_video_mode_results.md`
- `docs/37_manual_test_session_06.md`

Bu README, repo icindeki gercek implementasyon durumunu tarif eder; planlanan
ama henuz var olmayan ozellikleri iddia etmez.

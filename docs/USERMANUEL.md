# SPX User Manual

## Amac

Bu belge, `spx` aracinin ne oldugunu, ne zaman kullanilmasi gerektigini ve
lokalde nasil derlenip calistirilacagini kisa ve pratik sekilde anlatir.

## 1. SPX Nedir?

SPX, dosya tabanli bir C aracidir. Cekirdekte:

- deterministik binary transform uygular
- ayni parametrelerle islemi geri alabilir
- dosya boyutunu korur

Ek olarak:

- `--image` ile image preview
- `--video` ile video preview

uretebilir.

Kisa fikir:

SPX, "bir dosya uzerinde kontrollu, tekrar uretilebilir ve olculebilir islem
yapmak" ihtiyaci icin gelistirildi.

## 2. Ne Zaman Kullanilir?

SPX su tip durumlar icin uygundur:

- binary dosyalar uzerinde deterministik transform ihtiyaci varsa
- ayni islemi sonra geri almak gerekiyorsa
- preview ureten image/video pipeline kuruluyorsa
- ayni davranisin lokal, CI ve farkli toolchain'lerde korunmasi isteniyorsa
- performans benchmark ile takip edilmek isteniyorsa

## 3. Ne Degildir?

SPX:

- OpenSSL gibi bir kriptografi araci degildir
- 7-Zip gibi arsivleme/sikistirma araci degildir
- ImageMagick veya FFmpeg'in yerine gecen genel amacli medya framework'u
  degildir

SPX'in amaci, bu araclarin yerine gecmek degil; dosya isleme akislarini
daha kontrollu ve sistematik hale getirmektir.

## 4. Build

### Windows + MinGW

PowerShell icinde:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
```

Olusan binary:

- `X:\build-mingw\spx.exe`

Is bitince:

```powershell
cmd /c subst X: /D
```

### Unix / Arch

```sh
make
make USE_OPENMP=1
```

veya:

```sh
cmake -S . -B build
cmake --build build
```

Not:

- Makefile varsayilan olarak optimize build alir
- CMake single-config generator ile calisiyorsa varsayilan build tipi
  `Release` olur

## 5. Cekirdek `spx` Kullanimi

Temel sozlesme:

```text
spx enc <input> <output> <seed> [block]
spx dec <input> <output> <seed> [block]
```

Meta komutlar:

```text
spx --help
spx --version
spx --info
```

### Tam dosya donusumu

```powershell
X:\build-mingw\spx.exe enc .\input.bin .\output.bin 1071 4096
X:\build-mingw\spx.exe dec .\output.bin .\restored.bin 1071 4096
```

### Range transform

```powershell
X:\build-mingw\spx.exe enc .\input.bin .\output.bin 1071 4096 --offset 128 --length 2048
X:\build-mingw\spx.exe dec .\output.bin .\restored.bin 1071 4096 --offset 128 --length 2048
```

### Dry-run

```powershell
X:\build-mingw\spx.exe enc .\input.bin .\output.bin 1071 --dry-run
```

Bu mod:

- dosya yazmaz
- uygulanacak plani stdout'a basar

### Manifest

```powershell
X:\build-mingw\spx.exe enc .\input.bin .\output.bin 1071 --manifest .\run.manifest
```

Bu mod:

- normal output dosyasini uretir
- ek olarak metadata manifest dosyasi yazar

## 6. `spx --image` Kullanimi

Temel sozlesme:

```text
spx --image <input> <output> [cell]
```

Yardim:

```powershell
X:\build-mingw\spx.exe --image --help
```

Ornek:

```powershell
X:\build-mingw\spx.exe --image .\input.jpg .\output.bmp 2
```

Anlami:

- common raster image input okunur
- piksel verisi preview etkisine sokulur
- output extension encoder'i belirler

Desteklenen output'lar:

- `.png`
- `.bmp`
- `.jpg`
- `.jpeg`
- `.tga`

## 7. `spx --video` Kullanimi

Temel sozlesme:

```text
spx --video <input> <output> [cell]
```

Yardim:

```powershell
X:\build-mingw\spx.exe --video --help
```

Ornek:

```powershell
X:\build-mingw\spx.exe --video .\input.mkv .\output.mkv 2
```

Anlami:

- ffmpeg'in decode edebildigi yaygin video input'lari kabul edilir
- ilk video stream uzerinde preview etkisi uygulanir
- output extension container'i belirler
- bu turda ses akisi korunmaz

Desteklenen output'lar:

- `.mp4`
- `.mkv`
- `.mov`

On kosul:

- `ffmpeg` ve tercihen `ffprobe` `PATH` icinde olmali

## 8. Benchmark

Docker aciksa:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

Docker kapaliysa lokal fallback:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

Lokal fallback:

- CMake + MinGW uzerinden cekirdek binary throughput'u olcer

Tam Arch benchmark matrisi:

- Make single-thread
- Make OpenMP
- varsayilan CMake build
- block size sweep
- range mode
- image/video latency

## 9. Ornek Kullanim Senaryolari

### Binary roundtrip

```powershell
X:\build-mingw\spx.exe enc .\sample.bin .\sample.enc 77 64
X:\build-mingw\spx.exe dec .\sample.enc .\sample.dec 77 64
```

### Image preview

```powershell
X:\build-mingw\spx.exe --image .\sample.jpg .\sample.preview.png 3
```

### Video preview

```powershell
X:\build-mingw\spx.exe --video .\sample.mkv .\sample.preview.mkv 2
```

### Hizli bilgi kontrolu

```powershell
X:\build-mingw\spx.exe --help
X:\build-mingw\spx.exe --info
X:\build-mingw\spx.exe --image --help
X:\build-mingw\spx.exe --video --help
```

## 10. Sik Gorulen Problemler

### `cmake -S . -B build` `nmake` hatasi veriyor

Bu makinede MSVC yoksa MinGW generator'i acik vermelisin:

```powershell
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
```

### Yol bosluk veya Turkce karakter iceriyor

`subst` kullan:

```powershell
cmd /c subst X: "<repo-root>"
```

### OpenMP bulunamadi

Bu hata kritik degil. Proje single-thread fallback ile yine derlenir.

### `spx --image` input'u kabul etmiyor

Testle dogrulanan image girdileri:

- PNG
- JPEG
- BMP

Output tarafinda su extension'lardan birini kullanman gerekir:

- `.png`
- `.bmp`
- `.jpg`
- `.jpeg`
- `.tga`

### `spx --video` ffmpeg hatasi veriyor

`Error: ffmpeg not found or video processing failed.` goruyorsan:

- `ffmpeg -version` calisiyor mu kontrol et
- input'un gercekten bir video olup olmadigina bak
- output path'inin `.mp4`, `.mkv` veya `.mov` ile bittiginden emin ol

### Hangi durumda SPX yerine baska arac kullanmaliyim?

Su ihtiyaclarda dogrudan uzman araci secmek daha dogrudur:

- sifreleme / SSL / key management: OpenSSL benzeri araclar
- arsivleme ve sikistirma: 7-Zip benzeri araclar
- ileri image manipulation: ImageMagick
- genel multimedia transcode: FFmpeg

SPX, bu araclarin yerine gecmez; kontrollu dosya isleme sistemi kurma
ihtiyacina odaklanir.

## Not

Bu manuel, repo'da su an var olan gercek binary'leri ve komutlari anlatir.
Planlanan ama uygulanmamis ozellikleri belgeye eklemez.

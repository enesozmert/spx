# Build And Portability

## Build yollari

### Makefile

GNU Make odaklidir. Unix, Arch Linux ve MinGW benzeri ortamlarda hizli
yerel build icin tasarlandi.

```sh
make
make USE_OPENMP=1
make clean
make fclean
```

Varsayilan olarak tek thread build yapar. OpenMP gerekiyorsa
`USE_OPENMP=1` verilir.

Bu turdan itibaren varsayilan Makefile derlemesi gelistirme yerine
performans odakli release bayraklari ile gelir:

- `-O3`
- `-DNDEBUG`

Debug odakli derleme gerekiyorsa `CFLAGS` disaridan override edilebilir.

### CMake

CMake daha tasinabilir build katmani olarak eklendi. OpenMP varsa
otomatik bulmaya calisir.

```sh
cmake -S . -B build
cmake --build build
```

Single-config generator kullanan ortamlarda `CMAKE_BUILD_TYPE`
verilmezse varsayilan olarak `Release` secilir. Acikca farkli bir profil
isteniyorsa bu override edilir:

```sh
cmake -S . -B build-debug -DCMAKE_BUILD_TYPE=Debug
cmake --build build-debug
```

Windows tarafinda MSVC veya MinGW, Unix tarafinda GCC/Clang ile kullanimi
daha uygundur.

Windows + MinGW icin, eger proje yolu bosluk veya non-ASCII karakter
iceriyorsa ASCII bir surucu harfi map etmek daha guvenlidir:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
X:\build-mingw\spx.exe --video --help
cmd /c subst X: /D
```

## Uyumluluk notlari

- Dosya acma modlari `rb` ve `wb`, bu sayede Windows binary I/O guvenli.
- OpenMP tamamen opsiyonel.
- CLI decimal parse kullaniyor; locale bagimli degil.
- Kod C11 hedefli.
- `--video` modu icin runtime aninda `ffmpeg` aracinin `PATH` icinde
  bulunmasi gerekir.

## Benchmark yollari

Arch / Docker:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-docker.ps1
```

Windows + lokal MinGW fallback:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

## Beklenen platform matrisi

- Arch Linux: Makefile + CMake, ideal yol.
- Genel Unix: Makefile + CMake.
- Windows: onerilen yol CMake; MinGW kullaniliyorsa generator acik secilmeli.

## Dogrulama notu

2026-03-09 tarihli bu turda su yollar gercekten dogrulandi:

- Arch Linux container icinde Makefile, Makefile OpenMP ve CMake build'leri
- Windows + MinGW tarafinda CMake build'i
- Windows + MinGW binary uzerinden `spx.exe --video --help`

2026-03-10 tarihli benchmark fazinda ek olarak su yol dogrulandi:

- Windows + MinGW lokal benchmark fallback runner'i
- varsayilan CMake build'in explicit `Release` ile hizalandigi yeniden olcum

## Norm ve build dengesi

42 tarzi sadelik korunurken platform portability icin CMake eklenmistir.
Bu ikisi birbirini bozmadan ayni projede beraber tutuldu.

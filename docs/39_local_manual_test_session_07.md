# Local Manual Test Session 07

## Tarih

- 2026-03-09

## Ortam

- Host: Windows
- Build: CMake + MinGW Makefiles
- Compiler: `C:/MinGW/bin/gcc.exe`
- Binary: `X:\build-mingw\spx.exe`

## Build

Calistirilan komut:

```powershell
cmd /c subst X: "<repo-root>"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
```

Sonuc:

- Build basarili.
- OpenMP bulunamadi; binary single-thread backend ile uretildi.

## Lokal manuel smoke test

### 1. Help akisleri

Calistirilan komutlar:

```powershell
X:\build-mingw\spx.exe --help
X:\build-mingw\spx.exe --image --help
X:\build-mingw\spx.exe --video --help
```

Sonuc:

- Uc komut da `0` exit code ile gecti.
- Usage ciktisinda `--image` ve `--video` satirlari dogru gorundu.

### 2. Binary roundtrip

Input:

- `tests/.manual-local/sample.bin`
- Boyut: `19`

Calistirilan komutlar:

```powershell
X:\build-mingw\spx.exe enc tests/.manual-local/sample.bin tests/.manual-local/sample.enc 1071 16
X:\build-mingw\spx.exe dec tests/.manual-local/sample.enc tests/.manual-local/sample.dec 1071 16
```

Sonuc:

- Encrypt `0` exit code ile gecti.
- Decrypt `0` exit code ile gecti.
- `sample.bin` ve `sample.dec` birebir ayni cikti.
- `sample.bin` ve `sample.enc` farkli cikti.

### 3. Image preview

Input:

- `tests/.manual-local/input.png`
- Boyut: `156`

Calistirilan komut:

```powershell
X:\build-mingw\spx.exe --image tests/.manual-local/input.png tests/.manual-local/output.png 2
```

Sonuc:

- Komut `0` exit code ile gecti.
- `output.png` olustu.
- Output boyutu `93`.
- Input ve output binary olarak farkli.

### 4. Video preview hata yolu

Input:

- `tests/.manual-local/not-video.bin`

Calistirilan komut:

```powershell
X:\build-mingw\spx.exe --video tests/.manual-local/not-video.bin tests/.manual-local/output.mp4 2
```

Sonuc:

- Komut `1` exit code ile bitti.
- Windows hostta `ffmpeg` bulunmadigi icin su hata goruldu:
  - `'ffmpeg' is not recognized as an internal or external command, operable program or batch file.`
  - `Error: ffmpeg not found or video processing failed.`
- `output.mp4` olusmadi.

## Tamamlayici manuel video runtime dogrulamasi

Windows hostta `ffmpeg` olmadigi icin gercek video preview runtime'i ayni
turda Arch test container icinde elle tekrar calistirildi.

Calistirilan akis:

```sh
ffmpeg -y -v error -f lavfi -i testsrc=size=16x16:rate=10 -t 1 -pix_fmt yuv420p input.mp4
./spx --video input.mp4 output.mp4 2
ffprobe -v error -show_entries format=format_name -of default=noprint_wrappers=1:nokey=1 output.mp4
```

Sonuc:

- Output container: `mov,mp4,m4a,3gp,3g2,mj2`
- Input boyutu: `2109`
- Output boyutu: `1978`
- Input ve output binary olarak farkli
- Stderr bos kaldi

## Ozet

Lokal Windows build ve temel manuel smoke test temiz. `--video` komutunun
gercek preview runtime'i Windows hostta `ffmpeg` eksikligi nedeniyle burada
calistirilamadi; fakat ayni turda container icinde manuel olarak gecerli MP4
preview urettigi tekrar dogrulandi.

# SPX Architecture

## Klasor yapisi

```text
.
|-- CMakeLists.txt
|-- Makefile
|-- include/
|   `-- spx.h
|-- src/
|   |-- main.c
|   |-- spx_args.c
|   |-- spx_backend.c
|   |-- spx_cli.c
|   |-- spx_internal.h
|   |-- spx_parse_utils.c
|   |-- spx_process.c
|   |-- spx_rotation.c
|   |-- spx_runtime.c
|   `-- spx_workers.c
`-- docs/
```

## Moduller

- `main.c`: giris noktasi.
- `spx_args.c`: CLI parse ve usage.
- `spx_cli.c`: public CLI girisi ve command dispatch.
- `spx_parse_utils.c`: sayisal parse yardimcilari.
- `spx_process.c`: dosya acma, buffer yonetimi ve chunk dongusu.
- `spx_runtime.c`: I/O acilisi, kaynak yonetimi ve top-level process flow.
- `spx_rotation.c`: blok rotation primitive'leri.
- `spx_workers.c`: blok bazli isleme ve OpenMP/single-thread akisi.
- `spx_backend.c`: aktif backend bilgisini disariya verir.

## 42 odakli kararlar

- Sorumluluklar tek dosyada toplanmadi.
- Karmasik blok isleme mantigi yardimci fonksiyonlara bolundu.
- `for` yerine `while` tercih edildi.
- Genel API `include/spx.h` altinda tutuldu.
- `src/spx_internal.h` ile dahili fonksiyonlar ayrildi.

## Kalan 42 notu

Gercek proje tesliminde okul login bilgisine gore 42 header eklenebilir.
Bu asamada odak, norm'a yakin dosya/fonksiyon disiplini ve temiz build
altyapisidir.

# SPX Testing

## Test klasoru karari

Testler repo kokunde `tests/` altina yerlestirildi. Bu, Arch Linux ve
genel Unix projelerinde yaygin olan ve kaynak koddan ayrik kalan standart
yerlesimdir.

## Test yapisi

- `tests/lib/assert.sh`: kucuk shell assertion katmani.
- `tests/arch/run.sh`: Arch icinde dogrudan calisan ana test runner.
- `tests/arch/Dockerfile`: izole Arch build/test ortami.
- `tests/arch/run-docker.ps1`: Windows hosttan Docker ile test baslatma.
- `tests/bench/run.sh`: performans benchmark runner'i.
- `tests/bench/run-docker.ps1`: benchmark suite'in Docker wrapper'i.
- `tests/bench/run-local.ps1`: Docker kapaliyken Windows lokal fallback'i.

## Test matrisi

1. CLI no-arg usage hatasi
2. explicit help modlari
3. explicit version modlari
4. explicit info modlari
5. invalid mode red
6. invalid seed / overflow / invalid block red
7. invalid range option red
8. missing input hata yolu
9. same input/output path red ve kaynak korumasi
10. empty file roundtrip
11. one-byte / two-byte / tail-only roundtrip
12. range roundtrip ve sinir korunumu
13. range full-file esitligi
14. zero-length range no-op davranisi
15. mixed binary ve exact-block roundtrip
16. 64 MiB uzeri coklu chunk roundtrip
17. block size target buffer'dan buyuk oldugunda fallback yolu
18. `encrypt` / `decrypt` synonym destegi
19. bosluk iceren path'lerde dogru calisma
20. Make single-thread, Make OpenMP ve CMake single-thread cikti esitligi
21. size preservation garantisi
22. ayni seed ile deterministik cikti
23. farkli seed ile farkli cikti
24. default block ile explicit `4096` esitligi
25. invalid `--manifest` kullanim red
26. `--dry-run` ile dosya olusturmayan preview cikisi
27. `--manifest` ile metadata dosyasi uretimi
28. image mode help ve hata akisleri
29. image mode PNG/JPEG/BMP input ve output format dogrulamasi
30. image mode build equivalence
31. video mode help ve hata akisleri
32. video mode MP4/MKV input ve MP4/MKV/MOV output dogrulamasi
33. video mode build equivalence

## Neden bu kadar cesitli

Bu proje byte rotation temelli oldugu icin bug'lar genellikle su noktalarda
gizlenir:

- tail block hesabinda
- global block index devam ederken chunk gecislerinde
- parser'in tasma ve invalid girdi durumlarinda
- backend farkliligi yuzunden parallel / serial cikti ayrismasinda
- preview/manifest gibi dosya akisini dallandiran yeni CLI seceneklerinde

Test matrisi bu risklerin her birine ayri baski uygular.

## Calistirma

Windows + Docker:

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

Docker daemon kapaliysa:

```powershell
powershell -ExecutionPolicy Bypass -File tests/bench/run-local.ps1
```

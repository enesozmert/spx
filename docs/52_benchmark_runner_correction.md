# Benchmark Runner Correction

## Sorun

Docker daemon acildiktan sonra `tests/bench/run-docker.ps1` ile tam Arch
benchmark matrisi ilk kez calistirildi. Bu ilk kosuda cekirdek binary
throughput'u beklenenden belirgin bicimde dusuktu ve OpenMP kazanci da
sinirli gorundu.

## Koken neden

Runner, buyuk benchmark input/output dosyalarini bind-mounted repo dizini
altinda uretiyordu:

- kaynak kod: `/workspace`
- benchmark workload: `/workspace/tests/.bench/...`

Docker Desktop + WSL2 altinda bu yol, host dosya sistemi gecisini icerdigi
icin 128 MiB sinifindaki end-to-end throughput olcumlerini yapay olarak
yavaslatir.

## Duzeltme

`tests/bench/run.sh` icinde benchmark calisma alani su sekilde degistirildi:

- onceki: `ROOT_DIR/tests/.bench`
- yeni: `/tmp/spx-bench`

Repo altina sadece su ciktilar export edilir:

- `tests/.bench/results/benchmark.tsv`
- `tests/.bench/results/benchmark-summary.md`
- `tests/.bench/logs/*.log`

## Neden dogru yol bu

- kaynak kod yine repo uzerinden build edilir
- buyuk benchmark verisi container-ici yerel diskte olusur
- host bind mount cezalari benchmark tablosunu bozmaz
- sonuclar yine repo icinden gorulebilir kalir

Bu duzeltmeden sonra alinan ikinci Arch benchmark kosusu referans sonuc
olarak kabul edildi.

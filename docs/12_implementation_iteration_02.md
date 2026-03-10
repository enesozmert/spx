# Implementation Iteration 02

## Hedef

CLI semantigini netlestirmek ve `main` girisini daha temiz bir public API
uzerine tasimak.

## Bu turdaki is

1. `help`, `-h`, `--help` komutlarini desteklemek
2. `version`, `--version` komutlarini desteklemek
3. `main.c` icindeki akisi `spx_run()` uzerine almak
4. Parse ve execute adimlarini ayirarak daha net bir public giris olusturmak

## Beklenen kazanim

- Kullanici deneyimi daha profesyonel olur.
- `main.c` tek satirlik entrypoint'e donusur.
- Testlerde CLI davranisi daha kesin tanimlanir.

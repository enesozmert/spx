# Windows MinGW Fix

## Tarih

- 2026-03-09

## Problem

Windows PowerShell icinde dogrudan:

```powershell
cmake -S . -B build
```

komutu, `NMake Makefiles` secimi ve toolchain eksikligi yuzunden basarisiz
oldu.

Sonra MinGW generator ile configure edilince ikinci bir sorun ortaya cikti:

- kaynak yolundaki bosluk ve non-ASCII karakterler MinGW Makefiles ile
  problem cikardi
- `src/spx_paths.c` icinde MinGW'in bekledigi `__stat64` tipi yerine
  uyumsuz bir struct adi kullaniliyordu

## Duzeltme

- Windows path guard kodunda MinGW ile uyumlu `__stat64` tipi kullanildi
- portability dokumanina MinGW generator ve `subst` tabanli lokal komut
  akisi eklendi

## Sonuc

Lokal Windows denemesi icin guvenli yol su oldu:

```powershell
cmd /c subst X: "C:\Users\Enes Özmert\Desktop\MyProject\spx"
cmake -S X:/ -B X:/build-mingw -G "MinGW Makefiles" -DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe
cmake --build X:/build-mingw
```

Bu duzeltme, Windows MinGW ve mevcut path kosullarinda gercek derleme
akisini tekrar calisir hale getirmeyi hedefler.

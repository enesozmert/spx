# Range Mode TDD

## Hedef

README'deki tehlikeli "kismi karartma" fikrini guvenli bir `range transform`
moduna cevirmek.

## Guvenli kapsam

- Kullanici acikca `offset` ve `length` verir.
- Yalnizca belirtilen byte araligi donusturulur.
- Cikti yeni bir dosyaya yazilir.
- Ozellik stealth, header koruma veya dosya tipi kandirmasi amaci tasimaz.

## Bu turda once yazilan testler

1. Range option parser hatalari
2. Prefix ve suffix korunumu
3. Secilen aralikta gercek donusum
4. Range roundtrip
5. `offset=0` ve `length=file_size` oldugunda tam-dosya esitligi
6. `length=0` oldugunda no-op davranisi

## Beklenen implementasyon

CLI icin acik bir range sozlesmesi tanimlanacak:

```text
spx enc <input> <output> <seed> [block] --offset <n> --length <n>
spx dec <input> <output> <seed> [block] --offset <n> --length <n>
```

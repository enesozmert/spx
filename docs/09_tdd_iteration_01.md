# TDD Iteration 01

## Hedef

README'deki teknik amaci guvenli kapsama cekip ilk test-first turunu
genisletmek.

## Bu turda eklenen testler

1. Size preservation:
   sifreleme ve geri cozum sonrasinda dosya boyutu ayni kalmali.
2. Determinism:
   ayni girdi + ayni seed + ayni block boyu ayni ciktiyi vermeli.
3. Seed sensitivity:
   ayni girdi farkli seed ile farkli cikti vermeli.
4. Default block equivalence:
   block parametresi verilmediginde kullanilan varsayilan deger,
   acikca `4096` verildiginde ayni davranmali.

## Beklenen cikti

Bu tur sonunda test suiti sadece "roundtrip calisiyor mu" demeyecek;
README'de iddia edilen temel teknik davranislari da olcecek.

## Sonraki kod fazi

Bu testler yesil kaldigi surece bir sonraki adim:

- CLI semantigini netlestirmek
- gerekirse config/metadata katmani eklemek
- norm odakli kod iyilestirmeleri yapmak

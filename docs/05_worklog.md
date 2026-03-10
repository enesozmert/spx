# SPX Worklog

## 2026-03-09

### 01. Baslangic durumu

- Repo tek dosyalik bir `main.c` prototipinden olusuyordu.
- Kod hard-coded degerlerle calisiyor, CLI arayuzu yoktu.
- OpenMP dogrudan bagimliydi; fallback stratejisi yoktu.

### 02. Planlama ve backlog

- `docs/` klasoru acildi.
- Gorev parcasi ve is akisi tanimlandi.
- Hedef olarak moduler, belgeli ve tasinabilir bir iskelet secildi.

### 03. Kod yeniden yapilandirma

- `src/` ve `include/` ayrimi kuruldu.
- Dosya isleme, arguman parse ve rotation mantigi ayrildi.
- Runtime / stream loop ayrimi ile uzun fonksiyonlar daha da parcalandi.
- CLI tabanli `spx` executable yapisi eklendi.
- OpenMP mevcut degilse tek thread fallback tasarlandi.

### 04. Build sistemi

- GNU Make odakli `Makefile` eklendi.
- Platformlar arasi build icin `CMakeLists.txt` eklendi.
- Temel temizleme hedefleri ve OpenMP secenegi tanimlandi.

### 05. Sonraki adim

- Build dogrulamasi yapilacak.
- Gerekirse warning veya portability duzeltmeleri tekrar bu dosyaya
  islenecek.

### 06. Dogrulama denemesi

- Yerel ortamda `make`, `gcc`, `clang`, `cc` ve `cmake` bulunamadi.
- Bu nedenle otomatik compile testi bu oturumda tamamlanamadi.
- Build komutlari ve portability notlari buna gore belgeye eklendi.

### 07. Stil ve norm taramasi

- Kaynak dosyalarda `for` dongusu birakilmadi.
- Kaynak dosyalarda 80 karakter uzeri satir tespit edilmedi.
- Her `.c` dosyasindaki fonksiyon sayisi 42 odakli sinira yakin tutuldu.

### 08. Test altyapisi

- Repo kokunde standart `tests/` klasoru acildi.
- Arch Linux tabanli izole test ortami icin Dockerfile eklendi.
- CLI, roundtrip, tail, chunk, path, parser ve backend esitligi testleri
  yazildi.
- Windows hosttan tek komutla calistirmak icin PowerShell wrapper eklendi.

### 09. Test kosusu

- Docker Desktop kullanilarak Arch Linux container icinde gercek test kosusu
  yapildi.
- `Makefile`, `Makefile USE_OPENMP=1` ve `CMake` build yollari ayni oturumda
  dogrulandi.
- 12 farkli integration test case'i 12/12 basari ile gecti.

### 10. README hizalama ve test-first genisletme

- `docs/README.md` okunarak teknik hedef ile kullanim senaryolari ayrildi.
- Proje kapsami, guvenli ve mesru binary donusum motoru olarak sabitlendi.
- Yeni testler ile size preservation, determinism, seed sensitivity ve
  default block davranisi kapsama eklendi.

### 11. README baglaminda ikinci test kosusu

- Arch container icinde guncel test suiti tekrar calistirildi.
- Test sayisi 15'e cikti.
- Sonuc 15/15 PASS olarak dogrulandi.

### 12. Ana kod fazi baslangici

- Chunk transform mantigi ayri module tasinmak uzere planlandi.
- Ayni input/output path verilince olusabilecek truncate hatasi icin test
  eklendi.
- Bu fazin teknik hedefi ayrica dokumante edildi.

### 13. Ana kod fazi 01 sonucu

- `spx_chunk.c` ile transform mantigi stream loop'tan ayrildi.
- `spx_paths.c` ile ayni input/output path guard'i eklendi.
- Arch test suiti 16/16 PASS olarak tekrar dogrulandi.
- Stil taramasinda 80+ satir, `for` dongusu veya yorum tespit edilmedi.

### 14. Ana kod fazi 02 baslangici

- CLI semantigini netlestirmek icin help/version testleri eklendi.
- `main.c` icin daha temiz bir public giris olarak `spx_run()` planlandi.
- Bu iterasyonun hedefi ayri dokumanda kayda gecildi.

### 15. Ana kod fazi 02 sonucu

- `spx_run()` ve `spx_execute()` ile CLI girisi katmanlandi.
- Explicit help/version komutlari eklendi.
- Arch test suiti 18/18 PASS olarak dogrulandi.
- Stil taramasinda yeni ihlal bulunmadi.

### 16. Ana kod fazi 03 baslangici

- CLI gozlem amacli `info` komutu icin test-first faz baslatildi.
- Hedef, runtime davranisina dokunmadan build/backend bilgisini sunmak
  olarak belirlendi.

### 17. Ana kod fazi 03 sonucu

- `info` ve `--info` komutlari eklendi.
- Arch test suiti 19/19 PASS olarak dogrulandi.
- Stil taramasinda yeni ihlal bulunmadi.

### 18. Manuel test oturumu 01

- Arch container icinde help/version/info akislari manuel calistirildi.
- Kucuk bir text dosyasi ile encrypt/decrypt roundtrip elle dogrulandi.
- Same-path guard davranisi manuel olarak tekrar kontrol edildi.
- Sonuclar ayri manuel test raporuna yazildi.

### 19. Range mode test-first fazi

- README'deki tehlikeli kismi karartma yerine guvenli range transform karari
  uygulandi.
- CLI range sozlesmesi icin testler once yazildi.
- Prefix/suffix korunumu ve range roundtrip senaryolari test matrisine
  eklendi.

### 20. Range mode sonucu

- `--offset` ve `--length` ile acik range transform modu eklendi.
- Arch test suiti 23/23 PASS olarak dogrulandi.
- Range modunun manuel oturumu ayrica calistirildi.
- Stil taramasinda yeni ihlal bulunmadi.

### 21. Preview ve manifest TDD hazirligi

- Guvenli `range transform` hattini genisletmek icin `--dry-run` ve
  `--manifest` testleri yazildi.
- Beklenen davranis ve kapsam `docs/20_preview_manifest_tdd.md` icine
  kaydedildi.

### 22. Preview ve manifest sonucu

- CLI parser'a `--dry-run` ve `--manifest <path>` destegi eklendi.
- `src/spx_preview.c` ile preview ve manifest yazma katmani ayrildi.
- Arch test suiti 26/26 PASS olarak dogrulandi.
- Stil taramasinda kaynak dosyalarda yeni yorum veya 80+ satir bulunmadi.

### 23. Manuel test oturumu 03

- `dry-run` akisi container icinde elle calistirildi.
- `manifest` cikisi ve output boyutu manuel olarak tekrar kontrol edildi.
- Sonuclar `docs/22_manual_test_session_03.md` icine yazildi.

### 24. README yeniden hizalama

- `docs/README.md` mevcut kod tabaniyla uyumlu olacak sekilde bastan
  yazildi.
- Pipe tabanli, `_O_BINARY` odakli ve stealth kullanim dili belgeden
  cikarildi.
- Bu docs-only duzeltmenin ozeti `docs/23_readme_realignment.md` icine
  kaydedildi.

### 25. Format-aware genisleme dokumanlari

- "her uzanti acilsin ama farkli gorunsun" beklentisi generic binary
  mutasyon yerine format-aware pipeline olarak yeniden cercevelendi.
- Guvenli kapsam notu `docs/24_format_aware_scope.md` icine yazildi.
- Fazlara bolunmus backlog `docs/25_format_aware_tasks.md` icine yazildi.
- Test-first strateji `docs/26_format_aware_test_strategy.md` icine
  kaydedildi.

### 26. BMP adapter test-first fazi

- Dependency-free ilk image adapter hedefi olarak BMP secildi.
- `spx_bmp_preview` icin red testler yazildi.
- Teknik test-first plan `docs/27_bmp_adapter_tdd.md` icine kaydedildi.

### 27. BMP adapter sonucu

- Ayrik `spx_bmp_preview` executable'i eklendi.
- 24-bit uncompressed BMP parser ve pixelate preview efekti yazildi.
- Arch test suiti 29/29 PASS olarak dogrulandi.

### 28. Manuel test oturumu 04

- `spx_bmp_preview --help` elle calistirildi.
- Kucuk BMP fixture ile output size/header/pixel farki manuel kontrol edildi.
- Sonuclar `docs/29_manual_test_session_04.md` icine yazildi.

### 29. Windows MinGW build duzeltmesi

- Lokal CMake denemesinde `NMake` secimi ve MinGW path sorunlari goruldu.
- `src/spx_paths.c` icinde MinGW ile uyumlu `__stat64` tipi kullanildi.
- MinGW generator ve `subst` tabanli komut akisi dokumante edildi.

### 30. README ve user manual guncellemesi

- `docs/README.md` icine hizli baslangic komutlari eklendi.
- `docs/USERMANUEL.md` olusturuldu.
- Bu docs-only turun ozeti `docs/31_readme_user_manual_update.md`
  icine yazildi.

### 31. Image mode test-first fazi

- BMP-only pilot yerine `spx --image` altinda ortak image mode tasarlandi.
- PNG/JPEG/BMP input icin red testler yazildi.
- Teknik test-first plan `docs/32_image_mode_tdd.md` icine kaydedildi.

### 32. Image mode sonucu

- Ayrik BMP target build kapsamindan cikarildi.
- `spx.exe --image` komut yolu eklendi.
- `stb_image` ve `stb_image_write` tabanli image pipeline eklendi.
- Arch test suiti 29/29 PASS olarak dogrulandi.

### 33. Manual image mode oturumu

- Windows MinGW build uzerinden `spx --image --help` elle calistirildi.
- Kucuk PNG fixture ile lokal preview komutu tekrar denendi.
- Sonuclar `docs/34_manual_test_session_05.md` icine yazildi.

### 34. Video mode test-first fazi

- `spx --video` icin ffmpeg tabanli bir tasarim secildi.
- MP4/MKV input odakli red testler yazildi.
- Teknik plan `docs/35_video_mode_tdd.md` icine kaydedildi.

### 35. Video mode sonucu

- `spx.exe --video` komut yolu parser ve CLI dispatch katmanina eklendi.
- `src/spx_video.c` ile ffmpeg tabanli MP4 preview pipeline yazildi.
- Arch test suiti 32/32 PASS olarak dogrulandi.
- Windows + MinGW build'i tekrar dogrulandi ve `spx.exe --video --help`
  basariyla calisti.

### 36. Manual video mode oturumu

- Arch test container icinde `--video --help` ve tek dosyalik manuel preview
  komutlari tekrar calistirildi.
- Output'un probe edilebilir MP4 container oldugu ve input'tan farkli
  uretildigi dogrulandi.
- Sonuclar `docs/37_manual_test_session_06.md` icine yazildi.

### 37. Video mode docs senkronu

- `docs/README.md` ve `docs/USERMANUEL.md` `--video` kullanimina gore
  guncellendi.
- `docs/04_build_and_portability.md` icine ffmpeg runtime bagimliligi ve
  MinGW dogrulama akisi eklendi.
- `docs/07_test_results.md` sonucu `32/32 PASS` olarak guncellendi.

### 38. Lokal build ve manuel smoke test

- Windows hostta MinGW + CMake ile lokal build tekrar alindi.
- `spx.exe --help`, `spx.exe --image --help` ve `spx.exe --video --help`
  komutlari lokal olarak calistirildi.
- Kucuk binary fixture ile encrypt/decrypt roundtrip lokal olarak gecti.
- Kucuk PNG fixture ile `--image` preview lokal olarak gecti.
- Hostta `ffmpeg` bulunmadigi icin `--video` lokal preview komutu beklenen
  hata yoluna dustu; ayni preview komutu container icinde manuel olarak
  tekrar calistirilarak dogrulandi.
- Sonuclar `docs/39_local_manual_test_session_07.md` icine yazildi.

### 39. Image output extension TDD

- Kullanici geri bildirimi uzerine `--image` tarafindaki PNG-only output
  kisiti yeniden acildi.
- Test runner; unsupported output extension hata yolu ile BMP/JPEG output
  beklentileri icin once guncellendi.
- Red kosu sonucu 32 testten 30 PASS, 2 FAIL olarak alindi.

### 40. Image output extension sonucu

- `src/spx_image.c` output extension bazli writer dispatch ile guncellendi.
- PNG'ye ek olarak BMP, JPG/JPEG ve TGA output destegi eklendi.
- CLI usage metni `src/spx_args.c` ve docs tarafinda generic output
  semantigine cekildi.
- Arch test suiti tekrar 32/32 PASS olarak dogrulandi.

### 41. Image output lokal manuel dogrulama

- Windows + MinGW lokal build tekrar alindi.
- `spx.exe --image ... output-from-png.bmp` ve
  `spx.exe --image ... output-from-png.jpg` komutlari manuel calistirildi.
- BMP ve JPEG signature'lari lokal olarak dogrulandi.
- Sonuclar `docs/42_manual_test_session_08.md` icine yazildi.

### 42. Video output extension TDD

- Kullanici geri bildirimi ile `--video` tarafindaki `.mp4` zorunlulugu
  yeniden acildi.
- Test runner unsupported output extension ile MKV/MOV output beklentileri
  icin once guncellendi.
- Cached Arch test image uzerinden red kosu alindi.
- Red sonuc 32 testten 29 PASS, 3 FAIL olarak kaydedildi.

### 43. Video output extension sonucu

- `src/spx_video.c` output extension bazli ffmpeg profile dispatch ile
  guncellendi.
- `mp4` yanina `mkv` ve `mov` output destegi eklendi.
- `src/spx_args.c` usage metni generic output semantigine cekildi.
- Cached Arch test image uzerinden suite tekrar 32/32 PASS olarak dogrulandi.

### 44. Video output manuel dogrulama

- Windows + MinGW build tekrar alindi ve `spx.exe --video --help`
  calistirildi.
- Container icinde `output.mkv` ve `output.mov` yollarina gercek manuel
  preview kosulari alindi.
- `ffprobe` ile container isimleri ve output farki dogrulandi.
- Sonuclar `docs/45_manual_test_session_09.md` icine yazildi.

## 2026-03-10

### 45. Benchmark fazi planlama

- Benchmark kapsami, backlog ve metodoloji ayri dokumanlara bolundu.
- Normal regresyon testlerinden ayrik `tests/bench/` klasoru acildi.
- Arch benchmark runner ve Windows lokal fallback runner tasarlandi.

### 46. Benchmark baseline

- Docker daemon kapali oldugu icin Arch benchmark kosusu bu makinede
  baslatilamadi.
- Bunun yerine Windows + MinGW lokal fallback runner ile ilk baseline alindi.
- Baseline olcum, varsayilan CMake build'in explicit `Release` build'den
  belirgin bicimde yavas oldugunu gosterdi.

### 47. Performans duzeltmesi

- Makefile varsayilan `CFLAGS` degerine `-O3 -DNDEBUG` eklendi.
- CMake tarafinda build type verilmemisse varsayilan `Release` secildi.
- Bu degisiklikler kullanicinin acik `Debug` veya custom `CFLAGS`
  override etmesini engellemeyecek sekilde yapildi.

### 48. Benchmark yeniden olcum

- Ayni lokal benchmark runner tekrar calistirildi.
- Varsayilan CMake build throughput'u anlamli sekilde yukseldi.
- Varsayilan ve explicit `Release` build'ler ayni optimizasyon bandina
  cekildi.

### 49. Benchmark docs senkronu

- README, USERMANUEL, build notlari ve test dokumani benchmark komutlariyla
  guncellendi.
- Benchmark baseline ve sonuc tablolari ayri markdown raporlarina yazildi.

### 50. Arch benchmark runner duzeltmesi

- Docker daemon acildiktan sonra tam Arch benchmark matrisi ilk kez
  calistirildi.
- Ilk kosu, benchmark dosyalarinin bind-mounted repo yoluna yazilmasi
  yuzunden gercek throughput'u oldugundan dusuk gosterdigini ortaya koydu.
- `tests/bench/run.sh` gecici benchmark alanini `/tmp/spx-bench` altina
  tasiyacak sekilde duzeltildi; sadece sonuc ve log dosyalari repo altina
  geri export edildi.

### 51. Tam Arch benchmark sonucu

- Duzeltilmis runner ile benchmark matrisi yeniden alindi.
- OpenMP path'i 128 MiB core workload'ta single-thread path'ine gore
  anlamli sekilde daha hizli cikti.
- Varsayilan `4096` block degeri OpenMP block sweep icinde en guclu bantta
  kaldi; yeni bir runtime optimizasyon turu acmaya gerek gorulmedi.

### 52. Medium yazisi

- Projenin tek dosyali prototipten benchmark edilen moduler araca
  donusumunu anlatan bir Medium taslagi hazirlandi.
- Yazi `docs/54_medium_article.md` altina eklendi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 53. LinkedIn postu

- Guncel ve gercek bir benchmark ornegi iceren kisa bir LinkedIn postu
  hazirlandi.
- Post taslagi `docs/55_linkedin_post.md` altina eklendi.
- Bu tur da docs-only oldugu icin yeni test veya benchmark kosulmadi.

## 2026-03-11

### 54. Teknik tanim dokumani

- Projenin teknik kapsam ve mimarisini acik anlatan ayri bir tanim
  dokumani hazirlandi.
- Belge `docs/56_technical_definition.md` altina eklendi.
- `INDEX.md` bu yeni teknik tanimla guncellendi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 55. Teknik acili LinkedIn postu

- Teknik yaklasimi guncel hayattan bir performans/olcum ornegiyle anlatan
  yeni bir LinkedIn postu hazirlandi.
- Taslak `docs/57_linkedin_post_technical_angle.md` altina eklendi.
- Bu tur de docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 56. Proje amaci odakli LinkedIn postu

- SPX'in ne yaptigini, neden gelistirildigini ve bugunun yazilim
  ihtiyaclariyla nasil baglandigini anlatan yeni bir LinkedIn postu
  hazirlandi.
- Taslak `docs/58_linkedin_post_project_purpose.md` altina eklendi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 57. Medium yazisi guncellemesi

- Medium yazisi, benchmark hikayesi merkezinden cikarilip proje amaci
  eksenine yeniden yazildi.
- Yeni versiyon `docs/54_medium_article.md` icine yazildi.
- Bu docs turunun ozeti `docs/59_medium_article_update_01.md` altina
  kaydedildi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 58. Karsilastirmali LinkedIn postu

- SPX'i benzer arac kategorileriyle karsilastiran ve ihtiyac duygusunu
  one cikan yeni bir LinkedIn postu hazirlandi.
- Taslak `docs/60_linkedin_post_comparison.md` altina eklendi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 59. Karsilastirmali post guncellemesi

- Karsilastirmali LinkedIn postu, SPX'in nihai hedefini ve neden
  kullanilacagini daha acik anlatacak sekilde yeniden yazildi.
- Guncel versiyon `docs/60_linkedin_post_comparison.md` icine yazildi.
- Bu docs turunun ozeti `docs/61_linkedin_post_comparison_update_01.md`
  altina kaydedildi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 60. Piyasa konumlandirma postu

- SPX'i OpenSSL, 7-Zip, ImageMagick ve FFmpeg gibi resmi arac
  kategorileriyle karsilastiran yeni bir LinkedIn postu hazirlandi.
- Taslak `docs/62_linkedin_post_market_position.md` altina eklendi.
- Kaynak ve konumlandirma notlari
  `docs/63_linkedin_post_market_position_notes.md` altina yazildi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

### 61. USERMANUEL guncellemesi

- USERMANUEL yalnizca komut listesi olmaktan cikarilip proje tanimi ve
  kullanim gerekcesi de verecek sekilde yeniden yazildi.
- Guncel kilavuz `docs/USERMANUEL.md` icine yazildi.
- Bu docs turunun ozeti `docs/64_user_manual_update_01.md` altina
  kaydedildi.
- Bu tur docs-only oldugu icin yeni test veya benchmark kosulmadi.

# Manual Test Session 06

## Tarih

- 2026-03-09

## Ortam

- Runner: `spx-arch-tests` Docker image
- Build: `make`
- Input: ffmpeg `testsrc` ile uretilmis kucuk MP4 fixture

## Calistirilan komutlar

```sh
./spx --video --help
./spx --video tests/.manual-video/input.mp4 tests/.manual-video/output.mp4 2
ffprobe -v error -show_entries format=format_name \
  -of default=noprint_wrappers=1:nokey=1 tests/.manual-video/output.mp4
```

## Sonuclar

- `--video --help` usage'yi dogru basti.
- Help stderr cikisi bos kaldi.
- Preview komutu stderr yazmadan basariyla calisti.
- `ffprobe` output'u: `mov,mp4,m4a,3gp,3g2,mj2`
- Input boyutu: `2109`
- Output boyutu: `1978`
- Input ve output binary olarak farkli uretildi.

## Yorum

Bu oturum, `--video` modunun manuel kullanimda da gecerli bir MP4 preview
urettigini ve yardim akisinin temiz kaldigini dogruladi.

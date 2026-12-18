# Zebrafish 9.3

UCI chess engine by Justin Morrill (USA). This release branch contains the exact source and NNUE distributed with the tested Windows AVX2 release. Development continues on `main`.

## Downloads

Download `zebrafish-9.3-win64-avx2.zip` from the [v9.3 release](https://github.com/justin-t-morrill/zebrafish-chess/releases/tag/v9.3). Extract all files and keep `nnue-9.1.bin` beside the executable. Windows 10/11 x64 and an x86-64-v3 compatible CPU (including AVX2) are required. No AVX-512 is required.

## Build

Install MinGW-w64 GCC for Windows and put `gcc.exe` on PATH. From this directory run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Build-Source.ps1
```

The tested build used MSYS2 UCRT64 GCC 16.1.0. See [README.txt](README.txt) and [BUILD-INFO.json](BUILD-INFO.json) for build instructions and exact inputs. `SHA256SUMS.txt` covers the original source-package files; this Markdown README and VALIDATION.md are supplemental publication documentation.

## Engine settings

- Standard chess, UCI; no command-line arguments required.
- Threads: 1–16, default 1. Hash: 1–4096 MiB, default 256 MiB.
- OwnBook defaults to false. Ponder and learning are not implemented.
- Optional external Syzygy WDL/DTZ tablebases, up to six pieces, configured through SyzygyPath. Tablebase data is not bundled.
- The engine requires the included project-trained NNUE.

## Validation and rating

216 completed stability games at 2+1 and 15+10 with 1 and 4 threads produced zero Zebrafish operational failures. See [VALIDATION.md](VALIDATION.md). Version 9.3 has no established CCRL rating. These local stability games do not establish a rating.

## License and credits

First-party engine source, trained network, and release tooling/documentation are MIT licensed; see [LICENSE.txt](LICENSE.txt). Fathom retains its MIT notice in [fathom/LICENSE](fathom/LICENSE). Development was AI assisted using OpenAI Codex. See [CREDITS.txt](CREDITS.txt) and `training-provenance/` for acknowledgments and network provenance.

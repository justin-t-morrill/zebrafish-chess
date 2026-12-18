Zebrafish 9.3 - corresponding Windows AVX2 release source
Author: Justin Morrill (USA)
First-party engine source, trained network, release tooling/documentation: MIT.
See LICENSE.txt. Fathom retains its own MIT notice in fathom/LICENSE.

BUILD
Install MinGW-w64 GCC for Windows (the prepared release used MSYS2 UCRT64
GCC 16.1.0). Ensure gcc.exe is on PATH, then run from this directory:
powershell -NoProfile -ExecutionPolicy Bypass -File .\Build-Source.ps1
Output: build/zebrafish-9.3-win64-avx2.exe and build/nnue-9.1.bin.
Run the executable as a UCI engine, with no command-line arguments.
Run the executable with --selftest for perft and clock checks.
No Python, training environment, downloaded tablebases, or repository checkout
is needed to build this source package. Fathom is built by the script.
Do not compile every engine/*.c file independently: chess.c includes them.
The CPU target is x86-64-v3, with AVX-512 disabled, for both Fathom and engine.
The compiler and Windows SDK/runtime libraries are supplied by your toolchain.

CONTENTS
engine/: exact release engine source after the documented startup/default
adjustments. The search/evaluation is the accepted 9.3 implementation.
fathom/: linked third-party tablebase library source, headers and MIT notice.
nnue-9.1.bin: exact trained network used by the binary release.
Build-Source.ps1: compiler options and build recipe for the Windows executable.
BUILD-INFO.json: base snapshot and exact build-input SHA256 hashes.
SHA256SUMS.txt: checksums for every distributed source-package file.
training-provenance/: original development records for the accepted network
and engine. Their historical relative repository links may not resolve here.
These records describe training; reproducing the training is not required to
rebuild the runtime. Datasets, optimizer checkpoints and the Bullet trainer
are not runtime/build dependencies and are not included in this package.

Read RELEASE-NOTES.txt for release-only changes and CREDITS.txt for provenance.
The separate binary ZIP contains its installation guide, UCI options and
Verify-Release.ps1 acceptance checks. TESTING.txt applies to that binary ZIP.
Tablebases are optional external data, up to six pieces via SyzygyPath.

This package is prepared locally. Nothing has been uploaded or published.

# Zebrafish 9.3 release validation

The tested Windows AVX2 ZIP has SHA-256 `4c5876ac9920301b9f4bb05b84a5c717afa875b6933d12c7d58ecf0f050c3187`.

## Acceptance and reproducibility

- 29 local acceptance checks, including UCI behavior, perft, clocks, special moves, MultiPV, required-network error handling and actual Syzygy probing.
- 16 fixed-depth comparisons against the accepted 9.3 build with identical best moves, scores and node counts.
- Matching source ZIP independently rebuilt under Windows PowerShell 5.1 to a byte-identical executable.
- Archive extraction and verification passed in a path containing spaces.
- The executable targets x86-64-v3 with AVX-512 disabled; static checks found no EVEX/AVX-512 instructions and only Windows system DLL imports.

## Completed stability run

Audited 2026-12-18. Development PC: AMD Ryzen 7 9700X. All engines used 256 MiB hash; opponents used one thread. Paired openings and opposite colors were checked. No score adjudication or crash recovery was used.

| Time control | Zebrafish threads | Games | Wins | Draws | Losses |
|---|---:|---:|---:|---:|---:|
| 2 minutes + 1 second | 1 | 100 | 47 | 29 | 24 |
| 2 minutes + 1 second | 4 | 100 | 56 | 28 | 16 |
| 15 minutes + 10 seconds | 1 | 8 | 5 | 3 | 0 |
| 15 minutes + 10 seconds | 4 | 8 | 4 | 2 | 2 |

All 216 games completed with zero Zebrafish crashes, illegal played moves, hangs, disconnects or time forfeits. Opponents: PeSTO 2.210, Jackal 1.0.0, Black Marlin 4.0, Peacekeeper 1.60 and Blunder 8.5.5 (Blunder in blitz only). Four rapid games exercised Syzygy probing with external five-piece tablebases.

The audit checked unique completed PGNs, results, every opening/color pair, time controls, thread settings and unchanged package hashes. Three invalid analysis-PV warnings came from Peacekeeper 1.60; the played games finished normally. No corresponding Zebrafish warnings occurred.

## Limits

This was a stability test on the development PC, not a hardware-normalized CCRL strength test. No independent AVX2-only PC was available. Eight- and sixteen-thread long-game stability and strength were not measured. Version 9.3 remains uncalibrated and has no established CCRL rating.

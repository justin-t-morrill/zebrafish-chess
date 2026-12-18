# Zebrafish 9.3

9.3 promotes the efficiency-only variant of 9.2. The move ordering, pruning rules, evaluation weights and time allocation come from 9.2. Aligned sliders and intervening pieces are found with precomputed masks. The default 256-wide NNUE writes each child accumulator to the undo record so unmake can restore the parent pointer. NNUE search positions omit the classical evaluation bookkeeping, and the loader allocates weights at the actual network width.

## Verification

Against the previous installed 9.2 binary, a one-thread release check reproduced the score, principal variation and node count at every reported iteration and the same best move in 36 searches. With the default network, 24 depth-14 searches took 13.692 seconds in aggregate versus 15.899 seconds for 9.2. The check also covered six classical searches and six searches using the older 8.0 network. The release passed perft self-tests and 465,164 nested position checks across four network layouts. Earlier fixed-depth runs found 11.8% and 13.5% lower search time. A clock-limited search can use that saving to reach a different depth and choose a different move.

The blitz match reported for [9.3 RC1](../../../experiments/9.3-rc1/README.md) included extra quiet-move pruning. That result belongs to RC1. The playing-strength change of this release is unmeasured.

From the project root, run `./history/engines/v9/source_9.3/build.ps1` to rebuild the versioned text and GUI executables. Keep `nnue-9.1.bin` beside them.

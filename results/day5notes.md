Predictions
8x8 kernel at kc=256 will reach 70% GFLOPS
Best shape - 8x12 because - max FLOPS per k and the total accumulators reqd = 29 which is within the limit of 32. If this doesnt work, it is because of spills.

# Day 5 notes: NEON microkernels

## Setup
- Machine: MacBook Air M2, plugged in, Release build (-O3 -mcpu=native), FP32, single core
- Kernels: microkernel_8x8, 8x12, 4x16 (C[MR x NR] += Ap * Bp, packed inputs)
- Benchmark: hot data. Packed A and B panels (a few KB) stay in L1 across
  100,000 repetitions per timing. This is an upper bound for a full GEMM.
- Raw data: day5.txt, day5.csv (second run shown below; first run in table)

## Prediction (written before running)
- 8x8 at kc=256: ___ GFLOPS (___% of 99). Best shape: ___ because ___.
- (Fill in your own. If you did not write one before running, say so here.)

## Correctness
All 12 checks passed (3 kernels x kc = 1, 7, 64, 256). rel_error ranged from
5.1e-08 to 4.1e-07. C was pre-filled with random values, so this also
verifies that the kernels accumulate (C +=) rather than overwrite.
Break-it test (changed lane in ROW8x8(7, ...)): yes 

## Results (GFLOPS)

| Kernel | kc  | Run 1  | Run 2  | % of 111 (run 2) | % of 99.1 (run 2) |
| ------ | --- | ------ | ------ | ---------------- | ----------------- |
| 8x8    | 64  | 91.61  | 91.97  | 82.9%            | 92.8%             |
| 8x8    | 256 | 106.55 | 109.34 | 98.5%            | 110.3%            |
| 8x8    | 512 | 107.75 | 107.65 | 97.0%            | 108.6%            |
| 8x12   | 64  | 104.11 | 103.77 | 93.5%            | 104.7%            |
| 8x12   | 256 | 106.69 | 106.59 | 96.0%            | 107.6%            |
| 8x12   | 512 | 105.23 | 107.71 | 97.0%            | 108.7%            |
| 4x16   | 64  | 101.00 | 104.49 | 94.1%            | 105.4%            |
| 4x16   | 256 | 99.92  | 103.95 | 93.6%            | 104.9%            |
| 4x16   | 512 | 99.93  | 102.33 | 92.2%            | 103.3%            |

- 111 GFLOPS = theoretical peak (32 FLOP/cycle x 3.48 GHz; the clock is an
  estimate from the 1-accumulator chain, which assumes 4-cycle FMA latency).
- 99.1 GFLOPS = my Day 4 fma_chain result.
- Run-to-run difference: 0-4% per row (largest: 4x16 at kc=256, 4%).
- Best result: 109.34 GFLOPS (8x8, kc=256, run 2), about 4.1x the ikj
  result (26.89 GFLOPS at N=2048).

## Assembly check (fmla.4s per k iteration)
| Kernel | fmla.4s counted | Expected | Stack loads/stores |
| ------ | --------------- | -------- | ------------------ |
| 8x8    | 16              | 16       | __________________ |
| 8x12   | 24              | 24       | __________________ |
| 4x16   | 16              | 16       | __________________ |

The compiler produced the loop bodies as written, with no extra unrolling.
Spill verdict: No spilling occurred 

## Observations
1. All results are at or below the 111 GFLOPS theoretical peak. Several
   exceed my Day 4 fma_chain measurement (99.1). That shows fma_chain
   under-measured the hardware, so the 99.1 number was never a ceiling.
   The 8x8 kernel at kc=256 reaches about 98% of theoretical.
2. At kc >= 256 the three shapes are within about 7% of each other, and
   the 8x8/8x12 results overlap given the 0-4% noise. I do not rank them.
3. 4x16 is the lowest at kc >= 256 in both runs (about 3-5% below 8x8).
   Possible cause: 5 loads per 16 FMAs, against 4 per 16 for 8x8.
   Untested.
4. 8x8 at kc=64 drops about 16% (92 vs 109), while 8x12 drops about 3% and
   4x16 about 1-2%. Each call loads and stores the whole C tile, so short
   kc amortizes that cost poorly. But simple counting (16 vectors of C
   against 1024 FMAs) suggests a cost of only a few percent for 8x8, so
   the observed drop is larger than my explanation accounts for. Untested
   candidates: call and loop setup, pipeline fill and drain, store-to-load
   dependencies on C between repeated calls.
5. The 4x speedup over ikj is consistent with the Day 2-4 hypothesis that
   ikj is limited by load/store operations around each FMA. It does not
   prove the mechanism, because the kernel also changed data layout.

## Answers
1. **8x8 vs ikj and vs peak?** About 4.1x ikj, 98% of theoretical peak at
   kc=256 (hot data).
2. **Why is kc=64 slower than kc=256 for 8x8?** C load/store overhead is
   spread over fewer k steps. The size of the drop is larger than simple
   counting predicts (see observation 4), so there may be other fixed costs.
3. **Which shape won?** 8x8 had the highest single value (109.34) but the
   shapes overlap within noise at kc >= 256. 4x16 was consistently lowest.
4. **Did the ikj hypothesis hold up?** Consistent, not proven. It would be
   contradicted if a version with the same data layout but C kept in memory
   ran just as fast.
5. **What stops it reaching 111 exactly?** Untested candidates: loop
   overhead, C load/store at the ends of each call, a sustained clock
   slightly below 3.48 GHz.

## Caveats
- Hot-cache, L1-resident data: an upper bound for the full GEMM, where
  packing, L2 traffic and edge tiles cost extra (Day 6 measures this).
- The 111 GFLOPS peak relies on an estimated clock.
- Benchmark C values accumulate over 100,000 calls and are not checked for
  correctness in the speed test. The correctness test covers that separately.

## What Day 6 tests
How much of the 109 GFLOPS survives when the kernel must be fed from large
matrices in memory (packing, cache blocking, edge tiles).
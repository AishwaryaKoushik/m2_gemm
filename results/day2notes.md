# Day 2 notes: loop reordering

## Setup
- Machine: MacBook Air M2, plugged in, Release build (-O3 -mcpu=native)
- Versions: naive_ijk vs reorder_ikj, FP32, square matrices
- Raw data: results/day2.txt, results/day2.csv

## Results

| N    | naive GFLOPS | ikj GFLOPS | speedup |
| ---- | ------------ | ---------- | ------- |
| 128  | 1.66         | 23.71      | 14.3x   |
| 256  | 2.32         | 27.88      | 12.0x   |
| 512  | 1.99         | 28.22      | 14.2x   |
| 1024 | 1.76         | 28.37      | 16.1x   |
| 2048 | 0.94         | 27.24      | 29.0x   |

All rows passed the correctness check. rel_error is identical for both
versions at each N (e.g. 2.03e-06 at N=2048).

## Compiler vectorization remarks (clang -Rpass=loop-vectorize)

    include/gemm.hpp:18:13: vectorization not beneficial (cost model)
    include/gemm.hpp:18:13: interleaving not beneficial (cost model)
    include/gemm.hpp:38:13: vectorized loop (width 4, interleaved count 4)
    include/gemm.hpp:61:13: vectorized loop (width 4, interleaved count 4)

Line mapping (from `grep -n "for (int" include/gemm.hpp`):
- line 18 = gemm_reference - inner k loop accumulates the dot product using double
- line 38 = gemm_naive - inner k loop accumulates the dot product using float
- line 61 = gemm_ikj - inner j loop updates the consecutive elements of C using a * B[k*N+j]

## Assembly check (count of `fmla.4s` vector multiply-adds)
- gemm_naive: 0
- gemm_ikj: 4

## Answers

1. **Why is naive stuck near the same GFLOPS at every size?**
   Its inner loop is a reduction into one variable `acc`; each add must
   wait for the previous one. Speed is set by the latency of the dependent
   chain, not by the matrix size. Every inner loop iteration moves down across
   every column of B. It skips a total of noOfCols*4 bytes every time. This is 
   very inefficient. (Hypothesis, to be measured on Day 4.)

2. **What changed about memory access between ijk and ikj?**
   In ijk the inner loop walks down a column of B (stride N floats), so
   nearly every access hits a new cache line. In ikj the inner loop walks
   along rows of B and C (stride 1), so every loaded cache line is fully used.

3. **How does vectorization relate to the speedup?**
   ___ (use the remarks: width 4 = 4 floats per NEON instruction, and
   explain why the naive reduction wasn't worth vectorizing)

4. **Why does ikj NOT slow down at large N?**
   B grows from 64 KB (N=128) to 16 MB (N=2048), yet speed stays ~28 GFLOPS.
   Stride-1 streaming is handled well by the M2's large caches and
   prefetchers, so cache capacity is not the limit here. The limit is that
   each vector FMA needs a load of B, a load of C and a store of C
   (3 memory ops per FMA). ~28 GFLOPS is roughly a quarter of the
   theoretical peak. (Hypothesis: fix by keeping C in registers, Day 5.)

5. **Why must C be zeroed in gemm_ikj?**
   The loop does `C += ...`, accumulating across k. Without zeroing, every
   warmup and timed run adds on top of the previous result. I tested this
   by removing the zeroing and the check printed FAIL.

## Why the errors are identical
Vectorizing ikj goes across j (independent outputs), so each C[i][j] still
adds its terms in the same k order as naive. Same operations in the same
order give the same rounding.

## Takeaways
- Loop order alone gave 12-29x with identical math.
- Two causes: stride-1 memory access and vectorizability.
- The naive loop was latency-bound; ikj is now limited by memory
  operations per FMA, not by cache size.
- Prediction made before measuring: tiling will help little. Test on Day 3.
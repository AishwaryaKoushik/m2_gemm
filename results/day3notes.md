# Day 3 notes: cache blocking (tiling)

## Setup
- Machine: MacBook Air M2, plugged in, Release build (-O3 -mcpu=native), FP32, single thread
- Versions: reorder-ikj (baseline) vs tiled with BLK = 16, 32, 64, 128, 256
- Raw data: results/day3.txt, results/day3.csv
- Cache sizes (results/system_info.txt): L1d = 131072 B (128 KB), L2 = 16777216 B (16 MB)

## Prediction (written before running)
- GFLOPS rises with tiling, then saturates at some block size.
- rel_error stays the same.
- Median time decreases.

## Results (GFLOPS)

| Version     | N=128 | N=256 | N=512 | N=1024 | N=2048 |
| ----------- | ----- | ----- | ----- | ------ | ------ |
| naive-ijk   | 2.81  | 2.19  | 1.95  | 1.81   | 0.86   |
| reorder-ikj | 32.94 | 27.30 | 27.94 | 27.44  | 26.89  |
| tiled_16    | 12.38 | 11.42 | 12.50 | 11.93  | 10.30  |
| tiled_32    | 15.21 | 13.74 | 15.42 | 14.37  | 12.93  |
| tiled_64    | 24.18 | 21.82 | 21.98 | 20.03  | 16.13  |
| tiled_128   | 32.24 | 26.00 | 26.68 | 22.93  | 18.96  |
| tiled_256   | 26.15 | 23.05 | 23.72 | 21.97  | 21.10  |

Speed relative to reorder-ikj (GFLOPS ratio):

| Version   | N=512 | N=2048 |
| --------- | ----- | ------ |
| tiled_16  | 45%   | 38%    |
| tiled_32  | 55%   | 48%    |
| tiled_64  | 79%   | 60%    |
| tiled_128 | 95%   | 70%    |
| tiled_256 | 85%   | 78%    |

![heatmap](day3_heatmap.png)

All rows passed the correctness check, and rel_error is identical across
all versions at each N (for example 2.03e-06 at N=2048).

## Observations
1. **Tiling never beat ikj.** The best tiled result at each N is below ikj,
   except N=128 where tiled_128 is a single tile (the whole matrix) and is
   effectively ikj with extra loops (32.24 vs 32.94, within noise).
2. **Within the tiled family, bigger blocks are faster.** GFLOPS rises from
   16 to 128 at every N, and at N=2048 the best is 256.
3. **Tiled versions get slower as N grows, while ikj stays flat.**
   tiled_128 falls from 32.2 (N=128) to 19.0 (N=2048). ikj stays near 27-28.
4. **N=128 results are noisy.** ikj at N=128 measured 23.7 on Day 2 and 32.9
   today, so differences of ~20% at this size (such as tiled_128 vs
   tiled_256, which are both a single tile) are not meaningful.
5. **Numerical results are unchanged.** Tiling keeps the k terms of each C
   element in the same increasing order, so rounding is identical.

## Answers

1. **Best block size at N=2048 and its working set?**
   Best is BLK=256 (21.10 GFLOPS). Working set is 12 x 256^2 = 786,432 B
   (768 KB) (ie, 3 blocks each of 256x256 and 4-byte floats each). 
   That exceeds L1 (128 KB), so the tiles live in L2 (16 MB).
   Smaller blocks fit in L1 but run slower, so fitting in L1 was not what
   decided the winner here.

2. **Why was tiled_16 slow?**
   Its working set (3 KB) fits in L1 easily, so cache capacity is not the
   issue. The inner j loop is only 16 floats (4 NEON vectors), so loop
   setup and exit costs are paid every 16 elements, and there are many tiny
   tiles with extra loop overhead. As BLK grows, that overhead is spread
   over more work, which is why GFLOPS rises with block size.

3. **Did tiling beat ikj?**
   No. At N=2048 the best tiled version (tiled_256, 21.1) is about 22%
   slower than ikj (26.9). This is far larger than the run-to-run noise
   (1-3% at N>=256). The only near-tie is N=128, where a 128 tile covers
   the whole matrix.

4. **Why does tiling help so little here?**
   Day 2 showed ikj is flat at ~28 GFLOPS regardless of N, so the cache was
   not its limit. The inner loop is limited by load/store operations per
   FMA (load B, load C, store C for each vector FMA), and a tile does not
   change that ratio. Tiling also adds a cost: it splits the k loop into
   N/BLK pieces, so each C tile is loaded and stored N/BLK times instead of
   once. This likely explains why tiled results fall as N grows (more k
   tiles). It is a hypothesis to check on Days 5-6.

5. **Was the prediction right?**
   Partly. Right: rel_error stayed identical, and within tiled versions
   GFLOPS rose with block size. Wrong: tiling did not increase GFLOPS
   relative to ikj, and median time went up rather than down. The
   assumption that ikj was cache-limited was wrong, so tiling had no problem
   to solve.

## Hypotheses to test next
- The inner loop is limited by load/store ops per FMA, not by cache
  or DRAM bandwidth (Day 4 measures peak compute and bandwidth; Day 5 keeps
  C in registers).
- Tiled rows are separated by N*4 bytes (8 KB at N=2048), which may cause
  cache-set conflicts and TLB misses. Packing tiles into contiguous
  buffers (Day 6) should fix this.

## Takeaway
Cache blocking alone does not help a loop that is limited by register-level
reuse. The next gain comes from the microkernel, not from tiling.
## Results

### Day 1: baseline and correctness (Apple M2 Air, FP32, single thread)

| N   | Median time (ms) | GFLOPS | Relative error | Check |
| --- | ---------------- | ------ | -------------- | ----- |
| 64  | 0.464            | 1.13   | 2.19e-07       | PASS  |
| 128 | 2.559            | 1.64   | 4.78e-07       | PASS  |
| 256 | 14.409           | 2.33   | 6.02e-07       | PASS  |
| 512 | 134.295          | 2.00   | 1.17e-06       | PASS  |

Established a working FP32 GEMM baseline and benchmark harness, validating results against a double-precision reference. After fixing the initial correctness failure (relative error 5e-01), all tested sizes passed the 1e-04 error tolerance, with relative errors below 1.2e-06. Baseline performance ranged from 1.13 to 2.33 GFLOPS.

### Day 2: loop reordering (Apple M2 Air, FP32, single thread)

| N    | naive_ijk GFLOPS | reorder_ikj GFLOPS | speedup | rel_error |
| ---- | ---------------- | ------------------ | ------- | --------- |
| 128  | 1.66             | 23.71              | 14.3x   | 4.78e-07  |
| 256  | 2.32             | 27.88              | 12.0x   | 6.02e-07  |
| 512  | 1.99             | 28.22              | 14.2x   | 1.17e-06  |
| 1024 | 1.76             | 28.37              | 16.1x   | 1.53e-06  |
| 2048 | 0.94             | 27.24              | 29.0x   | 2.03e-06  |

Swapping the loop order from i-j-k to i-k-j gives a 12-29x speedup with identical results. The naive inner loop is a dependent reduction with a strided walk down B. The reordered loop is stride-1 and compiler auto-vectorized (NEON, width 4). ikj stays flat at ~28 GFLOPS across all sizes, so the cache is not its bottleneck; the next step is to keep C in registers.

### Day 3: cache blocking (M2 Air, FP32, single thread)

| Version     | N=512 | N=1024 | N=2048 |
| ----------- | ----- | ------ | ------ |
| reorder-ikj | 27.94 | 27.44  | 26.89  |
| tiled_16    | 12.50 | 11.93  | 10.30  |
| tiled_32    | 15.42 | 14.37  | 12.93  |
| tiled_64    | 21.98 | 20.03  | 16.13  |
| tiled_128   | 26.68 | 22.93  | 18.96  |
| tiled_256   | 23.72 | 21.97  | 21.10  |

![heatmap](results/day3_heatmap.png)

Simple tiling did not beat the untiled ikj loop at any size. The best tile
at N=2048 (256) reaches 21.1 GFLOPS vs 26.9 for ikj. ikj already streams
memory in stride-1 order and runs flat across sizes, so the cache was not
its bottleneck. Tiling also splits the k loop, which makes C get reloaded
N/BLK times. The limit is load/store operations per FMA, which tiles do not
change. The next step is a register-blocked NEON microkernel with packed
operands. Details: [results/day3_notes.md](results/day3_notes.md).

### Day 4: machine limits (M2 Air)

| Measurement                                 | Result                                                |
| ------------------------------------------- | ----------------------------------------------------- |
| Single-core FP32 NEON peak                  | 99.1 GFLOPS (needs about 16 independent accumulators) |
| Theoretical peak (32 FLOP/cycle x 3.48 GHz) | 111 GFLOPS (measured is 89%)                          |
| Memory bandwidth, 1 thread                  | 72 GB/s                                               |
| Memory bandwidth, 4 threads                 | 71 GB/s (no scaling)                                  |
| Roofline ridge point (1 core)               | 1.4 FLOP/byte                                         |

![fma curve](results/day4_fma_curve.png)

GFLOPS doubles with each doubling of accumulators up to 16, then plateaus.
Past about 28 accumulators it halves, probably from register spilling (32
NEON registers). One core already saturates memory bandwidth, so extra
threads add nothing. At N=2048, reorder-ikj reaches 27% of the measured
single-core peak, tiled_256 21%, and the naive loop 0.9%. Hypothesis for
Day 5: ikj is limited by load/store operations around each FMA.
Details: [results/peak.md](results/peak.md).


### Day 5: NEON microkernels (M2 Air, FP32, single core, hot L1-resident data)

| Kernel | kc=64  | kc=256 | kc=512 |
| ------ | ------ | ------ | ------ |
| 8x8    | 91.97  | 109.34 | 107.65 |
| 8x12   | 103.77 | 106.59 | 107.71 |
| 4x16   | 104.49 | 103.95 | 102.33 |

GFLOPS, second of two runs (run-to-run difference 0-4%). The best result,
8x8 at kc=256, is 98% of the 111 GFLOPS theoretical peak and about 4x the
auto-vectorized `ikj` loop. The three shapes are within about 7% of each
other at kc >= 256. These are hot-cache kernel numbers, not full-GEMM
performance; Day 6 measures the full pipeline.
Details: [results/day5_notes.md](results/day5notes.md).

### Day 6: packed BLIS-style GEMM (M2 Air, FP32, single thread)

| Version     | N=512 | N=1024 | N=2048 |
| ----------- | ----- | ------ | ------ |
| reorder-ikj | 28.07 | 27.67  | 26.78  |
| blis_8x8    | 94.97 | 98.72  | 90.31  |
| blis_8x12   | 96.67 | 99.93  | 100.03 |

The full packed GEMM reaches 100 GFLOPS at N=2048 (90% of the 111 GFLOPS estimated
theoretical peak, 3.7x the auto-vectorized `ikj`), keeping about 93% of the hot-cache
microkernel speed. Correctness was checked against a double-precision reference on
10 shapes (including non-multiples of the tile sizes) plus a small-blocking stress test.
Single run, untuned blocking.
Details: [results/day6_notes.md](results/day6_notes.md).
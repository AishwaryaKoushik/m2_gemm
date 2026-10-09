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

| N    | naive_ijk GFLOPS | reorder_ikj GFLOPS | speedup |
| ---- | ---------------- | ------------------ | ------- |
| 128  | 1.66             | 23.71              | 14.3x   |
| 256  | 2.32             | 27.88              | 12.0x   |
| 512  | 1.99             | 28.22              | 14.2x   |
| 1024 | 1.76             | 28.37              | 16.1x   |
| 2048 | 0.94             | 27.24              | 29.0x   |

Swapping the loop order from i-j-k to i-k-j gives a 12-29x speedup with identical results. The naive inner loop is a dependent reduction with a strided walk down B. The reordered loop is stride-1 and compiler auto-vectorized (NEON, width 4). ikj stays flat at ~28 GFLOPS across all sizes, so the cache is not its bottleneck; the next step is to keep C in registers.
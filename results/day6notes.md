## Day 6 — Packed BLIS-Style GEMM

### Objective

Extend the Day 5 NEON microkernels into a complete, single-threaded FP32 GEMM implementation using hierarchical cache blocking and operand packing.

The goal is to improve data reuse and reduce memory-access overhead while retaining the computational efficiency of the register-blocked microkernels.

### Implementation

Implemented a BLIS-style five-loop GEMM structure with three levels of blocking:

| Parameter | Value | Description                      |
| --------- | ----: | -------------------------------- |
| MC        |   128 | Rows of A processed per block    |
| KC        |   256 | Reduction dimension per block    |
| NC        |  1024 | Columns of B processed per block |

**Operand packing**

- `pack_A<MR>` packs MR-row panels of A into a reduction-major layout: `Ap[k * MR + i]`.
- `pack_B<NR>` packs NR-column panels of B into a reduction-major layout: `Bp[k * NR + j]`.
- Packed panels provide contiguous operand data in the layout expected by the microkernels.
- Incomplete panels are zero-padded to support arbitrary matrix dimensions.

**Microkernel integration**

- Integrated the 8×8 and 8×12 NEON microkernels into the same templated GEMM implementation.
- Full MR×NR output tiles are accumulated directly into C.
- Incomplete output tiles use a temporary MR×NR buffer; only valid elements are accumulated back into C.
- C is initialized once before the KC loop, preserving partial results across reduction blocks.

**Memory management**

- Introduced 128-byte-aligned buffers for packed A and B.
- Buffer capacity is sized for the configured MC/KC/NC blocks.
- The current implementation uses local buffer objects for each GEMM invocation.

### Correctness

Validated both microkernel configurations against a reference GEMM.

- Default blocking (MC=128, KC=256, NC=1024): 10 test shapes per kernel.
- Small blocking (MC=36, KC=50, NC=60): 4 test shapes per kernel.
- Tested rectangular matrices, dimensions not divisible by MR/NR, and matrices requiring multiple cache blocks.
- All 28 kernel/shape combinations passed.
- Maximum observed relative error: `7.98e-07` (acceptance threshold: `1e-4`).

The small-blocking tests exercise repeated MC/KC/NC iterations and edge handling across block boundaries.

### Performance

**Apple M2 | FP32 | Single-threaded | Release build (`-O3 -mcpu=native`)**

| Implementation |     N=256 |     N=512 |    N=1024 |     N=2048 |
| -------------- | --------: | --------: | --------: | ---------: |
| `ikj`          |     27.71 |     28.07 |     27.67 |      26.78 |
| `BLIS 8×8`     |     83.89 |     94.97 |     98.72 |      90.31 |
| `BLIS 8×12`    | **88.15** | **96.67** | **99.93** | **100.03** |

*GFLOPS. Values are from a single benchmark run.*

The reference peak is estimated at 111 GFLOPS (32 FP32 FLOPs/cycle at approximately 3.48 GHz).

### Results and Observations

1. **100.03 GFLOPS at N=2048** with the 8×12 microkernel, approximately 90.1% of the estimated peak.
2. **Up to 3.74× speedup** over the original `ikj` implementation.
3. The 8×12 kernel outperformed the 8×8 kernel at every tested matrix size, with the largest difference at N=2048 (100.03 vs. 90.31 GFLOPS).
4. The 8×8 kernel's performance dropped at N=2048 compared with N=1024, while the 8×12 kernel maintained approximately 100 GFLOPS. The cause remains under investigation.
5. The complete GEMM retains approximately 92.8% of the Day 5 L1-resident microkernel throughput (100.03 vs. 107.75 GFLOPS). Unlike the isolated microkernel benchmark, this measurement includes packing, blocking, buffer allocation, and output initialization.

### Benchmark Configuration

- Matrix sizes: 256, 512, 1024 and 2048.
- Correctness checked against a reference implementation.
- Warm-up iterations followed by repeated timed executions.
- Median execution time used for GFLOPS calculation.
- Results recorded in `results/day6.csv`.

### Limitations

- MC/KC/NC are initial blocking parameters and have not been tuned.
- Performance figures are from a single run; repeated measurements are needed to establish stability.
- The 111 GFLOPS peak is estimated rather than directly measured.
- Packing overhead has not been isolated from total GEMM execution time.
- The implementation is single-threaded.


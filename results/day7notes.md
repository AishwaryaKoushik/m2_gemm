## Day 7 — GEMM Performance Analysis and Blocking Parameter Tuning

### Objective

Day 6 established a complete, single-threaded BLIS-style GEMM implementation using packed operands, hierarchical cache blocking, and ARM NEON microkernels.

Day 7 focused on characterizing and tuning the performance of the complete GEMM implementation.

The experiments investigated:

- Run-to-run performance variability and the reproducibility of the 8×8 kernel's performance drop at N=2048.
- The contribution of operand packing to total execution time.
- The sensitivity of GEMM throughput to MC, KC, and NC blocking parameters.
- Whether tuned configurations produced measurable improvements over the original defaults.

The goal was to distinguish genuine performance improvements from benchmark noise.

### 1. Benchmark Infrastructure

Extended `gemm_blis` with a compile-time `PACK_ONLY` template parameter:

```cpp
template <int MR, int NR, KernelFn KERN, bool PACK_ONLY = false>
```

This introduced two execution modes:

- **Full GEMM:** Performs operand packing and executes the corresponding NEON microkernel.
- **Pack-only:** Executes the packing loops while skipping all microkernel calls through `if constexpr`.

The pack-only implementation consumes packed values through a final output update to prevent the compiler from eliminating the packing operations.

Additional changes:

- Introduced persistent, 128-byte-aligned packing buffers using static `AlignedBuf` objects, allowing allocated capacity to be reused across benchmark invocations.
- Preserved the existing hierarchical packing order and edge handling.
- Added `bench/tune_bench.cpp`, a dedicated benchmark harness with separate modes for noise analysis, packing measurements, MC/KC sweeps, NC sweeps, and final comparisons.

### 2. Experimental Methodology

All experiments were conducted on an Apple M2 using FP32, single-threaded execution, and a Release build (`-O3 -mcpu=native`).

To improve measurement reliability:

- Added a burn-in phase using repeated 1024×1024 GEMM operations before benchmarking.
- Used warm-up iterations before timed executions.
- Used median execution times to reduce sensitivity to individual outliers.
- Interleaved measurements where applicable to reduce systematic bias from changing system conditions.
- Validated benchmark outputs against a reference implementation using a relative-error threshold of `1e-4`.

The final comparison used three interleaved rounds per matrix size, with five timed runs per configuration. Run-to-run spread was calculated as:

`(maximum - minimum) / median × 100`

A tuning improvement was considered meaningful only if it exceeded the observed measurement variability.

### 3. Run-to-Run Stability

Repeated measurements were performed for both microkernels at N=1024, 1536, 2000, 2048, and 2056.

The purpose was to determine whether the 8×8 kernel's performance drop at N=2048, observed during Day 6, was reproducible.

The 8×8 kernel consistently achieved approximately 98 GFLOPS at N=2048 across all three repetitions. The earlier performance drop did not reproduce.

However, other measurements exhibited noticeable variability, including an isolated 8×12 result of 79.92 GFLOPS at N=2048 despite passing correctness validation.

**Observation:** A single benchmark run is insufficient to establish a performance regression or improvement. Repeated and interleaved measurements are necessary to distinguish genuine changes from system-level variability.

Detailed measurements: `results/day7_noise.csv` and `results/day7_noise.txt`.

### 4. Operand Packing Analysis

Used the `PACK_ONLY` execution mode to estimate the contribution of operand packing to total GEMM execution time.

The estimated packing-path share decreased with increasing matrix size:

- Approximately 10–11% at N=256.
- Approximately 5.7–5.8% at N=512.
- Approximately 2.9–3.3% at N=1024.
- Approximately 2.6–2.8% at N=2048.

This indicates that packing becomes a relatively small component of total execution time as the computational workload grows.

**Observation:** Operand packing is not the dominant performance bottleneck for larger matrices in the current implementation.

**Measurement caveat:** Pack-only execution still includes output initialization, loop control, and a final packed-value consumption operation. The measured percentage is therefore an estimate of packing-path cost, not an exact decomposition of packing instructions alone.

Detailed measurements: `results/day7_pack.csv` and `results/day7_pack.txt`.

### 5. Cache Blocking Parameter Sweeps

Investigated the sensitivity of GEMM throughput to the three hierarchical blocking parameters.

**MC/KC sweep**

At N=2048, evaluated:

- MC: 64, 96, 128, 192, 256, 384.
- KC: 64, 128, 192, 256, 320, 384, 512.

The NC parameter was held at its default value of 1024.

The 8×8 kernel reached approximately 100 GFLOPS across several configurations, while the 8×12 kernel achieved a maximum observed 102.6 GFLOPS at MC=192 and KC=512.

The results showed broad performance plateaus rather than a sharply defined optimum. Several neighboring configurations delivered comparable throughput, while some combinations exhibited noticeable performance dips.

**NC sweep**

With MC=128 and KC=256 held constant, evaluated NC values of 252, 504, 1008, 1020, 1024, 2040, and 2048.

The best observed result was 102.2 GFLOPS with the 8×12 kernel at NC=2048, compared with 100.7 GFLOPS at the default NC=1024 in this experiment.

Larger NC values generally performed better in this sweep, although the response was not strictly monotonic.

**Observation:** Cache-blocking parameters influence throughput, but the performance landscape contains broad plateaus and configuration-dependent variations. The best individual measurement should not automatically be treated as the optimal configuration.

Detailed measurements and visualizations:

- `results/day7_sweep_8x8.csv`
- `results/day7_sweep_8x12.csv`
- `results/day7_nc.csv`
- `scripts/plot_sweep.py`

### 6. Default versus Tuned Configuration

Based on the parameter sweeps, evaluated a candidate configuration against the original defaults.

| Parameter | Default | Candidate |
| --------- | ------: | --------: |
| MC        |     128 |       128 |
| KC        |     256 |       320 |
| NC        |    1024 |      1024 |

The comparison covered N=256, 512, 1024, 2000, and 2048 for both microkernels.

The candidate configuration produced small improvements in some cases, particularly for the 8×8 kernel at N=1024 (+2.5%). However, at N=2048, the 8×8 kernel improved by only 1.1%, while the 8×12 kernel regressed by 0.9%.

These changes were comparable to or smaller than the observed run-to-run spread in several measurements. The candidate also showed a substantial regression and higher variability for the 8×8 kernel at N=256.

**Conclusion:** KC=320 did not establish a reliable overall improvement over the default KC=256 configuration. The original blocking parameters were already operating near a performance plateau.

Detailed measurements: `results/day7_final.csv`, `results/day7_final.txt`, and `results/day7_final_nc1024.txt`.

### 7. Results and Key Takeaways

Day 7 established a more rigorous performance characterization and tuning workflow for the complete GEMM implementation.

Key findings:

1. **Measurement reliability:** The Day 6 8×8 performance drop at N=2048 did not reproduce. Repeated measurements exposed variability that could otherwise be mistaken for an optimization effect.
2. **Packing overhead:** The estimated packing-path share decreased to approximately 2.6–2.8% at N=2048, making it a relatively small component of large-matrix execution time.
3. **Blocking sensitivity:** MC, KC, and NC influence throughput, but the sweeps revealed broad performance plateaus rather than one universally optimal configuration.
4. **Tuning validation:** The candidate KC=320 configuration did not produce a consistent improvement over the defaults.
5. **Engineering outcome:** Established a repeatable benchmarking methodology using burn-in, warm-ups, medians, interleaved comparisons, correctness checks, and run-to-run spread analysis.

The main outcome was not a large increase in peak GFLOPS, but a better understanding of where execution time is spent, how blocking parameters affect performance, and how to determine whether an apparent improvement is actually measurable.

### Limitations

- Experiments were conducted on a single Apple M2 machine.
- The fanless system's temperature and operating frequency were not directly recorded.
- Pack-only timing includes output initialization and loop overhead.
- The MC/KC sweep used three measurements per configuration; small differences should not be treated as definitive.
- The NC sweep and final comparison were separate experiments and do not establish a globally optimal combination of MC, KC, and NC.
- Tuning was performed at N=2048 for the parameter sweeps, so the results may not generalize to all matrix sizes.
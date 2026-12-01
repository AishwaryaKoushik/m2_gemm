# Day 9 notes: baselines and roofline

## What this day is about
Days 1-8 produced a BLIS-style FP32 matrix multiply (GEMM, C = A x B) for an Apple M2. Day 9 answers
"is that any good?" by comparing it with two reference libraries and placing every version on one
roofline plot:

- **OpenBLAS**: a mature open-source BLAS. Its build here uses a generic ARM NEON kernel, so it is a
  fair "NEON-only" yardstick.
- **Apple Accelerate**: Apple's own BLAS. Expected to be far faster, and the interesting question is why.



## Setup
- MacBook Air M2 (4 performance + 4 efficiency cores, fanless), plugged in, Release build, FP32, row-major
- `bench/baseline_openblas.cpp` takes the thread count as an argument and sets it in code with
  `openblas_set_num_threads`. `bench/baseline_accelerate.cpp` has no in-code thread control.
  Shared timing/checking code is in `include/baseline_common.hpp`.
- Both call `cblas_sgemm(RowMajor, NoTrans, NoTrans, M, N, K, 1.0, A, K, B, N, 0.0, C, N)`
- Timing: 2 warmups, median of 9 / 5 / 3 runs (small / medium / large N)
- Correctness: an independent check against the double-precision reference at n=257 (C pre-filled with
  garbage so a missing write is caught), then each size compared with a golden copy from this project's
  multithreaded GEMM. All rows passed (rel_error 0 to 3.1e-06).
- OpenBLAS build string: `OpenBLAS 0.3.34 DYNAMIC_ARCH NO_AFFINITY USE_OPENMP neoversen1`
- Raw data: `day9_*.txt` / `day9_*.csv`


## Thread-count verification (the main lesson)

| Run           | How the cap was set                   | `time` result                        | Conclusion                           |
| ------------- | ------------------------------------- | ------------------------------------ | ------------------------------------ |
| OpenBLAS "1T" | env var `OPENBLAS_NUM_THREADS=1`      | 549% CPU (user 16.00 s, real 2.94 s) | cap **not** honored, ~5.5 cores busy |
| OpenBLAS 1T   | `openblas_set_num_threads(1)` in code | 110% CPU (user 9.62 s, real 8.80 s)  | cap honored                          |
| Accelerate    | env var `VECLIB_MAXIMUM_THREADS=1`    | 164% CPU (user 3.32 s, real 2.16 s)  | cap only partly honored              |

- The OpenBLAS build uses OpenMP, which likely explains why its env var was ignored. This is a probable
  cause; `OMP_NUM_THREADS` was not tried.
- The first OpenBLAS runs tagged 1T, 4T and 8T all used the env var. Their results are nearly identical
  (e.g. 474-479 GFLOPS at N=4096), which fits one uncontrolled thread count. They are **default-threaded
  runs, not thread-count comparisons**, and are reported below only as such
  (renamed `day9_openblas_envvar_*`). The 4T and 8T runs were not timed, so their actual CPU use is unknown.
- The only verified single-thread OpenBLAS run printed `openblas threads=1` and was checked with `time`.
- Accelerate's thread count could not be controlled, so it is reported as observed (~1.6 cores of CPU time).

## Results

### This project (Day 8 scaling run, speedup is against its own 1-thread run)

| N    | 1 thread | 4 threads | 8 threads (4P + 4E) | 8T speedup |
| ---- | -------- | --------- | ------------------- | ---------- |
| 1024 | 94.1     | 365.5     | 422.3               | 4.49x      |
| 2048 | 100.9    | 366.3     | 367.1               | 3.64x      |
| 4096 | 94.5     | 330.9     | 419.8               | 4.44x      |

- Best multithreaded result: 422.3 GFLOPS (N=1024, 8T). The 4.44x at N=4096 is against the multithreaded
  code's own 1-thread run (94.5); against the Day 6 single-thread code (97.8) it is 4.29x.
- At N=2048, 8 threads give no gain over 4 (367.1 vs 366.3). At N=1024 and 4096 they help (+16%, +27%).
  Untested causes: only 16 row blocks at N=2048 (uneven work), slower E-cores, thermals.
- Zero difference from the single-thread result (diff 0.00e+00, IDENTICAL) at T=2, 4, 8 on 1023^3.

### Baselines (GFLOPS)

| Implementation                        | N=1024          | N=2048          | N=4096          | Threads                            |
| ------------------------------------- | --------------- | --------------- | --------------- | ---------------------------------- |
| OpenBLAS, verified 1 thread           | 98.9            | 104.0           | 103.2           | 1 (110% CPU)                       |
| OpenBLAS, env-var runs (uncontrolled) | 193-259         | 304-334         | 473-479         | several (549% observed on one run) |
| Accelerate, default                   | 1273.6          | 1096.9          | 1058.4          | not controlled                     |
| Accelerate, cap requested (two runs)  | 1298.0 / 1313.4 | 1152.6 / 1190.4 | 1072.8 / 1090.2 | ~1.6 cores observed                |

Accelerate varies by up to ~8% between runs at the same N, and more at N=256 (805-1082).

## Single thread: this project vs OpenBLAS

| N    | This project (Day 6) | This project (Day 8, `day6_1T`) | OpenBLAS 1T | Ratio (Day 8 / OpenBLAS) |
| ---- | -------------------- | ------------------------------- | ----------- | ------------------------ |
| 256  | 88.2                 | 93.7                            | 71.0        | 1.32x                    |
| 512  | 96.7                 | 97.2                            | 88.5        | 1.10x                    |
| 1024 | 99.9                 | 100.2                           | 98.9        | 1.01x                    |
| 2048 | 100.0                | 100.6                           | 104.0       | 0.97x                    |
| 4096 | -                    | 97.8                            | 103.2       | 0.95x                    |

- The verified OpenBLAS numbers sit just under the single-core NEON ceiling (~109-111 GFLOPS), as they
  should. A value well above 111 would have meant the cap was not holding.
- At N >= 1024 this project is within about 5% of OpenBLAS. My run-to-run noise is up to 6-8%, so the
  honest wording is "comparable", not "slower".
- At N = 256-512 this project is ahead. Plausible cause: OpenBLAS's fixed overhead (OpenMP setup, its own
  packing) is a larger share of small problems. Untested.
- OpenBLAS ran in a different session from my numbers, so thermal state differs.
- Blocking was left at the defaults (MC=128, KC=256, NC=1024). Day 7's sweep showed a plateau of ~98-102
  GFLOPS where retuning gains were within noise, and packing costs ~2.6% of runtime at N=2048.

## Multithreaded: this project vs OpenBLAS (indicative only)
Thread counts are not matched, so this is not a controlled comparison.

| N    | This project, 8T | OpenBLAS, env-var runs | Ratio     |
| ---- | ---------------- | ---------------------- | --------- |
| 1024 | 422.3            | 193-259                | ~1.6-2.2x |
| 2048 | 367.1            | 304-334                | ~1.1-1.2x |
| 4096 | 419.8            | 473-479                | ~0.88x    |

The OpenBLAS runs used an unknown number of threads (about 5.5 cores on the one run that was timed).
This project is ahead at mid sizes and about 12% behind at N=4096. A matched comparison needs OpenBLAS
controlled through `OMP_NUM_THREADS` or an OpenMP-aware setting, which was not done.

## Accelerate
- 0.8-1.3 TFLOPS across N=256-4096, roughly 10x a single core's NEON ceiling (109-111 GFLOPS).
- With ~1.6 cores of CPU time observed, even perfect NEON on 1.6 cores would give at most ~180 GFLOPS.
  A result about 6x above that is **consistent with** the arithmetic running on separate matrix hardware.
  This is an inference: Apple does not document the mechanism and nothing here isolated it.
- Because the cap was only partly honored, I cannot say how Accelerate scales with thread count.
- Fractions at N=2048: this project is ~9% of Accelerate single-threaded (100.9 / ~1100-1150) and ~33%
  with 8 threads (367.1 / ~1100-1150). Best multithreaded (422.3) is about a third of Accelerate's best
  (~1300). NEON alone does not close this gap.

## Roofline
- Plots: `day9_roofline.png`, `day9_comparison.png`
- Ceilings: ~109 GFLOPS per core (best measured microkernel, Day 5), 72 GB/s (STREAM triad, Day 4), ridge
  point ~1.5 FLOP/byte.
- The x-axis is an **ideal-traffic model**: with perfect reuse, intensity is N/6 FLOP/byte (~341 at
  N=2048). Every version therefore sits at the same x position, right of the ridge point, and the plot's
  value is the vertical gaps. Real DRAM traffic was not measured, and the naive loops really move more
  data than the model says.
- Traffic estimate for this GEMM at N=2048: ~300 MB if C were never cached, about 57 FLOP/byte. That needs
  ~2 GB/s at 100 GFLOPS and ~7 GB/s at 400 GFLOPS, against 72 GB/s measured. This suggests bandwidth is not
  the limit, but it is a model, and C partly lives in the 16 MB L2.

## Answers
1. **Single-thread vs OpenBLAS:** 0.95-0.97x at N >= 2048, 1.01x at 1024, 1.1-1.3x at N <= 512.
2. **Multithreaded vs OpenBLAS:** not matched. Indicative: ahead at N=1024-2048, ~0.88x at N=4096.
3. **Does Accelerate exceed the NEON ceiling?** Yes, by ~10x on ~1.6 cores of CPU time. Consistent with
   dedicated matrix hardware (inference).
4. **My best as a fraction of Accelerate's:** about 1/3 multithreaded, about 1/11 single-thread.
5. **Is bandwidth a limit?** Probably not, per the traffic model (estimate).
6. **Prediction right?** Not applicable (none recorded).

## Caveats
- Own-code and baseline numbers come from different sessions and thermal states.
- Sustained load (Day 8, 4 threads, N=4096, 60 runs): about 320 GFLOPS over the first four iterations and
  about 282 over the last ten, a ~12% drop with a one-off dip to 164. Short benchmark runs may therefore
  read slightly higher than sustained throughput.
- Accelerate's thread cap is not controllable and its internals are undocumented.
- OpenBLAS multithreaded runs have an uncontrolled thread count, and the OpenBLAS kernel is a generic
  Neoverse N1 one, so it is not necessarily the best possible Arm BLAS on an M2.
- Roofline x-position is a model. Golden-copy checks are not independent double-precision checks (apart
  from n=257).
- Fanless chassis: transient dips of up to ~20% in single runs (Day 7).

## Takeaways
- A thread cap you have not verified is not a cap: the OpenBLAS env var silently did nothing, and checking
  `user` against `real` in `time` caught it.
- The matched single-thread
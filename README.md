# m2-gemm: FP32 matrix multiplication on Apple M2, from a naive loop to a BLIS-style kernel

A from-scratch C++17 implementation of matrix multiplication (GEMM, `C = A × B`)
for an Apple M2 (MacBook Air, 4 performance + 4 efficiency cores). Each optimization stage was
measured, explained against the hardware, and checked for correctness. The project ends with
comparisons against OpenBLAS and Apple's Accelerate framework.

GEMM is the core operation behind linear layers, attention and convolutions, so it is a compact way
to study how an ML workload meets hardware: memory hierarchy, SIMD, latency hiding, parallelism and
dedicated matrix units.

## Headline results

| What                                                              | Result                                                |
| ----------------------------------------------------------------- | ----------------------------------------------------- |
| Naive triple loop → loop reordering + auto-vectorization (N=2048) | 0.86 → 26.9 GFLOPS (~31×)                             |
| Simple cache tiling vs the untiled loop (N=2048)                  | ~22% *slower* (21.1 vs 26.9 GFLOPS)                   |
| NEON microkernel, L1-resident data (hot-cache)                    | 107.75 GFLOPS (~97% of the estimated 111 GFLOPS peak) |
| Full single-thread BLIS-style GEMM (N=2048)                       | ~100 GFLOPS (3.7× the auto-vectorized loop)           |
| Multithreaded, 8 threads (4 P + 4 E cores), N=4096                | 419.79 GFLOPS (4.44× over its own 1-thread run)       |
| Single-thread OpenBLAS, thread count verified (N=2048)            | 104 GFLOPS (this project: ~96-97% of it)              |
| Apple Accelerate (N=1024-4096)                                    | ~1.05-1.3 TFLOPS on about 1.6 cores of CPU time       |

The 107.75 figure is microkernel throughput on L1-resident data. It is an upper bound, not full-GEMM
performance. The "111 GFLOPS peak" is an estimate: 32 FLOP/cycle × 3.48 GHz, where the clock is
inferred from a dependent-FMA chain that assumes a 4-cycle latency.

## Where to find details

Each day has its own notes file with predictions, full tables, caveats and untested hypotheses.
Raw outputs (`.txt`, `.csv`) and plots are in `results/`.

| Day | Topic                                     | Notes                  |
| --- | ----------------------------------------- | ---------------------- |
| 1   | Harness, correctness checking             | `results/day1notes.md` |
| 2   | Loop reordering, auto-vectorization       | `results/day2notes.md` |
| 3   | Cache tiling (negative result)            | `results/day3notes.md` |
| 4   | Peak FLOPS and memory bandwidth           | `results/day4notes.md` |
| 5   | NEON microkernels                         | `results/day5notes.md` |
| 6   | Packing and BLIS loop nest                | `results/day6notes.md` |
| 7   | Noise, packing cost, blocking sweeps      | `results/day7notes.md` |
| 8   | Multithreading, scaling, sustained load   | `results/day8notes.md` |
| 9   | OpenBLAS / Accelerate baselines, roofline | `results/day9notes.md` |

## Method

- **Correctness first.** Every version is checked against a double-precision reference using
  relative error (a threshold of 1e-4 sits well above float rounding noise of about 1e-7 to 1e-6 and
  far below real bugs). Each check pre-fills C with garbage so missing writes are caught. Each stage
  was also broken on purpose once, to confirm the checker fails when it should.
- **Odd shapes.** Sizes that are not multiples of the tile sizes (7, 9, 257, 513, 1023, non-square)
  exercise the edge paths. A small-blocking stress test (MC=36, KC=50, NC=60) forces every loop to
  run several times with partial strips.
- **Timing.** Warmup runs, then the median of N runs. Changes are only called real when they exceed
  the measured run-to-run spread.
- **Hypotheses are labelled.** A cause is called "untested" unless an experiment isolated it.

## Hardware and conventions

- Apple M2 (MacBook Air, fanless), 4 P-cores + 4 E-cores. 128 KB L1d per P-core, 16 MB shared L2
  (P-cluster), 128-byte cache lines (`results/system_info.txt`).
- NEON: 128-bit registers (4 floats), 32 registers. Theoretical single-core peak is
  4 FMA units × 4 lanes × 2 FLOP = 32 FLOP/cycle.
- FP32, row-major, square matrices for benchmarks. macOS cannot pin threads to cores, so QoS hints
  are used to prefer P-cores.

## Implementation, stage by stage

### 1. Harness (`include/matrix.hpp`, `timer.hpp`, `gemm.hpp`)
A 128-byte-aligned row-major `Matrix`, a median timer, GFLOPS (`2·M·N·K / seconds`), a double-precision
reference, and a relative-error checker. Versions are held in a function-pointer table, so adding a
stage is one line. A first run that failed the check (relative error 0.5) confirmed the checker works.

### 2. Loop reordering (`gemm_ikj`)
Changing `i-j-k` to `i-k-j` made the inner loop stride-1 and let clang auto-vectorize it
(confirmed with `-Rpass=loop-vectorize` and by counting `fmla.4s` in the assembly). The naive loop
stays near 2 GFLOPS at every size, consistent with a dependent reduction (each add waits for the
previous one) plus strided access to B. Reordering gave a 12-29× speedup with identical rounding.

### 3. Cache tiling (`gemm_tiled<BLK>`), a negative result
Tiling with block sizes 16 to 256 never beat the untiled loop (best at N=2048: 21.1 vs 26.9 GFLOPS).
The untiled loop was already flat at ~28 GFLOPS from N=128 to N=2048, so cache capacity was not its
limit. Consistent with the data: the inner loop does a load of B, a load of C and a store of C per
vector FMA, and tiling does not change that ratio while adding C reloads across k-tiles. This pointed
the design toward register-level reuse.

### 4. Measuring the machine (`bench/peak.cpp`, `bench/stream.cpp`)
- **FMA throughput:** performance doubled with each doubling of independent accumulators up to 16,
  then plateaued near 99-103 GFLOPS. With 4 units and ~4-cycle latency, about 16 chains are needed
  to hide latency.
- **Register limit:** throughput roughly halved at 32 and 36 accumulators, consistent with spilling
  past the 32 NEON registers. The spill itself is a hypothesis; the stack-access check was not completed.
- **Bandwidth:** STREAM triad gave ~72 GB/s from a single thread, with no further scaling from 2 or
  4 threads. Together these give a roofline ridge point of about 1.5 FLOP/byte.

### 5. NEON microkernels (`include/microkernel.hpp`)
Register-blocked 8×8, 8×12 and 4×16 kernels using lane-indexed FMA (`vfmaq_laneq_f32`). The C tile
stays in registers for the whole k loop and is loaded and stored once per call. On L1-resident data
they reach about 102-109 GFLOPS, and the assembly shows the expected `fmla.4s` counts (16 / 24 / 16
per k step). Results above the Day 4 FMA measurement showed that benchmark had under-measured the
hardware, so the estimated 111 GFLOPS is used as the ceiling.

### 6. Packing and BLIS-style loop nest (`include/blis.hpp`)
The GotoBLAS/BLIS structure: five loops (`jc, pc, ic, jr, ir`), packing of A and B into micro-panels
laid out exactly as the microkernel reads them, zero-padded edge strips, and partial C tiles routed
through a scratch tile. The full GEMM reaches ~100 GFLOPS at N=2048, about 93% of hot-cache kernel
speed. Because k is accumulated in blocks, rounding differs slightly from the untiled loop and is
typically slightly *more* accurate.

### 7. Measuring and tuning (`bench/tune_bench.cpp`)
- **Packing cost:** about 2.6% of runtime at N=2048 (isolated pack-only build, an estimate), and
  about 11% at N=256 (uncertain, probable cold-start effect).
- **A Day 6 anomaly did not reproduce:** the 8×8 kernel's dip at N=2048 was not seen in three
  interleaved reruns (98.1 GFLOPS each). The cause is unidentified and most likely transient
  (noise or thermals); a power-of-two stride explanation was not supported.
- **Blocking sweeps (MC × KC, NC):** a plateau around 98-102 GFLOPS. The only structured signal was
  a slight edge for KC=512 (about 2%), but a default-vs-tuned comparison showed no gain clearly
  above the run-to-run spread (up to ~20% in single runs), so the default blocking was kept.

### 8. Multithreading (`include/blis_mt.hpp`)
- Per-thread packed-A buffers, one shared packed-B filled cooperatively by all threads.
- Two barriers per `(jc, pc)` step: one after B is packed, one before it is repacked.
- Dynamic scheduling of `ic` blocks through an atomic counter, so threads on slower E-cores take
  fewer blocks.
- Results are bit-identical to the single-thread version (difference 0.00e+00 at 2, 4 and 8 threads
  on 1023³), since each C row block is owned by one thread and the k order is unchanged.
- Scaling: ~3.6-3.9× at 4 threads and up to 4.49× at 8 threads (4 P + 4 E cores). Best result
  422 GFLOPS at N=1024; 419.79 at N=4096. At N=2048, 8 threads gave no gain over 4 (cause untested).
  Small sizes scale poorly (1.13× at 8 threads for N=256).
- A 60-run sustained test (4 threads, N=4096) fell from ~320 GFLOPS early to ~282 over the last ten
  runs (about 12%), so short benchmarks read slightly higher than sustained throughput on this
  fanless machine.

### 9. Baselines and roofline (`bench/baseline_*.cpp`, `scripts/plot_roofline.py`)
OpenBLAS and Accelerate live in separate executables because both export `cblas_sgemm`, and linking
them together would silently bind every call to one of them. Thread counts were verified with `time`
(comparing `user` against `real`), not assumed.

## Comparison with OpenBLAS and Accelerate

**OpenBLAS (single thread, verified).** The `OPENBLAS_NUM_THREADS` environment variable was ignored
by this build (`USE_OPENMP`), and a run intended as single-thread used about 5.5 cores (549% CPU).
Calling `openblas_set_num_threads(1)` in code fixed it (110% CPU). The verified numbers sit just
under the single-core NEON ceiling, as expected:

| N    | This project (1 thread) | OpenBLAS (1 thread) | Ratio      |
| ---- | ----------------------- | ------------------- | ---------- |
| 256  | 88-94                   | 71.0                | 1.24-1.32× |
| 1024 | 99.9-100.2              | 98.9                | 1.01×      |
| 2048 | 100.0-100.6             | 104.0               | 0.96-0.97× |

At large N the two are within about 5%, comparable to run-to-run noise. The OpenBLAS build uses a
generic Arm `neoversen1` NEON kernel, not an M2-specific one. The advantage at small N is plausibly
OpenBLAS's fixed overhead (untested). Own and OpenBLAS numbers come from different sessions.

**OpenBLAS with default threading.** Runs made through the environment variable are effectively
default-threaded (several cores busy, thread count not controlled): ~190-260 GFLOPS at N=1024,
~300-335 at N=2048 and ~475 at N=4096. This project's 8-thread results are ahead at N=1024-2048 and
about 12% behind at N=4096, but the thread counts are not matched, so this is indicative only.

**Apple Accelerate.** About 1.05-1.3 TFLOPS at N=1024-4096, roughly 10× a single core's NEON
ceiling. `VECLIB_MAXIMUM_THREADS=1` was only partly honored (164% CPU), so results are reported as
observed rather than as single-threaded. A result far above what 1.6 cores of NEON could produce
(~180 GFLOPS at the very most) is **consistent with** work running on Apple's dedicated matrix
hardware. That is an inference: Apple does not document the mechanism, and it was not isolated here.
This project's best multithreaded result (~420 GFLOPS) is about a third of Accelerate's best, so
NEON alone does not close the gap.

**Roofline.** `results/day9_roofline.png` places each version at N=2048 against a measured compute
ceiling (~109 GFLOPS per core) and bandwidth slope (72 GB/s). The x-axis uses an ideal-traffic model
(N/6 FLOP/byte); real DRAM traffic was not measured, so the plot's value is the vertical gaps.

## What the results show

- **Memory layout and vectorizability explain the first 30×.** Loop order alone turns a
  latency-bound reduction into independent, vectorizable work.
- **Cache blocking is not automatically a win.** Here the bottleneck was load/store operations per
  FMA, not cache misses, so tiling lost. Register-level reuse (the microkernel) is what mattered.
- **Latency hiding sets the microkernel's shape.** About 16 independent accumulators are needed,
  and about 28 is the practical register limit.
- **Packing is cheap relative to the arithmetic it enables** (about 2.6% at N=2048, O(N²) work
  against O(N³)).
- **A competitive NEON GEMM is within reach, and a dedicated matrix unit is out of it.**
  Single-thread performance is within ~5% of OpenBLAS at large N, while Accelerate is about an
  order of magnitude above any single-core NEON result measured here.
- **Verify thread counts.** A cap that is not checked is not a cap: the OpenBLAS variable silently
  did nothing.

## Limitations

- Single machine, fanless chassis: thermal throttling and transient dips (up to ~20% in single runs)
  occur, so only differences above the measured spread are reported.
- The 111 GFLOPS peak rests on an estimated clock and an assumed 4-cycle FMA latency.
- Hot-cache microkernel figures are upper bounds, not full-GEMM performance.
- Tuning was done at N=2048 only, and the multithreaded runs use the default blocking.
- Correctness in tuning and baseline runs is compared against a golden copy from this project's own
  GEMM (verified against double precision on many shapes), plus an independent double-precision
  check at N=257.
- Accelerate's thread count could not be controlled, and its internals are undocumented.
- OpenBLAS multithreaded runs have an uncontrolled thread count.
- Own-code and baseline numbers come from different sessions, and threads are created on every call.
- FP32 only, square matrices in benchmarks, no AMX/SVE paths, and no core pinning.
- Register spilling at 32+ accumulators, the cause of the Day 6 8×8 dip, and the 8-thread plateau
  at N=2048 are not confirmed.

## Build and run

Requires macOS on Apple Silicon, Xcode command-line tools, CMake 3.20+, and (for baselines)
`brew install openblas`.

```bash
cmake -S . -B build
cmake --build build

./build/bench                     # naive / ikj / tiled
./build/peak                      # FMA throughput vs accumulators
./build/stream                    # memory bandwidth
./build/kernel_bench              # microkernels (hot data)
./build/blis_bench                # full single-thread GEMM, correctness + speed
./build/tune_bench noise|pack|sweep 12|nc 128 256|final 128 256 1024
./build/mt_bench                  # multithreaded correctness + scaling
./build/mt_bench sustain 4        # sustained-load run
./build/baseline_openblas 1       # OpenBLAS, thread count set in code
./build/baseline_accelerate default
python3 scripts/plot_roofline.py  # roofline and comparison plots
```

Use Release mode, plug in the machine, close other apps, and let it cool between runs. Check thread
counts with `time` (compare `user` against `real`), because libraries may not honor requested caps.

## Repository layout

```
include/   matrix, timer, gemm, microkernel, blis, blis_mt, baseline_common
bench/     bench, peak, stream, kernel_bench, blis_bench, tune_bench, mt_bench, baseline_*
scripts/   plotting scripts
results/   raw outputs (.txt/.csv), plots, and per-day notes
```

## Next steps

The same ideas lead into compilers: expressing this loop nest in MLIR (tiling, packing and
vectorization as passes), then lowering it through LLVM.
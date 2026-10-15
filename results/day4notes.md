# Day 4 Notes: Peak Compute and Memory Bandwidth

## Setup

- **Machine:** MacBook Air M2, plugged in.
- **Build:** CMake Release, `-O3 -mcpu=native`.
- **Programs:**
  - `bench/peak.cpp` — FMA throughput benchmark.
  - `bench/stream.cpp` — STREAM-style triad memory-bandwidth benchmark.
- **Raw data:** `day4_peak.txt` / `day4_peak.csv`, `day4_stream.txt` / `day4_stream.csv`.
- **Relevant cache information collected earlier:** L2 cache is 16 MiB.
- **Memory-bandwidth benchmark working set:** three arrays, each containing 64 × 1024 × 1024 FP32 values. Each array is 256 MiB, so the three arrays occupy approximately 768 MiB in total.

---

## 1. What is being measured?

### Peak compute benchmark

The peak benchmark asks:

> How many floating-point operations per second can the CPU execute when we give it independent FMA work?

More specifically, it tests how many independent SIMD FMA accumulator chains are needed before throughput stops improving.

### Stream benchmark

The Stream benchmark asks:

> How many bytes per second can the system move when a CPU kernel repeatedly reads and writes large arrays?

Its kernel is:

```cpp
a[i] = b[i] + s * c[i];
```

For this benchmark, `s = 3`, `b[i] = 1`, and `c[i] = 2`, so the expected result is:

```text
a[i] = 1 + 3 * 2 = 7
```

The correctness check samples every 4099th element and checks that the result is `7.0f`. The check passed (`OK`), although this sampled check does not test every element.

---

## 2. Predictions written before running

### Peak compute

- **One accumulator:** approximately 7 GFLOPS.
  - Assumptions: one vector FMA takes about 4 cycles of latency, the clock is approximately 3.5 GHz, and one `fmla.4s` instruction performs 8 FLOPs.
- **16 accumulators:** theoretical estimate of approximately 112 GFLOPS.
  - If the core can start 4 vector FMAs per cycle, then the estimate is:
    `4 FMAs/cycle × 8 FLOPs/FMA × 3.5 GHz = 112 GFLOPS`.

### Memory bandwidth

- Expected single-thread bandwidth: tens of GB/s, roughly 40–90 GB/s.
- Expected 4- or 8-thread bandwidth: potentially around 60–100 GB/s.
- The M2's theoretical memory-bandwidth peak was taken as roughly 100 GB/s for this exercise; a result substantially above approximately 110 GB/s would be a reason to check the benchmark's array sizes and byte-count calculation.
- Initial prediction: multi-thread bandwidth would exceed single-thread bandwidth.
- **Actual outcome:** bandwidth was almost flat from 1 to 4 threads and fell at 8 threads.

---

## 3. FMA and SIMD terminology

### FMA: fused multiply-add

An FMA performs a multiply and an add as one fused operation, conceptually:

```text
C = C + A * B
```

For FLOP accounting, one scalar FMA counts as **2 FLOPs**: one multiplication and one addition.

### `fmla.4s`: four-lane vector FMA

- `fmla` is a vector fused multiply-add instruction.
- `.4s` indicates four 32-bit single-precision floating-point lanes.
- Each lane independently performs a multiply and an add.

For example:

```text
A = [a0, a1, a2, a3]
B = [b0, b1, b2, b3]
C = [c0, c1, c2, c3]

C = C + A * B
```

The instruction computes, lane by lane:

```text
c0 = c0 + a0 * b0
c1 = c1 + a1 * b1
c2 = c2 + a2 * b2
c3 = c3 + a3 * b3
```

That is 4 multiplications plus 4 additions, so one `fmla.4s` instruction counts as **8 FLOPs**.

**Summary:** one four-lane FP32 FMA instruction = 8 FLOPs.

### Why use multiple accumulators?

A dependency chain cannot consume the result of its previous FMA until that result is ready. If the FMA latency is around 4 cycles, repeatedly updating just one accumulator can leave gaps between dependent operations.

Independent accumulators let the processor work on other chains while one chain's result is pending. In simple terms, if an operation has latency `L` cycles and the core can start `R` such operations per cycle, roughly `L × R` independent chains may be needed to keep that throughput fully occupied. With the working assumptions here, `4 cycles × 4 FMAs/cycle = 16` chains.

This is an estimate, not a guarantee of the actual M2 scheduling behavior. Real performance also depends on instruction issue limits, compiler code generation, register use, loop overhead, and sustained clock speed.

---

## 4. Peak benchmark: results

### Measured results

| Accumulators (NACC) | Best GFLOPS | Median GFLOPS |
| ------------------: | ----------: | ------------: |
|                   1 |        6.96 |          6.53 |
|                   2 |       13.93 |         13.72 |
|                   4 |       27.95 |         27.85 |
|                   8 |       55.18 |         55.13 |
|                  12 |       81.65 |         81.13 |
|                  16 |       99.08 |         99.07 |
|                  24 |       99.98 |         95.33 |
|                  28 |       96.17 |         95.71 |
|                  32 |       49.23 |         48.76 |
|                  36 |       62.87 |         62.55 |

- **Measured single-core peak:** approximately **99.1 GFLOPS**, at NACC = 16.
- NACC = 16's best and median results agree closely.
- NACC = 24 has about a 5% best/median gap, suggesting that its result was noisier.
- Throughput rises almost proportionally as accumulators increase from 1 to 8, then approaches a plateau around 16–24 accumulators.
- Performance drops sharply at NACC = 32 and remains much lower at NACC = 36.

### Estimated clock and theoretical peak

- Estimated clock from the one-accumulator chain: approximately **3.48 GHz**, assuming 4-cycle FMA latency.
- Estimated theoretical peak under the model:
  `32 FLOP/cycle × 3.48 GHz ≈ 111 GFLOPS`.
- Measured 99.1 GFLOPS is approximately **89%** of that theoretical estimate.
- The remaining approximately 11% is unexplained by these measurements alone. Possible factors to investigate include loop overhead, lower sustained clock frequency, or the core sustaining fewer than four vector FMAs per cycle.

### Assembly investigation

A sample of the assembly output contained:

```asm
bl  __Z9fma_chainILi16EEfl
ldr s1, [x21]
fadd s0, s0, s1
str s0, [x21]
bl  __ZNSt3__16chrono12steady_clock3nowEv
```

Interpretation of these particular instructions:

- `bl` is a branch-with-link instruction, commonly used for a function call.
- `ldr` loads a value from memory.
- `fadd` adds floating-point values.
- `str` stores a value to memory.
- The final `bl` calls the clock function.

This is a sample of the assembly output; it should not be assumed that these instructions alone represent the inner loop of the optimized FMA chain. Inspect the actual `fma_chain` function body and its loop when verifying the benchmark's hot path.

Assembly checklist:
- `fmla.4s` count in the NACC = 16 loop: **___**
- Stack loads/stores in the loop at NACC = 16: **___**
- Stack loads/stores in the loop at NACC = 32: **___**

### Register pressure and spills

The CPU has a finite number of architectural vector registers. The compiler must use registers for accumulators, operands, addresses, loop state, and other values.

When the live values cannot fit in the registers available to the generated code, the compiler may **spill** values to the stack and later **reload** them. Stack loads/stores add extra instructions and data movement, potentially disrupting the intended FMA throughput.

The assembly inspection showed explicit folded spill/reload annotations in the generated NACC = 32 and NACC = 36 code. This coincides with the large performance drop and supports register pressure and spilling as significant contributors. It does not prove spilling is the only cause.

The exact spill strategy can differ for each NACC value because the compiler generates a specialized function for each accumulator count and makes different register-allocation and instruction-scheduling decisions. NACC = 28 also shows a small dip, even though its behavior is not identical to NACC = 32 or 36.

**Conclusion:** increasing independent SIMD FMA accumulators improves throughput until the benchmark approaches its execution-throughput ceiling. Too many accumulators can create register pressure and spills, undoing the benefit.

---

## 5. Stream benchmark: what the code is doing

### Array size and memory footprint

The code uses:

```cpp
size_t n = 64ull * 1024 * 1024;
```

This is 67,108,864 FP32 elements per array.

- Each `float` occupies 4 bytes.
- Each array occupies `67,108,864 × 4 = 268,435,456` bytes, or **256 MiB**.
- Three arrays (`a`, `b`, and `c`) occupy **768 MiB** in total.

The arrays are deliberately much larger than the measured 16 MiB L2 cache. A small working set could fit in cache and mostly measure cache behavior rather than sustained memory traffic. This larger working set is intended to study memory bandwidth.

The benchmark initializes the arrays before timing. This first-touch pass touches every page outside the timed region so that the memory is assigned before measurements begin.

### Nominal bytes moved

For each element, the triad operation nominally reads `b[i]` (4 bytes), reads `c[i]` (4 bytes), and writes `a[i]` (4 bytes), for **12 nominal bytes per element**.

The benchmark estimates bytes moved as:

```cpp
const double moved = 3.0 * sizeof(float) * static_cast<double>(n);
```

For the selected `n`, this is 805,306,368 bytes, or **768 MiB per pass**.

Bandwidth is calculated as:

```cpp
bandwidth_GB_s = moved / elapsed_seconds / 1e9;
```

This is a nominal bandwidth estimate. Actual DRAM traffic may differ because of cache-line behavior, write allocation, and writebacks. In particular, if writing `a` causes additional read-for-ownership/write-allocation traffic, actual traffic could be greater than the three-array estimate. That possibility has not been verified here.

### Timing and summary statistics

- `std::chrono::steady_clock` measures elapsed time.
- The code performs a warm-up call, then records seven timed runs per thread count.
- The timings are sorted.
- `t.front()` is the fastest run, used for **best GB/s**.
- `t[t.size() / 2]` is the middle value, used for **median GB/s**.
- The nominal byte count is divided by the elapsed time to calculate GB/s.
- The timed call includes thread creation and joining for multi-threaded runs, so the reported time includes thread-management overhead as well as the array work.

### Threading and the triad kernel

The core operation is:

```cpp
a[i] = b[i] + s * c[i];
```

The arithmetic per element is small: one multiplication and one addition, while nominally moving 12 bytes. This low ratio of computation to data movement is why the kernel is expected to be **memory-bound**.

The purpose of using multiple threads is not simply to make each arithmetic operation faster. It is to expose more parallel work, overlap memory operations with computation, and potentially keep the CPU and memory subsystem busier.

A single thread can have memory requests in progress while it performs other work, and modern CPUs can overlap independent requests. But a single thread may not always expose enough independent work or outstanding memory requests to use all available bandwidth. Other threads can process different portions of the arrays, issue more requests, and run on different CPU cores.

This can help through:
- **Latency hiding:** another ready thread can make progress while one thread waits for data.
- **Memory-level parallelism:** more independent memory requests can be in flight.
- **Parallel execution:** different CPU cores can execute work at the same time.

However, more threads do **not** increase the memory subsystem's physical maximum bandwidth. If one thread already generates enough traffic to reach the throughput available to this kernel, adding threads may do little or nothing. More threads also introduce creation/join overhead, scheduling effects, and contention for shared resources.

It is useful to distinguish:
- **Concurrency:** multiple threads have overlapping periods of progress.
- **Parallelism:** multiple threads actually execute at the same time on different execution resources.

The operating system schedules the threads; the program does not guarantee that a particular thread runs on a particular core. The call to `pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0)` requests a QoS class, but does not pin a thread to a core or guarantee a fixed clock speed.

### Thread range partitioning

For `threads > 1`, the code computes:

```cpp
size_t chunk = n / threads;
```

Each worker gets a non-overlapping half-open index range `[lo, hi)`. For example, with 8 elements and 2 threads:

- Worker 0: `[0, 4)` — elements 0, 1, 2, 3.
- Worker 1: `[4, 8)` — elements 4, 5, 6, 7.

The final thread's `hi` is set to `n`, so any remainder is included in the last range.

The correct structure is to **create all threads first, then join them**:

```cpp
for (size_t t = 0; t < threads; ++t)
{
    // Calculate lo and hi, then launch worker.
    pool.emplace_back([=] {
        triad_range(a, b, c, s, lo, hi);
    });
}

for (auto &th : pool)
{
    th.join();
}
```

The join loop must be outside the creation loop. If joining is inside the creation loop, the program waits for the first worker, then on the next iteration tries to join that same thread again. A second `join()` on an already-joined thread throws `std::system_error` (such as `Invalid argument`). Creating all workers before joining them allows their work to overlap.

---

## 6. Stream benchmark: results

### Initial run

| Threads | Median GB/s | Best GB/s |
| ------: | ----------: | --------: |
|       1 |        71.3 |      72.3 |
|       2 |        71.7 |      72.0 |
|       4 |        70.6 |      71.0 |
|       8 |        60.4 |      60.4 |

Result check: **OK**.

### Repeat run and additional thread counts

| Threads | Best GB/s, run 1 | Best GB/s, run 2 |
| ------: | ---------------: | ---------------: |
|       1 |             72.3 |             71.6 |
|       2 |             72.0 |             71.5 |
|       4 |             71.0 |             70.0 |
|       8 |             60.4 |             60.7 |
|      12 |                — |             60.1 |
|      16 |                — |             58.1 |
|      24 |                — |             59.7 |
|      32 |                — |             58.4 |
|      36 |                — |             58.8 |

- The two runs agree within approximately 1–2% at 1–4 threads.
- The correctness check passed both times.
- Thread counts above 8 oversubscribe the 8-core configuration used for this experiment and add no useful evidence of better bandwidth.
- The observed 8-thread result is consistently lower than the 1–4-thread results.

### Interpretation

The original prediction was that multi-thread bandwidth would exceed single-thread bandwidth. The data does **not** support that prediction: the measured bandwidth is nearly flat from 1 to 4 threads, and lower at 8 threads.

One thread reaches about 71–72 GB/s under these benchmark conditions. This suggests that additional threads are not improving the measured throughput. It is consistent with one thread already making effective use of the available memory-system throughput for this access pattern, but the measurements alone do **not** prove that DRAM bandwidth is fully saturated.

The decline at 8 threads (around 60–61 GB/s) is reproducible. One hypothesis is that the equal-sized chunks run on a mixture of performance and efficiency cores, and slower workers delay the overall result (a **straggler effect**). Other possible contributors include thread-management overhead, scheduling, resource contention, and thermal or clock behavior. This remains a hypothesis: the benchmark does not pin threads to specific cores, so the results alone cannot identify the cause.

Creating and joining threads inside each `triad()` call means the timed region includes thread-management costs. A useful follow-up experiment would be to reuse persistent worker threads, which would reduce that overhead. It would not, by itself, eliminate memory contention or prove the source of the slowdown.

---

## 7. Roofline numbers

Using the measured peak and bandwidth figures:

- **Compute ceiling (one core):** 99.1 GFLOPS.
- **Measured bandwidth (one thread):** approximately 72.3 GB/s.
- **Ridge point:** `99.1 GFLOPS / 72.3 GB/s ≈ 1.4 FLOP/byte`.

The ridge point is the arithmetic intensity at which the idealized compute-bound and bandwidth-bound limits intersect in the roofline model.

The simple STREAM triad has a low arithmetic intensity: two arithmetic operations per 12 nominal bytes, or about **0.167 FLOP/byte** under the three-array traffic assumption. This is well below the estimated ridge point, so the roofline model classifies it as memory-bound.

The actual traffic may exceed the nominal 12 bytes per element if extra write-related traffic occurs. The roofline comparison here uses the measured nominal 72.3 GB/s figure and should be interpreted with that caveat.

---

## 8. Where the GEMM versions sit (N = 2048)

| Version         | GFLOPS | Percentage of 99.1 GFLOPS peak |
| --------------- | -----: | -----------------------------: |
| Naive `ijk`     |   0.86 |                           0.9% |
| Reordered `ikj` |  26.89 |                            27% |
| `tiled_256`     |  21.10 |                            21% |

Best `ikj` result overall: **32.94 GFLOPS at N = 128**, about 33% of the measured single-core peak.

### Interpretation of the naive loop

A scalar dependency chain with a 4-cycle FMA latency at 3.48 GHz gives:

`2 FLOPs / 4 cycles × 3.48 GHz ≈ 1.74 GFLOPS`.

The naive loop ran at approximately 1.95–2.8 GFLOPS for N ≤ 512, somewhat faster than this rough estimate. Its size-independent rate, far below the measured peak, is consistent with a dependency-chain limitation but does not prove it. A scalar FMA may have a different effective latency from the vector FMA assumption. To settle this, add a scalar floating-point chain to `peak.cpp` and measure it directly.

### Hypothesis for `ikj`

At N = 2048, `ikj` reaches about 27% of the measured peak. A hypothesis to test on Day 5 is that its load/store activity, rather than the FMA execution units, limits performance: each vector FMA is accompanied by loading data and storing results. However, `ikj` and the NACC = 4 peak result being near 28 GFLOPS may be coincidental. This needs a targeted experiment rather than a conclusion based only on similar numbers.

---

## 9. Answers to the Day 4 questions

### 1. Why does GFLOPS grow with accumulators, then flatten?

An FMA has an assumed latency of around 4 cycles, while the model allows the core to start up to 4 vector FMAs per cycle. Roughly 16 independent accumulator chains (`4 × 4`) may therefore be needed to keep all of the assumed FMA issue capacity busy.

Measured throughput nearly doubles with each doubling of accumulator count from 1 to 8. At 16 accumulators it reaches approximately 99 GFLOPS and then flattens around 16–24 accumulators. This is consistent with approaching the core's practical execution-throughput ceiling. Beyond that point, additional accumulators do not provide much benefit and can increase register pressure.

### 2. Does the naive loop's speed match a latency-bound scalar chain?

Partly. A 4-cycle scalar chain at 3.48 GHz predicts about 1.74 GFLOPS. The naive loop ran at approximately 1.95–2.8 GFLOPS for N ≤ 512, somewhat faster. Its low, relatively size-independent rate is consistent with a dependency-chain limitation, but this is not proven. A direct scalar-chain benchmark is needed.

### 3. `ikj` reaches 27% of peak. What does that suggest?

A hypothesis for Day 5 is that loads/stores may limit the `ikj` loop before the FMA units reach peak throughput. The similarity between `ikj`'s approximately 27 GFLOPS and the NACC = 4 benchmark's approximately 28 GFLOPS may be coincidental. Inspect the generated code and run targeted tests before drawing a conclusion.

### 4. Why are the triad arrays 256 MiB each instead of 1 MiB?

Each array needs to be much larger than the 16 MiB L2 cache. A small working set could fit in cache and measure cache throughput instead of sustained memory traffic. The three arrays together occupy approximately 768 MiB.

### 5. Why does bandwidth stop scaling with more threads?

One thread already reaches approximately 72 GB/s. Additional threads do not improve measured throughput, suggesting the one-thread implementation already uses much of the throughput available to this workload under these conditions. This is not proof that DRAM bandwidth is completely saturated.

The drop at 8 threads (approximately 60 GB/s) may be caused by slower workers becoming stragglers, potentially because workers are scheduled on different core types, or by thread overhead and contention. This is a hypothesis because the benchmark does not pin workers to cores. More than 8 threads oversubscribes the 8-core setup and does not improve the result.

---

## 10. Surprises, corrections, and caveats

- **Prediction corrected:** I expected multi-thread bandwidth to exceed single-thread bandwidth. It did not. Measured bandwidth was almost flat from 1 to 4 threads, then fell at 8 threads.
- **Peak benchmark:** NACC = 32 and 36 perform much worse than NACC = 16–24. Assembly showed spill/reload annotations in the NACC = 32 and 36 code, supporting register pressure as a major contributor.
- **Register-count caution:** the earlier working hypothesis was that NACC = 32 needs 32 accumulator registers plus operand registers, leading to spills, while NACC = 28 may just fit. The exact outcome depends on the compiler's register allocation and generated instructions; inspect the actual assembly rather than relying only on the accumulator count.
- **Bandwidth formula caveat:** the benchmark counts reads of `b` and `c` plus a write to `a`—three arrays, or 12 nominal bytes per element. If writing `a` also causes read-for-ownership/write-allocation traffic, real memory traffic could be closer to four arrays, and the inferred bandwidth would be higher (roughly 96 GB/s for the same elapsed time). This has not been verified.
- **Roofline caveat:** the roofline calculation uses the nominal measured bandwidth of about 72 GB/s. If actual memory traffic differs from the assumed byte count, the inferred arithmetic intensity and effective bandwidth also change.
- **Threading caveat:** more threads can increase parallelism and overlap memory latency, but they cannot increase the physical maximum bandwidth of the memory subsystem. If bandwidth is already well utilized, extra threads may add overhead and contention instead of speeding up the workload.
- **Measurement caveat:** the benchmark times thread creation and joining as part of each multi-threaded call. A persistent worker pool would help isolate thread-management overhead.
- **Core scheduling caveat:** QoS is a scheduling request, not core affinity. The benchmark does not guarantee which core type runs each worker or at what frequency.

---

## 11. Implications for Day 5: GEMM microkernels

The peak benchmark provides a useful upper bound for designing a hot-cache GEMM microkernel.

- A microkernel may be able to use at most around 28 accumulator registers under the earlier rough register-budget model, and fewer once registers for A and B operands and other values are included.
- **8 × 8 tile:** 64 outputs are not necessarily all independent accumulators in a single vector register; under the current vectorized design, the working estimate is 16 accumulators + 2 registers for A + 2 for B = 20 registers. This is a relatively safe starting point, subject to checking the actual generated code.
- **8 × 12 tile:** working estimate of 24 accumulators + 2 registers for A + 3 for B = 29 registers. Check the generated assembly for spills.
- The measured 99 GFLOPS is an upper bound, not an expected result for every GEMM kernel. A hot-cache microkernel reaching 70–90 GFLOPS would be excellent.
- Day 5 should test whether the `ikj` kernel is limited by load/store throughput, data reuse, dependency chains, or another factor. Do not infer the bottleneck solely from the percentage of peak GFLOPS.

---

## 12. Main takeaways

1. **Peak compute:** independent SIMD FMA accumulators hide dependency latency and raise throughput until the core approaches its execution-throughput ceiling. Around 16 accumulators reached approximately 99 GFLOPS in this benchmark.
2. **Register pressure:** too many accumulators can force spills and reloads. The NACC = 32 and 36 assembly and performance results support this explanation.
3. **Memory bandwidth:** the triad moves much more data than it computes on. Its performance is therefore strongly influenced by the memory system.
4. **Multithreading:** the goal is to expose more parallel work and overlap memory operations with computation, potentially hiding latency and using available bandwidth more effectively. It does not make each arithmetic operation intrinsically faster or raise the memory subsystem's physical bandwidth ceiling.
5. **Observed Stream behavior:** bandwidth was approximately 71–72 GB/s for 1–4 threads and approximately 60–61 GB/s at 8 or more threads in the recorded runs. The cause of the drop is not proven; core scheduling, stragglers, overhead, and contention remain possible explanations.
6. **Roofline:** the estimated ridge point is approximately 1.4 FLOP/byte. The triad's nominal arithmetic intensity of approximately 0.167 FLOP/byte lies well below it, consistent with a memory-bound workload.
7. **Next step:** inspect generated assembly and run targeted experiments before assigning a single cause to a performance result.

## 13. Personal summary

_Write this in my own words after reviewing the results:_

- What I learned about independent accumulators and FMA throughput:
- What I learned about memory-bound workloads and multithreading:
- What I want to test on Day 5:

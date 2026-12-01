### Day 8 — Multithreaded GEMM and Scaling (Apple M2)

Extended the single-threaded BLIS-style FP32 GEMM implementation to use multiple CPU threads on Apple M2, with a focus on correctness, parallel scaling, and sustained performance.

#### Multithreaded design

The single-threaded implementation uses packed operand buffers. Sharing both buffers across threads would introduce races, so the multithreaded implementation uses:

- **Private A packing buffers:** each worker has its own `Ap`, preventing concurrent packing operations from overwriting one another.
- **Shared B packing buffer:** `Bp` is packed once per `(jc, pc)` block and reused by all workers.
- **Parallel B packing:** workers pack disjoint strips of the shared B panel.
- **Dynamic work distribution:** workers obtain independent `ic` blocks through a shared atomic counter. Each block writes to a separate row range of C.
- **Barrier synchronization:** two barriers per `(jc, pc)` iteration ensure that B packing completes before computation starts, and that all workers finish consuming `Bp` before it is reused.

The calling thread participates as worker 0, with the remaining workers created using `std::thread`. macOS QoS is set to `QOS_CLASS_USER_INTERACTIVE` as a scheduling preference; it does not pin threads to specific cores.

#### Correctness verification

Validated the implementation against a double-precision reference across multiple matrix shapes and thread counts, including non-multiple tile dimensions and smaller blocking parameters.

- All default-blocking and small-blocking test cases passed with maximum relative errors below `8 × 10⁻⁷`.
- Results for a 1023 × 1023 GEMM were bit-identical to the single-threaded implementation at 2, 4, and 8 threads.

Bit-identical output is consistent with preserving the sequential reduction order for each output element while assigning independent output row blocks to workers.

#### Scaling results

The following measurements use the default blocking parameters (MC=128, KC=256, NC=1024) and the 8×12 NEON microkernel.

| Threads | N=1024 | N=2048 | N=4096 |
| ------: | -----: | -----: | -----: |
|       1 |  94.13 | 100.86 |  94.50 |
|       2 | 179.34 | 194.45 | 185.18 |
|       4 | 365.46 | 366.31 | 330.89 |
|       8 | 422.30 | 367.05 | 419.79 |

*Throughput in GFLOPS; full single-threaded or multithreaded GEMM, including packing and synchronization overhead.*

At N=4096, the implementation achieved **419.79 GFLOPS with 8 threads**, corresponding to a **4.44× speedup** over the one-thread multithreaded implementation. Four threads achieved 330.89 GFLOPS (3.50×).

Scaling beyond four threads depended on matrix size. At N=1024, throughput increased from 365.46 GFLOPS at four threads to 422.30 GFLOPS at eight. At N=2048, however, eight threads provided almost no improvement over four (367.05 vs. 366.31 GFLOPS). This shows that additional threads do not guarantee additional throughput for every workload.

Smaller matrices exposed the cost of parallel execution more clearly. At N=256, two threads achieved the best result (138.77 GFLOPS), while performance declined as more threads were added.

#### Sustained-load experiment

Ran 60 consecutive N=4096 GEMM operations using four threads, recording the throughput of each iteration.

The run showed noticeable performance variation rather than a smooth decline. The median throughput across the first ten iterations was 322.11 GFLOPS, compared with 284.36 GFLOPS across the last ten. Individual iterations also showed substantial dips.

The measurements indicate variability under sustained execution, but without core-frequency or temperature telemetry, they do not establish a specific cause such as thermal throttling.

#### Key takeaways

- Implemented a synchronized multithreaded BLIS-style GEMM with private A packing buffers, shared B packing, and dynamically scheduled output-row blocks.
- Verified correctness across varied shapes, blocking configurations, and thread counts, including bit-identical results against the single-threaded implementation.
- Achieved 419.79 GFLOPS at N=4096 using eight threads, with a 4.44× speedup.
- Observed workload-dependent scaling: larger matrices benefited from additional threads, while smaller matrices and some eight-thread configurations showed limited gains.

#### Limitations

- Threads are created and joined on every GEMM invocation; a persistent thread pool was not implemented.
- macOS does not provide explicit core pinning through the QoS hint used here.
- Dynamic scheduling was implemented, but not benchmarked against static scheduling.
- Blocking parameters were not retuned specifically for the multithreaded implementation.
- Sustained-load measurements were collected without direct thermal or frequency telemetry.
- Scaling results are specific to the tested Apple M2 system and workload sizes.
#pragma once
#include <cstdio>
#include <cstdlib>
#include <string>

#include "blis.hpp"
#include "blis_mt.hpp"
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

using SgemmFn = void (*)(int, int, int, const float *, const float *, float *);

// Benchmarks one library's sgemm. argv[1] is a label for the thread setting
// (for example "1T" or "default"); it is only used in the output file name.
inline int run_baseline(const char *lib, SgemmFn fn, int argc, char **argv)
{
    const std::string tag = (argc > 1) ? argv[1] : "default";
    const std::string path = std::string("results/day9_") + lib + "_" + tag + ".csv";
    std::FILE *csv = std::fopen(path.c_str(), "w");
    if (csv)
        std::fprintf(csv, "library,tag,N,median_ms,gflops,rel_error\n");

    // Print the thread-related environment variables, for the record.
    const char *v1 = std::getenv("VECLIB_MAXIMUM_THREADS");
    const char *v2 = std::getenv("OPENBLAS_NUM_THREADS");
    std::printf("library=%s tag=%s VECLIB_MAXIMUM_THREADS=%s OPENBLAS_NUM_THREADS=%s\n",
                lib, tag.c_str(), v1 ? v1 : "(unset)", v2 ? v2 : "(unset)");

    // Independent correctness check on an awkward size, against double precision.
    {
        const int n = 257;
        Matrix A(n, n), B(n, n), C(n, n), R(n, n);
        A.fill_random(1);
        B.fill_random(2);
        C.fill_random(5); // C is garbage: must be overwritten
        gemm_reference(n, n, n, A.data, B.data, R.data);
        fn(n, n, n, A.data, B.data, C.data);
        const double err = max_rel_error(C.data, R.data, C.size());
        std::printf("check vs double reference (n=%d): rel_error=%.2e %s\n",
                    n, err, err < 1e-4 ? "OK" : "FAIL");
        if (err >= 1e-4)
            return 1;
    }

    std::printf("%6s %11s %10s %12s %6s\n", "N", "median_ms", "GFLOPS", "rel_error", "check");
    for (int N : {256, 512, 1024, 2048, 4096})
    {
        Matrix A(N, N), B(N, N), C(N, N), G(N, N);
        A.fill_random(1);
        B.fill_random(2);
        // Golden answer from our own multithreaded GEMM (verified on Day 8).
        gemm_blis_mt<8, 12, microkernel_8x12>(N, N, N, A.data, B.data, G.data, 4);

        C.fill_zero();
        const int runs = (N <= 512) ? 9 : (N <= 1024 ? 5 : 3);
        const double sec = time_median(
            [&]
            { fn(N, N, N, A.data, B.data, C.data); }, 2, runs); // 2 warmups: libraries start threads lazily
        const double err = max_rel_error(C.data, G.data, C.size());
        const double g = gflops(N, N, N, sec);
        std::printf("%6d %11.3f %10.2f %12.2e %6s\n", N, sec * 1e3, g, err, err < 1e-4 ? "OK" : "FAIL");
        std::fflush(stdout);
        if (csv)
            std::fprintf(csv, "%s,%s,%d,%.3f,%.2f,%.2e\n", lib, tag.c_str(), N, sec * 1e3, g, err);
    }
    if (csv)
        std::fclose(csv);
    return 0;
}
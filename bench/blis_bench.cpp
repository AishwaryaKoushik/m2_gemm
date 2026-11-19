#include <cstdio>
#include "blis.hpp"
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

// benchmarking different gemm versions using the same code
using GemmFn = void (*)(int, int, int, const float *, const float *, float *);
// for the different implementations
struct Candidate
{
    const char *name;
    GemmFn fn;
};

// Correctness on any (M, N, K). C is pre-filled with garbage to verify it is overwritten.
static bool check_shape(const char *name, GemmFn fn, int M, int N, int K)
{
    Matrix A(M, K), B(K, N), C(M, N), R(M, N);
    A.fill_random(1);
    B.fill_random(2);
    C.fill_random(5);
    gemm_reference(M, N, K, A.data, B.data, R.data);
    fn(M, N, K, A.data, B.data, C.data); // for different BLIS candidates
    const double err = max_rel_error(C.data, R.data, C.size());
    const bool ok = err < 1e-4;
    std::printf("  %-10s M=%-5d N=%-5d K=%-5d rel_error=%.2e %s\n",
                name, M, N, K, err, ok ? "OK" : "FAIL");
    return ok;
}

int main()
{
    // 2 BLIS implementations
    const Candidate cands[] = {
        {"blis_8x8", gemm_blis<8, 8, microkernel_8x8>},
        {"blis_8x12", gemm_blis<8, 12, microkernel_8x12>},
    };

    // ---- Part 1: correctness on awkward shapes ----
    bool all_ok = true;
    // M,N,K values
    const int shapes[][3] = {{1, 1, 1}, {7, 5, 3}, {8, 8, 8}, {9, 9, 9}, {100, 100, 100}, {257, 257, 257}, {300, 200, 500}, {513, 129, 257}, {1000, 1000, 1000}, {1023, 1023, 1023}};

    std::printf("Default blocking (MC=128, KC=256, NC=1024):\n");
    for (const Candidate &c : cands)
        for (const auto &s : shapes)
            all_ok &= check_shape(c.name, c.fn, s[0], s[1], s[2]);

    // Tiny, non-multiple block sizes force every loop (jc, pc, ic) to run several
    // times and create partial strips everywhere.
    std::printf("Small blocking (MC=36, KC=50, NC=60):\n");
    g_blis.MC = 36;
    g_blis.KC = 50;
    g_blis.NC = 60;
    for (const Candidate &c : cands)
        for (const auto &s : {shapes[1], shapes[4], shapes[5], shapes[7]})
            all_ok &= check_shape(c.name, c.fn, s[0], s[1], s[2]);
    g_blis = BlisParams{}; // restore defaults

    if (!all_ok)
    {
        std::printf("\nCorrectness FAILED, not benchmarking.\n");
        return 1;
    }

    // ---- Part 2: speed ----
    const Candidate bench_list[] = {
        {"ikj", gemm_ikj},
        {"blis_8x8", gemm_blis<8, 8, microkernel_8x8>},
        {"blis_8x12", gemm_blis<8, 12, microkernel_8x12>},
    };
    const double ceiling = 111.0; // theoretical peak (32 FLOP/cycle x ~3.48 GHz, estimated clock)

    std::FILE *csv = std::fopen("results/day6.csv", "w");
    if (csv)
        std::fprintf(csv, "version,N,median_ms,gflops,pct_of_111,rel_error\n");
    std::printf("\n%-10s %6s %12s %10s %10s %12s %6s\n",
                "version", "N", "median_ms", "GFLOPS", "% of 111", "rel_error", "check");

    for (int N : {256, 512, 1024, 2048})
    {
        Matrix A(N, N), B(N, N), C(N, N), R(N, N);
        A.fill_random(1);
        B.fill_random(2);
        std::fprintf(stderr, "(computing reference for N=%d, please wait...)\n", N);
        gemm_reference(N, N, N, A.data, B.data, R.data);

        const int warmup = (N <= 512) ? 3 : 1;
        const int runs = (N <= 512) ? 11 : (N == 1024 ? 7 : 5);

        for (const Candidate &c : bench_list)
        {
            C.fill_zero();
            const double sec = time_median(
                [&]
                { c.fn(N, N, N, A.data, B.data, C.data); }, warmup, runs);
            const double err = max_rel_error(C.data, R.data, C.size());
            const double g = gflops(N, N, N, sec);
            std::printf("%-10s %6d %12.3f %10.2f %9.1f%% %12.2e %6s\n",
                        c.name, N, sec * 1e3, g, 100.0 * g / ceiling, err, err < 1e-4 ? "OK" : "FAIL");
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%s,%d,%.3f,%.2f,%.1f,%.2e\n",
                             c.name, N, sec * 1e3, g, 100.0 * g / ceiling, err);
        }
    }
    if (csv)
        std::fclose(csv);
    return 0;
}
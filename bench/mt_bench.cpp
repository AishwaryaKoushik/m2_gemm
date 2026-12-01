#include <chrono>
#include <cstdio>
#include <cstring>
#include <vector>
#include "blis.hpp"
#include "blis_mt.hpp"
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

// ---------- correctness helpers (work with any callable) ----------
template <class F>
static bool check_ref(const char *tag, int T, F &&fn, int M, int N, int K)
{
    Matrix A(M, K), B(K, N), C(M, N), R(M, N);
    A.fill_random(1);
    B.fill_random(2);
    C.fill_random(5); // garbage: must be overwritten
    gemm_reference(M, N, K, A.data, B.data, R.data);
    fn(M, N, K, A.data, B.data, C.data, T);
    const double err = max_rel_error(C.data, R.data, C.size());
    std::printf("  %-8s T=%d M=%-5d N=%-5d K=%-5d rel_error=%.2e %s\n",
                tag, T, M, N, K, err, err < 1e-4 ? "OK" : "FAIL");
    return err < 1e-4;
}

// Compare against the single-thread Day 6 code. Expect exactly 0 difference.
template <class F>
static bool check_vs_single(const char *tag, int T, F &&fn, int M, int N, int K)
{
    Matrix A(M, K), B(K, N), C(M, N), G(M, N);
    A.fill_random(1);
    B.fill_random(2);
    C.fill_random(5);
    gemm_blis<8, 12, microkernel_8x12>(M, N, K, A.data, B.data, G.data);
    fn(M, N, K, A.data, B.data, C.data, T);
    const double err = max_rel_error(C.data, G.data, C.size());
    std::printf("  %-8s T=%d M=%-5d N=%-5d K=%-5d diff_vs_1thread=%.2e %s\n",
                tag, T, M, N, K, err, err == 0.0 ? "IDENTICAL" : (err < 1e-6 ? "close" : "FAIL"));
    return err < 1e-6;
}

static auto mt12 = [](int M, int N, int K, const float *A, const float *B, float *C, int T)
{
    gemm_blis_mt<8, 12, microkernel_8x12>(M, N, K, A, B, C, T);
};

static bool run_correctness()
{
    bool ok = true;
    const int shapes[][3] = {{7, 5, 3}, {9, 9, 9}, {100, 100, 100}, {257, 257, 257}, {300, 200, 500}, {513, 129, 257}};
    std::printf("Default blocking, vs double-precision reference:\n");
    for (int T : {1, 2, 3, 4, 8})
        for (const auto &s : shapes)
            ok &= check_ref("mt_8x12", T, mt12, s[0], s[1], s[2]);

    std::printf("Small blocking (MC=36, KC=50, NC=60): many blocks per thread, partial strips:\n");
    g_blis.MC = 36;
    g_blis.KC = 50;
    g_blis.NC = 60;
    for (int T : {3, 4, 8})
        for (const auto &s : {shapes[2], shapes[3], shapes[5]})
            ok &= check_ref("mt_8x12", T, mt12, s[0], s[1], s[2]);
    g_blis = BlisParams{};

    std::printf("Large, vs single-thread result (must be identical):\n");
    for (int T : {2, 4, 8})
        ok &= check_vs_single("mt_8x12", T, mt12, 1023, 1023, 1023);
    return ok;
}

// ---------- scaling ----------
static void mode_scaling()
{
    std::FILE *csv = std::fopen("results/day8_scaling.csv", "w");
    if (csv)
        std::fprintf(csv, "N,threads,median_ms,gflops,speedup,efficiency_pct\n");
    std::printf("\n%6s %8s %11s %9s %8s %8s %6s\n",
                "N", "threads", "median_ms", "GFLOPS", "speedup", "eff%", "check");

    for (int N : {256, 512, 1024, 2048, 4096})
    {
        Matrix A(N, N), B(N, N), C(N, N), G(N, N);
        A.fill_random(1);
        B.fill_random(2);
        gemm_blis<8, 12, microkernel_8x12>(N, N, N, A.data, B.data, G.data); // golden answer

        const int runs = (N <= 512) ? 9 : (N <= 1024 ? 5 : 3);

        // Day 6 single-thread code, for reference (shows the cost of the threading machinery at T=1).
        C.fill_zero();
        const double s0 = time_median(
            [&]
            { gemm_blis<8, 12, microkernel_8x12>(N, N, N, A.data, B.data, C.data); }, 1, runs);
        std::printf("%6d %8s %11.3f %9.2f %8s %8s %6s\n", N, "day6_1T", s0 * 1e3,
                    gflops(N, N, N, s0), "-", "-", "-");

        double base = 0.0;
        for (int T : {1, 2, 3, 4, 6, 8})
        {
            C.fill_zero();
            const double sec = time_median(
                [&]
                { gemm_blis_mt<8, 12, microkernel_8x12>(N, N, N, A.data, B.data, C.data, T); },
                1, runs);
            const bool ok = max_rel_error(C.data, G.data, C.size()) < 1e-6;
            const double g = gflops(N, N, N, sec);
            if (T == 1)
                base = g;
            const double speedup = g / base;
            std::printf("%6d %8d %11.3f %9.2f %7.2fx %7.0f%% %6s\n",
                        N, T, sec * 1e3, g, speedup, 100.0 * speedup / T, ok ? "OK" : "FAIL");
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%d,%d,%.3f,%.2f,%.2f,%.0f\n",
                             N, T, sec * 1e3, g, speedup, 100.0 * speedup / T);
        }
        std::printf("\n");
    }
    if (csv)
        std::fclose(csv);
}

// ---------- sustained load: does the fanless Air throttle? ----------
static void mode_sustain(int T)
{
    const int N = 4096, iters = 60;
    Matrix A(N, N), B(N, N), C(N, N);
    A.fill_random(1);
    B.fill_random(2);
    std::FILE *csv = std::fopen("results/day8_sustain.csv", "w");
    if (csv)
        std::fprintf(csv, "iter,elapsed_s,gflops\n");
    std::printf("N=%d, %d threads, %d back-to-back runs\n%5s %10s %9s\n",
                N, T, iters, "iter", "elapsed_s", "GFLOPS");
    const auto t_start = std::chrono::steady_clock::now();
    for (int i = 0; i < iters; ++i)
    {
        const auto t0 = std::chrono::steady_clock::now();
        gemm_blis_mt<8, 12, microkernel_8x12>(N, N, N, A.data, B.data, C.data, T);
        const auto t1 = std::chrono::steady_clock::now();
        const double sec = std::chrono::duration<double>(t1 - t0).count();
        const double el = std::chrono::duration<double>(t1 - t_start).count();
        std::printf("%5d %10.1f %9.2f\n", i, el, gflops(N, N, N, sec));
        std::fflush(stdout);
        if (csv)
            std::fprintf(csv, "%d,%.2f,%.2f\n", i, el, gflops(N, N, N, sec));
    }
    if (csv)
        std::fclose(csv);
}

int main(int argc, char **argv)
{
    const char *mode = (argc > 1) ? argv[1] : "all";
    if (!std::strcmp(mode, "all"))
    {
        if (!run_correctness())
        {
            std::printf("\nCorrectness FAILED, not benchmarking.\n");
            return 1;
        }
        mode_scaling();
    }
    else if (!std::strcmp(mode, "sustain"))
    {
        mode_sustain(argc > 2 ? std::atoi(argv[2]) : 4);
    }
    else
    {
        std::printf("usage:\n  mt_bench            (correctness, then scaling)\n"
                    "  mt_bench sustain [threads]\n");
        return 1;
    }
    return 0;
}
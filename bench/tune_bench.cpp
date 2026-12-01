#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <memory>
#include <vector>
#include "blis.hpp"
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

// function pointer - allows us to benchmark diff GEMM implementations without repeating the code
using GemmFn = void (*)(int, int, int, const float *, const float *, float *);

static const GemmFn BLIS8 = gemm_blis<8, 8, microkernel_8x8>;
static const GemmFn BLIS12 = gemm_blis<8, 12, microkernel_8x12>;
static const GemmFn PACK8 = gemm_blis<8, 8, microkernel_8x8, true>;
static const GemmFn PACK12 = gemm_blis<8, 12, microkernel_8x12, true>;

// One benchmark problem. G is a "golden" copy of the answer, made with the
// default blocking (which Day 6 verified against the double-precision
// reference on many shapes). Every tuned configuration is checked against G.
struct Problem
{
    int N;
    Matrix A, B, C, G;
    explicit Problem(int n) : N(n), A(n, n), B(n, n), C(n, n), G(n, n)
    {
        A.fill_random(1);
        B.fill_random(2);
        g_blis = BlisParams{};
        BLIS12(n, n, n, A.data, B.data, G.data);
    }
};

static double seconds(Problem &p, GemmFn fn, int warmup, int runs)
{
    return time_median([&]
                       { fn(p.N, p.N, p.N, p.A.data, p.B.data, p.C.data); },
                       warmup, runs);
}

// Returns GFLOPS; sets ok=false if the answer differs from the golden copy.
static double run(Problem &p, GemmFn fn, int warmup, int runs, bool &ok)
{
    p.C.fill_zero();
    const double sec = seconds(p, fn, warmup, runs);
    ok = max_rel_error(p.C.data, p.G.data, p.C.size()) < 1e-4;
    return gflops(p.N, p.N, p.N, sec);
}

static double median_of(std::vector<double> v)
{
    std::sort(v.begin(), v.end());
    return v[v.size() / 2];
}
static double spread_pct(const std::vector<double> &v)
{ // (max-min)/median
    const double mn = *std::min_element(v.begin(), v.end());
    const double mx = *std::max_element(v.begin(), v.end());
    return 100.0 * (mx - mn) / median_of(v);
}

// ---- Experiment 1: noise, and the 8x8 drop (is it tied to N = 2048?) ----
static void mode_noise()
{
    const int sizes[] = {1024, 1536, 2000, 2048, 2056}; // 2000, 2056: multiples of 8, not powers of two
    std::vector<std::unique_ptr<Problem>> probs;
    for (int n : sizes)
        probs.push_back(std::make_unique<Problem>(n));

    std::FILE *csv = std::fopen("results/day7_noise.csv", "w");
    if (csv)
        std::fprintf(csv, "N,kernel,rep,gflops,ok\n");
    std::printf("%6s %10s %5s %10s %6s\n", "N", "kernel", "rep", "GFLOPS", "check");

    // Interleaved: rep -> size -> kernel, so thermal drift hits everything equally.
    for (int rep = 1; rep <= 3; ++rep)
        for (auto &p : probs)
            for (int k = 0; k < 2; ++k)
            {
                bool ok;
                const double g = run(*p, k == 0 ? BLIS8 : BLIS12, 1, 5, ok);
                const char *name = (k == 0) ? "blis_8x8" : "blis_8x12";
                std::printf("%6d %10s %5d %10.2f %6s\n", p->N, name, rep, g, ok ? "OK" : "FAIL");
                std::fflush(stdout);
                if (csv)
                    std::fprintf(csv, "%d,%s,%d,%.2f,%d\n", p->N, name, rep, g, ok);
            }
    if (csv)
        std::fclose(csv);
}

// ---- Experiment 2: how much time is packing? ----
static void mode_pack()
{
    std::FILE *csv = std::fopen("results/day7_pack.csv", "w");
    if (csv)
        std::fprintf(csv, "N,kernel,full_ms,pack_ms,pack_pct,packed_MB\n");
    std::printf("%6s %10s %10s %10s %8s %10s\n",
                "N", "kernel", "full_ms", "pack_ms", "pack%", "packed_MB");
    for (int N : {256, 512, 1024, 2048})
    {
        Problem p(N);
        g_blis = BlisParams{};
        for (int k = 0; k < 2; ++k)
        {
            const GemmFn full = (k == 0) ? BLIS8 : BLIS12;
            const GemmFn only = (k == 0) ? PACK8 : PACK12;
            const int runs = (N <= 512) ? 11 : 5;
            const double f = 1e3 * seconds(p, full, 2, runs);
            const double q = 1e3 * seconds(p, only, 2, runs);
            // Floats written by packing: all of B once + all of A once per jc panel.
            const double floats = static_cast<double>(N) * N +
                                  std::ceil(static_cast<double>(N) / g_blis.NC) * N * N;
            const double mb = floats * 4.0 / 1e6;
            const char *name = (k == 0) ? "blis_8x8" : "blis_8x12";
            std::printf("%6d %10s %10.3f %10.3f %7.1f%% %10.1f\n", N, name, f, q, 100.0 * q / f, mb);
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%d,%s,%.3f,%.3f,%.1f,%.1f\n", N, name, f, q, 100.0 * q / f, mb);
        }
    }
    if (csv)
        std::fclose(csv);
}

// ---- Experiment 3: KC x MC sweep at N = 2048 (NC left at its default) ----
static void mode_sweep(int nr)
{
    const int N = 2048;
    const GemmFn fn = (nr == 8) ? BLIS8 : BLIS12;
    Problem p(N);
    const int KCs[] = {64, 128, 192, 256, 320, 384, 512};
    const int MCs[] = {64, 96, 128, 192, 256, 384};

    char path[64];
    std::snprintf(path, sizeof path, "results/day7_sweep_8x%d.csv", nr);
    std::FILE *csv = std::fopen(path, "w");
    if (csv)
        std::fprintf(csv, "MC,KC,gflops,ok\n");

    std::printf("8x%d at N=%d, GFLOPS (median of 3; '!' = wrong answer)\n%8s", nr, N, "");
    for (int kc : KCs)
        std::printf(" KC=%-4d", kc);
    std::printf("\n");
    for (int mc : MCs)
    {
        std::printf("MC=%-5d", mc);
        for (int kc : KCs)
        {
            g_blis = BlisParams{};
            g_blis.MC = mc;
            g_blis.KC = kc;
            bool ok;
            const double g = run(p, fn, 1, 3, ok);
            std::printf(" %7.1f%c", g, ok ? ' ' : '!');
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%d,%d,%.2f,%d\n", mc, kc, g, ok);
        }
        std::printf("\n");
    }
    g_blis = BlisParams{};
    if (csv)
        std::fclose(csv);
}

// ---- Experiment 4: NC sweep at N = 2048, with MC and KC given on the command line ----
static void mode_nc(int MC, int KC)
{
    const int N = 2048;
    Problem p(N);
    std::printf("N=%d, MC=%d, KC=%d\n%6s %10s %10s\n", N, MC, KC, "NC", "8x8", "8x12");
    std::FILE *csv = std::fopen("results/day7_nc.csv", "w");
    if (csv)
        std::fprintf(csv, "NC,g8x8,g8x12\n");
    for (int nc : {252, 504, 1008, 1020, 1024, 2040, 2048})
    {
        g_blis = BlisParams{};
        g_blis.MC = MC;
        g_blis.KC = KC;
        g_blis.NC = nc;
        bool ok1, ok2;
        const double g8 = run(p, BLIS8, 1, 5, ok1);
        const double g12 = run(p, BLIS12, 1, 5, ok2);
        std::printf("%6d %9.1f%c %9.1f%c\n", nc, g8, ok1 ? ' ' : '!', g12, ok2 ? ' ' : '!');
        std::fflush(stdout);
        if (csv)
            std::fprintf(csv, "%d,%.2f,%.2f\n", nc, g8, g12);
    }
    g_blis = BlisParams{};
    if (csv)
        std::fclose(csv);
}

// ---- Experiment 5: default vs tuned, interleaved 3 times per size ----
static void mode_final(int MC, int KC, int NC)
{
    BlisParams tuned;
    tuned.MC = MC;
    tuned.KC = KC;
    tuned.NC = NC;
    std::FILE *csv = std::fopen("results/day7_final.csv", "w");
    if (csv)
        std::fprintf(csv, "N,kernel,default_gflops,tuned_gflops,delta_pct,default_spread_pct,tuned_spread_pct\n");
    std::printf("tuned: MC=%d KC=%d NC=%d   (defaults: MC=128 KC=256 NC=1024)\n", MC, KC, NC);
    std::printf("%6s %10s %10s %10s %8s %9s %9s\n",
                "N", "kernel", "default", "tuned", "delta%", "spread_d%", "spread_t%");
    for (int N : {256, 512, 1024, 2000, 2048})
    {
        Problem p(N);
        for (int k = 0; k < 2; ++k)
        {
            const GemmFn fn = (k == 0) ? BLIS8 : BLIS12;
            std::vector<double> d, t;
            bool all_ok = true, ok;
            for (int rep = 0; rep < 3; ++rep)
            {
                g_blis = BlisParams{};
                d.push_back(run(p, fn, 1, 5, ok));
                all_ok &= ok;
                g_blis = tuned;
                t.push_back(run(p, fn, 1, 5, ok));
                all_ok &= ok;
            }
            const double md = median_of(d), mt = median_of(t);
            const char *name = (k == 0) ? "blis_8x8" : "blis_8x12";
            std::printf("%6d %10s %10.2f %10.2f %7.1f%% %8.1f%% %8.1f%% %s\n", N, name, md, mt,
                        100.0 * (mt - md) / md, spread_pct(d), spread_pct(t), all_ok ? "" : "FAIL");
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%d,%s,%.2f,%.2f,%.1f,%.1f,%.1f\n", N, name, md, mt,
                             100.0 * (mt - md) / md, spread_pct(d), spread_pct(t));
        }
    }
    g_blis = BlisParams{};
    if (csv)
        std::fclose(csv);
}

int main(int argc, char **argv)
{
    // argv holds the words typed after the program name; argc is how many there are.
    const char *mode = (argc > 1) ? argv[1] : "";
    if (!std::strcmp(mode, "noise"))
        mode_noise();
    else if (!std::strcmp(mode, "pack"))
        mode_pack();
    else if (!std::strcmp(mode, "sweep") && argc >= 3)
        mode_sweep(std::atoi(argv[2]));
    else if (!std::strcmp(mode, "nc") && argc >= 4)
        mode_nc(std::atoi(argv[2]), std::atoi(argv[3]));
    else if (!std::strcmp(mode, "final") && argc >= 5)
        mode_final(std::atoi(argv[2]), std::atoi(argv[3]), std::atoi(argv[4]));
    else
    {
        std::printf("usage:\n  tune_bench noise\n  tune_bench pack\n  tune_bench sweep <8|12>\n"
                    "  tune_bench nc <MC> <KC>\n  tune_bench final <MC> <KC> <NC>\n");
        return 1;
    }
    return 0;
}
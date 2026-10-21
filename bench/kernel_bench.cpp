#include <cstdio>
#include <vector>
#include "matrix.hpp"
#include "microkernel.hpp"
#include "timer.hpp"

using KFn = void (*)(int, const float *, const float *, float *, int);
struct Kernel
{
    const char *name;
    KFn fn;
    int MR, NR;
};

// correctness, speed, main
static bool check(const Kernel &k, int kc)
{
    const int MR = k.MR, NR = k.NR;
    Matrix A(MR, kc), B(kc, NR), C(MR, NR), C_ref(MR, NR);
    A.fill_random(1);
    B.fill_random(2);
    C.fill_random(3);

    // unpacked values for kernels
    std::vector<float> Ap(static_cast<size_t>(MR) * kc), Bp(static_cast<size_t>(NR) * kc);

    for (int kk = 0; kk < kc; ++kk)
    {
        for (int i = 0; i < MR; ++i)
            Ap[kk * MR + i] = A(i, kk);
        for (int j = 0; j < NR; ++j)
            Bp[kk * NR + j] = B(kk, j);
    }

    for (int i = 0; i < MR; ++i)
    {
        for (int j = 0; j < NR; ++j)
        {
            double acc = C(i, j);
            for (int kk = 0; kk < kc; ++kk)
            {
                acc += static_cast<double>(A(i, kk)) * B(kk, j);
            }
            C_ref(i, j) = acc;
        }
    }
    k.fn(kc, Ap.data(), Bp.data(), C.data, NR);
    const double err = max_rel_error(C.data, C_ref.data, C.size());
    bool ok = err < 1e-4;
    std::printf("check %-12s kc=%-4d rel_error=%.2e %s\n", k.name, kc, err, ok ? "OK" : "FAIL");
    return ok;
}

static double bench(const Kernel &k, int kc)
{
    const int MR = k.MR, NR = k.NR;
    std::vector<float> Ap(static_cast<size_t>(MR) * kc), Bp(static_cast<size_t>(NR) * kc);
    Matrix R(1, MR * kc > NR * kc ? MR * kc : NR * kc);
    R.fill_random(7);
    for (size_t i = 0; i < Ap.size(); ++i)
        Ap[i] = R.data[i % R.size()];
    for (size_t i = 0; i < Bp.size(); ++i)
        Bp[i] = R.data[(i * 7 + 3) % R.size()];
    Matrix C(MR, NR);
    C.fill_zero();

    // const int reps = 100000;
    // const double sec = time_median([&]
    //                                {
    //     for(int r=0;r<reps;++r)k.fn(kc, Ap.data(), Bp.data(), C.data,NR); }, 2, 7);
    // return 2.0 * MR * NR * static_cast<double>(kc) * reps / 1e9 / sec;

    const int reps = 100000;
    const int batch = 100;

    const double sec = time_median([&]
                                   {
    for (int r = 0; r < reps; ++r) {
        if (r % batch == 0)
            C.fill_zero();

        k.fn(kc, Ap.data(), Bp.data(), C.data, NR);
    } }, 2, 7);
    return 2.0 * MR * NR * static_cast<double>(kc) * reps / 1e9 / sec;
}

int main()
{
    const Kernel kernels[] = {
        {"8x8", microkernel_8x8, 8, 8},
        {"8x12", microkernel_8x12, 8, 12},
        {"4x16", microkernel_4x16, 4, 16}};
    bool all_ok = true;
    for (const Kernel &k : kernels)
    {
        for (int kc : {1, 7, 64, 256})
        {
            all_ok &= check(k, kc);
        }
    }
    if (!all_ok)
    {
        std::printf("\nCorrectness FAILED, not benchmarking.\n");
        return 1;
    }
    const double peak = 99.98; // measured from Day 4
    std::FILE *csv = std::fopen("results/day5.csv", "w");
    if (csv)
        std::fprintf(csv, "kernel,kc,gflops,pct_of_peak\n");
    std::printf("\n%-8s %6s %10s %12s\n", "kernel", "kc", "GFLOPS", "% of peak");

    for (const Kernel &k : kernels)
    {
        for (int kc : {64, 256, 512})
        {
            const double g = bench(k, kc);
            std::printf("%-8s %6d %10.2f %11.1f%%\n", k.name, kc, g, 100.0 * g / peak);
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%s,%d,%.2f,%.1f\n", k.name, kc, g, 100.0 * g / peak);
        }
    }
    if (csv)
        std::fclose(csv);
    return 0;
}
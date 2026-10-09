#include <cstdio>
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

using Gemm_fn = void (*)(int, int, int, const float *, const float *, float *);

struct Candidate
{
    const char *name;
    Gemm_fn fn;
};

int main()
{
    const Candidate candidates[] = {
        {"naive-ijk", gemm_naive},
        {"reorder-ikj", gemm_ikj}};
    std::FILE *csv = std::fopen("results/day2.csv", "w");

    if (csv)
        std::fprintf(csv, "version,N,median_ms,gflops,rel_error\n");
    std::fflush(stdout);

    std::printf("%12s %6s %12s %10s %12s %6s\n", "Optimizer", "N", "median_ms", "GFLOPS", "rel_error", "check");
    for (int N : {128, 256, 512, 1024, 2048})
    {
        Matrix A(N, N), B(N, N), C(N, N), C_ref(N, N);
        A.fill_random(1);
        B.fill_random(2);

        std::fprintf(stderr, "Computing for N=%d , please wait\n", N);
        gemm_reference(N, N, N, A.data, B.data, C_ref.data);

        const int warmup = N > 512 ? 1 : 3;
        const int runs = N <= 512 ? 11 : (N == 1024 ? 5 : 3);
        // For every N check all the optimizations ie, all the candidates

        for (const Candidate &c : candidates)
        {
            C.fill_zero();
            double sec = time_median(
                [&]
                { c.fn(N, N, N, A.data, B.data, C.data); }, warmup, runs);
            double err = max_rel_error(C.data, C_ref.data, C.size());

            bool ok = err <= 1e-4;
            double gf = gflops(N, N, N, sec);

            std::printf("%-12s %6d %12.3f %10.2f %12.2e %6s\n", c.name, N, sec * 1e3, gf, err, ok ? "OK" : "FAIL");
            std::fflush(stdout);
            if (csv)
                std::fprintf(csv, "%s,%d,%.3f,%.2f,%.2e\n", c.name, N, sec * 1e3, gf, err);
        }
    }
    if (csv)
        std::fclose(csv);
    return 0;
}

// #include <cstdio>
// #include "gemm.hpp"
// #include "matrix.hpp"
// #include "timer.hpp"

// int main()
// {
//     std::printf("%6s %12s %10s %12s %6s\n", "N", "median_ms", "GFLOPS", "rel_error", "check");
//     for (int N : {64, 128, 256, 512})
//     {
//         Matrix A(N, N), B(N, N), C(N, N), C_ref(N, N);
//         A.fill_random(1);
//         B.fill_random(2);

//         gemm_reference(N, N, N, A.data, B.data, C_ref.data);

//         C.fill_zero();

//         double sec = time_median(
//             [&]
//             { gemm_naive(N, N, N, A.data, B.data, C.data); }, 3, 11);

//         double err = max_rel_error(C.data, C_ref.data, C.size());
//         bool ok = err < 1e-4;

//         std::printf("%6d %12.3f %10.2f %12.2e%6s\n", N, sec * 1e3, gflops(N, N, N, sec), err, ok ? "OK" : "FAIL");
//     }
//     return 0;
// }
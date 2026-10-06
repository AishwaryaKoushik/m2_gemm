#include <cstdio>
#include "gemm.hpp"
#include "matrix.hpp"
#include "timer.hpp"

int main()
{
    std::printf("%6s %12s %10s %12s %6s\n", "N", "median_ms", "GFLOPS", "rel_error", "check");
    for (int N : {64, 128, 256, 512})
    {
        Matrix A(N, N), B(N, N), C(N, N), C_ref(N, N);
        A.fill_random(1);
        B.fill_random(2);

        gemm_reference(N, N, N, A.data, B.data, C_ref.data);

        C.fill_zero();

        double sec = time_median(
            [&]
            { gemm_naive_stub(N, N, N, A.data, B.data, C.data); }, 3, 11);

        double err = max_rel_error(C.data, C_ref.data, C.size());
        bool ok = err < 1e-4;

        std::printf("%6d %12.3f %10.2f %12.2e%6s\n", N, sec * 1e3, gflops(N, N, N, sec), err, ok ? "OK" : "FAIL");
    }
    return 0;
}
#pragma once
#include <chrono>
#include <cstddef>
#include <algorithm>
#include <cmath>
#include <vector>

template <class F>
double time_median(F &&f, int warmup, int runs)
{
    for (int i = 0; i < warmup; ++i)
        f(); // warming up so that system is stable

    std::vector<double> times;
    for (int i = 0; i < runs; ++i)
    {
        auto start = std::chrono::steady_clock::now();
        f();
        auto stop = std::chrono::steady_clock::now();

        times.emplace_back(std::chrono::duration<double>(stop - start).count()); //.count() extracts the numerical value of the duration in seconds. Ex - 0.002
    }

    std::sort(times.begin(), times.end());
    return times[times.size() / 2]; // return the median. Better suited than average since this is unaffected by outliers after sorting.
}

inline double gflops(int m, int n, int k, double seconds)
{
    return 2.0 * m * n * k / seconds / 1e9; // FLOPs - work, FLOPS/sec - work per sec, GLOPS - converting FLOPS to GFLOPS
}

inline double max_rel_error(const float *got, const float *ref, size_t n)
{
    double max_diff = 0.0, max_ref = 1e-30; // to avoid divide by 0
    for (size_t i = 0; i < n; ++i)
    {
        max_diff = std::max(max_diff, std::fabs(static_cast<double>(got[i] - ref[i])));
        max_ref = std::max(max_ref, std::fabs(static_cast<double>(ref[i])));
    }
    return max_diff / max_ref; // to get the error relative to the scale we are refering. error of 1 against reference scale of 1000 has way better performance than error 1 against reference scale of 10.
}
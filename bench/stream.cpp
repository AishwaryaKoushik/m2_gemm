#include <pthread.h>

#include <thread>
#include <algorithm>
#include <cstdlib>
#include <vector>
#include <chrono>
#include <cstddef>

static void triad_range(float *__restrict a, const float *__restrict b, const float *__restrict c, float s, size_t lo, size_t hi)
{
    for (size_t i = lo; i < hi; ++i)
    {
        a[i] = b[i] + s * c[i];
    }
}

void triad(float *a, const float *b, const float *c, float s, size_t n, size_t threads)
{
    if (threads == 1)
    {
        triad_range(a, b, c, s, 0, n);
        return;
    }

    std::vector<std::thread> pool;
    size_t chunk = n / threads;
    for (size_t t = 0; t < threads; ++t)
    {
        size_t lo = t * chunk;
        size_t hi = (t == threads - 1) ? n : lo + chunk;

        pool.emplace_back([=]
                          {
            pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);
            triad_range(a,b,c,s,lo,hi); });
    }
    for (auto &th : pool) // by reference because - otherwise it creates a copy and the thread is not copy-able
        th.join();
}

int main()
{
    pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);

    size_t n = 64ull * 1024 * 1024;
    const size_t bytes = n * sizeof(float);
    float *a = static_cast<float *>(std::aligned_alloc(128, bytes));
    float *b = static_cast<float *>(std::aligned_alloc(128, bytes));
    float *c = static_cast<float *>(std::aligned_alloc(128, bytes));

    if (!a || !b || !c)
    {
        std::fprintf(stderr, "Error allocating memory");
        return 1;
    }

    // Touch every page once, outside the timed region, so the OS actually
    // assigns the memory before we measure.
    for (size_t i = 0; i < n; ++i)
    {
        a[i] = 0.0f;
        b[i] = 1.0f;
        c[i] = 2.0f;
    }
    const float s = 3.0f; // expected result: 1 + 3*2 = 7
    std::FILE *csv = std::fopen("results/day4_stream.csv", "w");
    if (csv)
        std::fprintf(csv, "threads gflops_median gflops_best\n");
    std::printf("%8s %14s %14s\n", "threads", "GB/s(median)", "GB/s(best)");

    for (int threads : {1, 2, 4, 8, 12, 16, 24, 32, 36})
    {
        triad(a, b, c, s, n, threads); // warmup
        std::vector<double> t;
        for (int i = 0; i < 7; ++i)
        {
            auto t0 = std::chrono::steady_clock::now();
            triad(a, b, c, s, n, threads);
            auto t1 = std::chrono::steady_clock::now();
            t.emplace_back(std::chrono::duration<double>(t1 - t0).count());
        }
        std::sort(t.begin(), t.end());

        // bandwidth = bytes moved / time in seconds
        const double moved = 3.0 * sizeof(float) * static_cast<double>(n);
        const double best = moved / t.front() / 1e9;
        const double med = moved / t[t.size() / 2] / 1e9;
        std::printf("%8d %14.1f %14.1f\n", threads, med, best);
        std::fflush(stdout);
        if (csv)
            std::fprintf(csv, "%d,%.1f,%.1f\n", threads, med, best);
    }

    // cprrectness check
    bool ok = true;
    for (size_t i = 0; i < n; i += 4099)
    {
        if (a[i] != 7.0f)
        {
            ok = false;
            break;
        }
    }
    std::printf("\nresult check: %s\n", ok ? "OK" : "FAIL");

    if (csv)
        std::fclose(csv);
    std::free(a);
    std::free(b);
    std::free(c);

    return 0;
}
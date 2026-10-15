#include <arm_neon.h>
#include <pthread.h>
#include <algorithm>
#include <chrono>
#include <cstdio>
#include <vector>

template <int NACC>
__attribute__((noinline)) float fma_chain(long iters)
{
    float32x4_t acc[NACC];
    for (int a = 0; a < NACC; ++a)
        acc[a] = vdupq_n_f32(static_cast<float>(a));

    const float32x4_t x = vdupq_n_f32(1.0001f);
    const float32x4_t y = vdupq_n_f32(0.9999f);

    for (long i = 0; i < iters; ++i)
    {
        for (int a = 0; a < NACC; ++a)
        {
            acc[a] = vfmaq_f32(acc[a], x, y); // acc=acc+x*y - operates on 4 lanes at once
        }
    }

    float32x4_t sum = acc[0];
    for (int i = 0; i < NACC; ++i)
        sum = vaddq_f32(sum, acc[i]);
    return vaddvq_f32(sum);
}

using Clock = std::chrono::steady_clock; // so thta the clock doesnt keep moving forward and backward everytime

template <int NACC>
__attribute__((noinline)) double run(long iters, FILE *csv, float &sink)
{
    sink += fma_chain<NACC>(iters); // warmup run ; lets CPU clock rmap up
    std::vector<double> t;
    for (int a = 0; a < 5; ++a)
    {
        auto t0 = Clock::now();
        fma_chain<NACC>(iters);
        auto t1 = Clock::now();

        t.emplace_back(std::chrono::duration<double>(t1 - t0).count());
    }
    std::sort(t.begin(), t.end());

    // Each iteration - NACC FMAs x 4 lanes x 2 FLOPS
    const double flops = 8 * NACC * static_cast<double>(iters);
    const double best = flops / t.front() / 1e9;
    const double med = flops / t[(t.size() / 2)] / 1e9;

    std::printf("%6d %14.2f %14.2f\n", NACC, med, best);
    std::fflush(stdout);
    if (csv)
        std::fprintf(csv, "%d,%.2f,%.2f\n", NACC, med, best);
    return best;
}

int main()
{
    pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);

    const long iters = 200'000'000;
    float sink = 0.0f;

    std::FILE *csv = std::fopen("results/day4_peak.csv", "w");
    if (csv)
        std::fprintf(csv, "accumulators,glops_median,gflops_best\n");
    std::printf("%6s %14s %14s\n", "NACC", "GFLOPS(median)", "GFLOPS(best)");

    double best1 = run<1>(iters, csv, sink);
    run<2>(iters, csv, sink);
    run<4>(iters, csv, sink);
    run<8>(iters, csv, sink);
    run<12>(iters, csv, sink);
    run<16>(iters, csv, sink);
    run<24>(iters, csv, sink);
    run<28>(iters, csv, sink);
    run<32>(iters, csv, sink);
    run<36>(iters, csv, sink);

    // 1 FMA - 4 cycles: 1 acc - 8FLOPS per 4 cycle => 2FLOPS per cycle
    // clock(GHz) = GFLOPS/2
    std::printf("\nEstimated clock from the 1-accumulator chain: %.2f GHz "
                "(assumes 4-cycle FMA latency)\n",
                best1 / 2.0);
    std::printf("(checksum %g, ignore: it only keeps the compiler honest)\n", sink);
    if (csv)
        std::fclose(csv);

    return 0;
}

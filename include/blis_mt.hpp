#pragma once
#include <pthread.h>

#include <algorithm>
#include <atomic>
#include <condition_variable>
#include <cstddef>
#include <mutex>
#include <thread>
#include <vector>

#include "blis.hpp" // reuses AlignedBuf, pack_A, KernelFn, g_blis

inline constexpr int kMaxThreads = 16;

// A reusable barrier: wait() blocks until all n threads have called it.
class Barrier
{
public:
    explicit Barrier(int n) : n_(n), count_(n) {}
    void wait()
    {
        std::unique_lock<std::mutex> lk(m_);
        const int my_generation = gen_;
        if (--count_ == 0)
        { // last thread to arrive: release everyone
            ++gen_;
            count_ = n_;
            cv_.notify_all();
        }
        else
        {
            cv_.wait(lk, [&]
                     { return my_generation != gen_; });
        }
    }

private:
    std::mutex m_;
    std::condition_variable cv_;
    const int n_;
    int count_;
    int gen_ = 0;
};

// Pack only the strips [s0, s1) of a kc x nc block of B. Strip s covers columns
// [s*NR, s*NR + NR) and starts at Bp + s*NR*kc. Same layout as pack_B.
template <int NR>
inline void pack_B_strips(int kc, int nc, const float *B, int ldb, float *Bp,
                          int s0, int s1)
{
    for (int s = s0; s < s1; ++s)
    {
        const int jr = s * NR;
        const int nr = std::min(NR, nc - jr);
        float *dst = Bp + static_cast<size_t>(s) * NR * kc;
        for (int k = 0; k < kc; ++k)
        {
            for (int j = 0; j < nr; ++j)
                dst[k * NR + j] = B[static_cast<size_t>(k) * ldb + jr + j];
            for (int j = nr; j < NR; ++j)
                dst[k * NR + j] = 0.0f;
        }
    }
}

// Multithreaded C = A * B. T threads: the calling thread plus T-1 new ones.
template <int MR, int NR, KernelFn KERN>
GEMM_NOINLINE void gemm_blis_mt(int M, int N, int K,
                                const float *A, const float *B, float *C, int T)
{
    T = std::max(1, std::min(T, kMaxThreads));
    const int MC = g_blis.MC, KC = g_blis.KC, NC = g_blis.NC;

    // One shared Bp, and one private Ap per thread. All allocated here, before any
    // thread starts, and reused across calls.
    static AlignedBuf bbuf;
    static AlignedBuf abufs[kMaxThreads];
    float *Bp = bbuf.get(static_cast<size_t>((NC + NR - 1) / NR * NR) * KC);
    float *Ap_of[kMaxThreads];
    for (int t = 0; t < T; ++t)
        Ap_of[t] = abufs[t].get(static_cast<size_t>((MC + MR - 1) / MR * MR) * KC);

    Barrier bar(T);
    std::atomic<int> next_block{0};

    auto worker = [&](int tid)
    {
        pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0); // prefer P-cores
        float *Ap = Ap_of[tid];
        alignas(16) float tmp[MR * NR]; // this thread's scratch tile for edge tiles

        // Zero this thread's share of the rows of C.
        {
            const size_t r0 = static_cast<size_t>(M) * tid / T;
            const size_t r1 = static_cast<size_t>(M) * (tid + 1) / T;
            std::fill(C + r0 * N, C + r1 * N, 0.0f);
        }
        bar.wait();

        for (int jc = 0; jc < N; jc += NC)
        {
            const int nc = std::min(NC, N - jc);
            const int nstrips = (nc + NR - 1) / NR;
            for (int pc = 0; pc < K; pc += KC)
            {
                const int kc = std::min(KC, K - pc);
                const int nblocks = (M + MC - 1) / MC;

                // Phase 1: reset the work counter, then each thread packs its share of B.
                if (tid == 0)
                    next_block.store(0, std::memory_order_relaxed);
                pack_B_strips<NR>(kc, nc, B + static_cast<size_t>(pc) * N + jc, N, Bp,
                                  nstrips * tid / T, nstrips * (tid + 1) / T);
                bar.wait(); // Bp complete (this also publishes the counter reset)

                // Phase 2: grab ic-blocks until none are left.
                for (;;)
                {
                    const int b = next_block.fetch_add(1, std::memory_order_relaxed);
                    if (b >= nblocks)
                        break;
                    const int ic = b * MC;
                    const int mc = std::min(MC, M - ic);
                    pack_A<MR>(mc, kc, A + static_cast<size_t>(ic) * K + pc, K, Ap);

                    for (int jr = 0; jr < nc; jr += NR)
                    {
                        const int nr = std::min(NR, nc - jr);
                        const float *bpanel = Bp + static_cast<size_t>(jr / NR) * NR * kc;
                        for (int ir = 0; ir < mc; ir += MR)
                        {
                            const int mr = std::min(MR, mc - ir);
                            const float *apanel = Ap + static_cast<size_t>(ir / MR) * MR * kc;
                            float *c = C + static_cast<size_t>(ic + ir) * N + (jc + jr);
                            if (mr == MR && nr == NR)
                            {
                                KERN(kc, apanel, bpanel, c, N);
                            }
                            else
                            {
                                std::fill(tmp, tmp + MR * NR, 0.0f);
                                KERN(kc, apanel, bpanel, tmp, NR);
                                for (int i = 0; i < mr; ++i)
                                    for (int j = 0; j < nr; ++j)
                                        c[i * N + j] += tmp[i * NR + j];
                            }
                        }
                    }
                }
                bar.wait(); // everyone is done reading Bp before it is repacked
            }
        }
    };

    std::vector<std::thread> pool;
    for (int t = 1; t < T; ++t)
        pool.emplace_back(worker, t);
    worker(0); // the calling thread is thread 0
    for (auto &th : pool)
        th.join();
}
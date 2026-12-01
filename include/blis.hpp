#pragma once
#include "microkernel.hpp"
#include "gemm.hpp"
#include <algorithm>
#include <cstdlib>
#include <cstddef>
#include <new>

// Cache blocking parameters
struct BlisParams
{
    int MC = 128;
    int KC = 256;
    int NC = 1024;
};
inline BlisParams g_blis; // global so that different configurations can be used

// Allocating buffer and reusing it

struct AlignedBuf
{
    float *p = nullptr;
    size_t cap = 0;

    float *get(size_t n)
    {
        if (n > cap)
        {
            std::free(p);
            size_t bytes = static_cast<size_t>(n * sizeof(float) + 127) / 128 * 128;
            p = static_cast<float *>(std::aligned_alloc(128, bytes)); // 128-byte alligned with size bytes
            cap = n;
        }
        return p;
    }
    ~AlignedBuf()
    {
        std::free(p);
    }
};

// Pack an mc x kc block of A (row-major, leading dim lda) into MR-row strips.
// Output element (i, k) of a strip lives at k*MR + i. Missing rows become 0.
// lda is the number of cols in the full matrix
template <int MR>
inline void pack_A(int mc, int kc, const float *A, int lda, float *Ap)
{
    for (int ir = 0; ir < mc; ir += MR)
    {
        int mr = std::min(MR, mc - ir);
        for (int k = 0; k < kc; ++k)
        {
            // Rule of thumb to access matrix values -
            //  (row iterator) * total number of cols of that matrix + col iterator
            // lda = original matrix row stride ie, no of cols in A
            for (int i = 0; i < mr; ++i)
                Ap[k * MR + i] = A[(ir + i) * lda + k];
            for (int i = mr; i < MR; ++i)
                Ap[k * MR + i] = 0.0f;
        }
        Ap += MR * kc;
    }
}

// Pack a kc x nc block of B into NR col strips
template <int NR>
inline void pack_B(int kc, int nc, const float *B, int ldb, float *Bp)
{
    for (int jr = 0; jr < nc; jr += NR)
    {
        int nr = std::min(NR, nc - jr);
        for (int k = 0; k < kc; ++k)
        {
            // B is kc*NR but we dont need to change the positioning as we need row major only for B.
            // So instead of changing the index ie, Bp[] nad B[], we have swapped the loops
            // outer loop is running through the cols and inner loop is running through the rows
            // row iterator = k, col iterator=j, outer col iterator=jr,
            // ldb= original matrix low stride ie, leading dimension of B matrix ie, number of cols in the original matrix
            for (int j = 0; j < nr; ++j)
                Bp[k * NR + j] = B[k * ldb + jr + j];
            for (int j = nr; j < NR; ++j)
                Bp[k * NR + j] = 0.0f;
        }
        Bp += kc * NR;
    }
}

using KernelFn = void (*)(int, const float *, const float *, float *, int);
template <int MR, int NR, KernelFn KERN, bool PACK_ONLY = false>
GEMM_NOINLINE void gemm_blis(int M, int N, int K, const float *A, const float *B, float *C)
{
    int MC = g_blis.MC, NC = g_blis.NC, KC = g_blis.KC;
    AlignedBuf abuf, bbuf;
    // allocating MR aligned and NR aligned buffers
    float *Ap = abuf.get(static_cast<size_t>(MC + MR - 1) / MR * MR * KC);
    float *Bp = bbuf.get(static_cast<size_t>((NC + NR - 1) / NR * NR) * KC);

    // kernel does C+=., therefore starting from 0
    for (size_t i = 0; i < static_cast<size_t>(M) * N; ++i)
        C[i] = 0.0f;

    alignas(16) float tmp[MR * NR]; // scratch tile for partial edge tiles
    (void)tmp;                      // to avoid "tmp unused" flag when we're checking PACK_ONLY

    for (int jc = 0; jc < N; jc += NC) // picking cols of B
    {
        int nc = std::min(NC, N - jc);     // for padding the remaining incase of odd sizes
        for (int pc = 0; pc < K; pc += KC) // picking rows of B, cols of A
        {
            int kc = std::min(KC, K - pc);
            pack_B<NR>(kc, nc, B + static_cast<size_t>(pc) * N + jc, N, Bp);
            for (int ic = 0; ic < M; ic += MC) // picking rows of A
            {
                int mc = std::min(MC, M - ic);
                pack_A<MR>(mc, kc, A + static_cast<size_t>(ic) * K + pc, K, Ap);

                if constexpr (!PACK_ONLY)
                {
                    for (int jr = 0; jr < nc; jr += NR) // cols of B micro panel
                    {
                        int nr = std::min(NR, nc - jr);
                        const float *bpanel = Bp + static_cast<size_t>(jr / NR) * NR * kc;
                        for (int ir = 0; ir < mc; ir += MR) // rows of A
                        {
                            int mr = std::min(MR, mc - ir);
                            const float *apanel = Ap + static_cast<size_t>(ir / MR) * MR * kc;
                            float *c = C + static_cast<size_t>(ic + ir) * N + jc + jr;

                            if (mr == MR && nr == NR)
                                KERN(kc, apanel, bpanel, c, N);
                            else
                            {
                                std::fill(tmp, tmp + MR * NR, 0.0f);
                                KERN(kc, apanel, bpanel, tmp, NR);
                                for (int i = 0; i < mr; ++i)
                                {
                                    for (int j = 0; j < nr; ++j)
                                    {
                                        c[i * N + j] += tmp[i * NR + j];
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    if constexpr (PACK_ONLY)
    {
        C[0] = Ap[0] + Bp[0];
    }
}
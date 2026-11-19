#pragma once
#include <cstddef>
#include <algorithm>

#define GEMM_NOINLINE __attribute__((noinline))

/*
    Accumulation done in double precision used for accuracy.
    Slow and used only for reference
    Trusted answer
*/
inline void gemm_reference(int M, int N, int K, const float *A, const float *B, float *C)
{
    for (int i = 0; i < M; ++i)
    {
        for (int j = 0; j < N; ++j)
        {
            double acc = 0.0;
            for (int k = 0; k < K; ++k)
            {
                acc += static_cast<double>(A[i * K + k] * B[k * N + j]);
            }
            C[i * N + j] = static_cast<float>(acc);
        }
    }
}

/*
    Simplest naive implementation
    Will be optimised later
*/
inline GEMM_NOINLINE void gemm_naive(int M, int N, int K, const float *A, const float *B, float *C)
{
    for (int i = 0; i < M; ++i)
    {
        for (int j = 0; j < N; ++j)
        {
            float acc = 0.0f;
            for (int k = 0; k < K; ++k)
            {
                acc += (A[i * K + k] * B[k * N + j]);
            }
            C[i * N + j] = acc;
        }
    }
}

/*
    restrict is a promise to the compiler. it doesnt physically separate the memory of A, B and C but promises that A,B and C do not have overlapping memory
    without this compiler should worry about the C writes affecting further A and B reads.
*/
inline GEMM_NOINLINE void gemm_ikj(int M, int N, int K, const float *__restrict A, const float *__restrict B, float *__restrict C)
{
    for (size_t idx = 0; idx < static_cast<size_t>(M) * N; ++idx)
        C[idx] = 0.0f;

    for (int i = 0; i < M; ++i)
    {
        for (int k = 0; k < K; ++k)
        {
            float a = A[i * K + k];
            for (int j = 0; j < N; ++j)
            {
                C[i * N + j] += a * B[k * N + j];
            }
        }
    }
}

template <int BLK>
inline GEMM_NOINLINE void gemm_tiled(int M, int N, int K, const float *__restrict A, const float *__restrict B, float *__restrict C)
{
    for (size_t idx = 0; idx < static_cast<size_t>(M) * N; ++idx)
        C[idx] = 0.0f;

    for (int ii = 0; ii < M; ii += BLK)
    {
        const int i_end = std::min(ii + BLK, M);
        for (int kk = 0; kk < K; kk += BLK)
        {
            const int k_end = std::min(kk + BLK, K);
            for (int jj = 0; jj < N; jj += BLK)
            {
                const int j_end = std::min(jj + BLK, N);

                for (int i = ii; i < i_end; ++i)
                { // since ii, jj, kk are bloack starts and i_end, j_end and k_end are block ends
                    for (int k = kk; k < k_end; ++k)
                    {
                        float a = A[i * K + k];
                        for (int j = jj; j < j_end; ++j)
                        {
                            C[i * N + j] += a * B[k * N + j];
                        }
                    }
                }
            }
        }
    }
}

/*
    Benchmarking - measuring how fast my code is ie, how fast the operations are performed
    inline - telling the compiler - hey compiler, replace the function call with its body.
        this saves times as the normal flow - in main(), f() => go to the f(), return, come back to main(). Has a lot of overhead
        function call boundary disappears
    noinline - hey compiler, do not insert the function body here. Avoids the optimizer merge the func code into the benchmark code

    inline in header files like these also means linkage/ODR rules that says thay the function will be included in all the files that include it
    butit doesnt guarantee that the compiler will actually inline that func
    it is safe to define in a header but noinlin says dont inline it for benchmarking

    For variables in header files - inline is used to avoid multiple linkage errors
    For ex, when 2 files include hte header file which has inline var,
        if its not inline - both may have its own implementation of the var
        if inline - refers to the same variable across the program. Chnages made in one reflect everywhere
*/
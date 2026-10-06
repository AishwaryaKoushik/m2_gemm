#pragma once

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
inline void gemm_naive_stub(int M, int N, int K, const float *A, const float *B, float *C)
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
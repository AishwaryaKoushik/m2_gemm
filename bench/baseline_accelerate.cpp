#include "baseline_common.hpp"

#define ACCELERATE_NEW_LAPACK
#include <Accelerate/Accelerate.h>

// Row-major C = A*B with beta = 0, so C does not need to be zeroed first.
static void sgemm_accelerate(int M, int N, int K, const float *A, const float *B, float *C)
{
    cblas_sgemm(CblasRowMajor, CblasNoTrans, CblasNoTrans, M, N, K,
                1.0f, A, K, B, N, 0.0f, C, N);
}

int main(int argc, char **argv)
{
    return run_baseline("accelerate", sgemm_accelerate, argc, argv);
}
#include "baseline_common.hpp"
#include <cblas.h> // OpenBLAS's header (found via the include path set in CMake)

static void sgemm_openblas(int M, int N, int K, const float *A, const float *B, float *C)
{
    cblas_sgemm(CblasRowMajor, CblasNoTrans, CblasNoTrans, M, N, K,
                1.0f, A, K, B, N, 0.0f, C, N);
}

int main(int argc, char **argv)
{
    openblas_set_num_threads(1); // call the API instead of trusting the env var
    std::printf("openblas threads=%d\nconfig: %s\n",
                openblas_get_num_threads(), openblas_get_config());
    return run_baseline("openblas", sgemm_openblas, argc, argv);
}
#pragma once
#include "gemm.hpp"
#include <arm_neon.h>

inline GEMM_NOINLINE void microkernel_8x8(int kc, const float *A, const float *B, float *C, int ldc)
{
    float32x4_t c[8][2];
    for (int i = 0; i < 8; ++i)
    {
        c[i][0] = vdupq_n_f32(0);
        c[i][1] = vdupq_n_f32(0);
    }

#define ROW8x8(i, av, lane)                           \
    c[i][0] = vfmaq_laneq_f32(c[i][0], b0, av, lane); \
    c[i][1] = vfmaq_laneq_f32(c[i][1], b1, av, lane);

    for (int k = 0; k < kc; ++k)
    {
        const float32x4_t a0 = vld1q_f32(A), a1 = vld1q_f32(A + 4);
        const float32x4_t b0 = vld1q_f32(B), b1 = vld1q_f32(B + 4);
        ROW8x8(0, a0, 0) ROW8x8(1, a0, 1) ROW8x8(2, a0, 2) ROW8x8(3, a0, 3) ROW8x8(4, a1, 0) ROW8x8(5, a1, 1) ROW8x8(6, a1, 2) ROW8x8(7, a1, 3);

        A += 8;
        B += 8;
    }
#undef ROW8x8
    for (int i = 0; i < 8; ++i)
    {
        float *row = C + i * ldc;
        vst1q_f32(row, vaddq_f32(vld1q_f32(row), c[i][0]));
        vst1q_f32(row + 4, vaddq_f32(vld1q_f32(row + 4), c[i][1]));
    }
}

inline GEMM_NOINLINE void microkernel_8x12(int kc, const float *A, const float *B, float *C, int ldc)
{
    float32x4_t c[8][3];
    for (int i = 0; i < 8; ++i)
    {
        for (int j = 0; j < 3; ++j)
        {
            c[i][j] = vdupq_n_f32(0);
        }
    }

#define ROW8x12(i, av, lane)                          \
    c[i][0] = vfmaq_laneq_f32(c[i][0], b0, av, lane); \
    c[i][1] = vfmaq_laneq_f32(c[i][1], b1, av, lane); \
    c[i][2] = vfmaq_laneq_f32(c[i][2], b2, av, lane);

    for (int k = 0; k < kc; ++k)
    {
        const float32x4_t a0 = vld1q_f32(A), a1 = vld1q_f32(A + 4);
        const float32x4_t b0 = vld1q_f32(B), b1 = vld1q_f32(B + 4), b2 = vld1q_f32(B + 8);
        ROW8x12(0, a0, 0) ROW8x12(1, a0, 1) ROW8x12(2, a0, 2) ROW8x12(3, a0, 3) ROW8x12(4, a1, 0) ROW8x12(5, a1, 1) ROW8x12(6, a1, 2) ROW8x12(7, a1, 3);

        A += 8;
        B += 12;
    }
#undef ROW8x12

    for (int i = 0; i < 8; ++i)
    {
        float *row = C + i * ldc;
        for (int j = 0; j < 3; ++j)
        {
            vst1q_f32(row + 4 * j, vaddq_f32(vld1q_f32(row + 4 * j), c[i][j]));
        }
    }
}

inline GEMM_NOINLINE void microkernel_4x16(int kc, const float *A, const float *B, float *C, int ldc)
{
    float32x4_t c[4][4];
    for (int i = 0; i < 4; ++i)
    {
        for (int j = 0; j < 4; ++j)
        {
            c[i][j] = vdupq_n_f32(0);
        }
    }

#define ROW4x16(i)                                 \
    c[i][0] = vfmaq_laneq_f32(c[i][0], b0, a0, i); \
    c[i][1] = vfmaq_laneq_f32(c[i][1], b1, a0, i); \
    c[i][2] = vfmaq_laneq_f32(c[i][2], b2, a0, i); \
    c[i][3] = vfmaq_laneq_f32(c[i][3], b3, a0, i);

    for (int k = 0; k < kc; ++k)
    {
        const float32x4_t a0 = vld1q_f32(A);
        const float32x4_t b0 = vld1q_f32(B), b1 = vld1q_f32(B + 4), b2 = vld1q_f32(B + 8), b3 = vld1q_f32(B + 12);
        ROW4x16(0) ROW4x16(1) ROW4x16(2) ROW4x16(3);

        A += 4;
        B += 16;
    }

    for (int i = 0; i < 4; ++i)
    {
        float *row = C + i * ldc;
        for (int j = 0; j < 4; ++j)
        {
            vst1q_f32(row + 4 * j, vaddq_f32(vld1q_f32(row + 4 * j), c[i][j]));
        }
    }
}
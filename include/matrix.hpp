#pragma once
#include <cstddef>
#include <cstdlib>
#include <new>
#include <random>

struct Matrix
{
    int rows;
    int cols;
    float *data;

    Matrix(int r, int c) : rows(r), cols(c), data(nullptr)
    {
        size_t bytes = static_cast<size_t>(r) * c * sizeof(float);
        size_t padded = (bytes + 127) / 128 * 128;
        data = static_cast<float *>(std::aligned_alloc(128, padded));

        if (!data)
            throw std::bad_alloc();
    }

    ~Matrix() { std::free(data); }

    Matrix(const Matrix &other) = delete;            // deletes copy constructor. dont to avoid Matrix B(A) or Matrix B=A
    Matrix &operator=(const Matrix &other) = delete; // done to avoid copy assignment. to avoid B=A

    float &operator()(int r, int c) { return data[static_cast<size_t>(r) * cols + c]; }             // can modify the value of data
    const float &operator()(int r, int c) const { return data[static_cast<size_t>(r) * cols + c]; } // can only read the value of data

    size_t size() const { return static_cast<size_t>(rows) * cols; }

    void fill_zero()
    {
        for (size_t i = 0; i < size(); ++i)
            data[i] = 0.0f;
    }

    void fill_random(unsigned seed)
    {
        std::mt19937 gen(seed);
        std::uniform_real_distribution<float> dist(-1.0f, 1.0f);
        for (size_t i = 0; i < size(); ++i)
            data[i] = dist(gen);
    }
};

/*
Notes :

data is a pointer to the first float. Memory from aligned_alloc is never freed automatically, so the destructor (~Matrix) frees it when the object goes out of scope.
= delete on the copy operations stops accidental copies.
operator() lets you write A(2, 3) instead of A.data[2 * A.cols + 3].


    r × c floats
      ↓
calculate required bytes
      ↓
round allocation size UP to 128-byte multiple
      ↓
allocate memory whose START address is 128-byte aligned
      ↓
store pointer in data


pragma once - includes the header file only once per compilation unit. Ex - main.cpp includes matrix.hpp and matrix.hpp includes another header file, then that header file will be included only once in main.cpp. This prevents multiple definition errors.
*/

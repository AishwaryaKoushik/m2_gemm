cmake_minimum_required(VERSION 3.20)
project(m2_gemm CXX)


set(CMAKE_CXX_STANDARD 17) 
#Set the C++ standard to C++17. This ensures that the compiler uses the features and syntax of the C++17 standard.

set(CMAKE_CXX_STANDARD_REQUIRED ON)
 #* Ensure that the specified C++ standard is required. This prevents the compiler from falling back to an older standard if C++17 is not supported.

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

 #* If the build type is not specified, set it to Release by default. This ensures that the build is optimized for performance.


set(CMAKE_CXX_FLAGS_RELEASE "-O3")

# * Set the compiler flags for the Release build type. The "-O3" flag enables high-level optimizations for better performance.


add_compile_options(-mcpu=native -Wall -Wextra)
#* Add additional compiler options. The "-mcpu=native" flag optimizes the code for the host CPU architecture(uses all instructions in the CPU), while "-Wall" and "-Wextra" enable additional warning messages to help catch potential issues in the code.


include_directories(include)
# * Include the "include" directory in the search path for header files. This allows the compiler to find and use the header files located in this directory.

add_executable(bench bench/main.cpp)
#* Create an executable target named "bench" using the source file "bench/main.cpp". This will compile the specified source file and link it to create the final executable.

find_package(Threads REQUIRED)
#Finds the compiler's thread support

add_executable(peak bench/peak.cpp)
add_executable(stream bench/stream.cpp)
add_executable(kernel_bench bench/kernel_bench.cpp)

target_link_libraries(stream Threads::Threads)
#Connects the dependency to the target ie, gives stream the thread-related build requirements

add_executable(blis_bench bench/blis_bench.cpp)
add_executable(tune_bench bench/tune_bench.cpp)

add_executable(mt_bench bench/mt_bench.cpp)
target_link_libraries(mt_bench Threads::Threads)

add_executable(baseline_accelerate bench/baseline_accelerate.cpp)
target_link_libraries(baseline_accelerate "-framework Accelerate" Threads::Threads)

set(OPENBLAS_PREFIX /opt/homebrew/opt/openblas)
if(EXISTS ${OPENBLAS_PREFIX}/include/cblas.h)
  add_executable(baseline_openblas bench/baseline_openblas.cpp)
  target_include_directories(baseline_openblas PRIVATE ${OPENBLAS_PREFIX}/include)
  target_link_directories(baseline_openblas PRIVATE ${OPENBLAS_PREFIX}/lib)
  target_link_libraries(baseline_openblas openblas Threads::Threads)
else()
  message(WARNING "OpenBLAS not found at ${OPENBLAS_PREFIX}; baseline_openblas not built")
endif()




 
#[[                    CMake
#                    │
#                      ▼
#             Project: m2_gemm
#                      │
#                      ▼
#                  C++17
#                      │
#                      ▼
#              Release build
#                      │
#                      ▼
                    -O3
                      │
                      ▼
        Optimize for this CPU (-mcpu=native)
                      │
                      ▼
             Enable warnings
             (-Wall -Wextra)
                      │
                      ▼
          Search headers in include/
                      │
                      ▼
       Compile bench/main.cpp
                      │
                      ▼
              executable: bench
]]


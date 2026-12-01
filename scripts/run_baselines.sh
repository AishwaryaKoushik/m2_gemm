#!/bin/bash
set -e
cd "$(dirname "$0")/.."
mkdir -p results

echo "=== Accelerate, 1 thread ==="
VECLIB_MAXIMUM_THREADS=1 ./build/baseline_accelerate 1T | tee results/day9_accelerate_1T.txt
sleep 45
echo "=== Accelerate, default threads ==="
./build/baseline_accelerate default | tee results/day9_accelerate_default.txt
sleep 45
for t in 1 4 8; do
  echo "=== OpenBLAS, $t threads ==="
  OPENBLAS_NUM_THREADS=$t ./build/baseline_openblas ${t}T | tee results/day9_openblas_${t}T.txt
  sleep 45
done
Predictions
8x8 kernel at kc=256 will reach 70% GFLOPS
Best shape - 8x12 because - max FLOPS per k and the total accumulators reqd = 29 which is within the limit of 32. If this doesnt work, it is because of spills.
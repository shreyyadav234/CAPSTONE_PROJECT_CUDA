#ifndef SOBEL_KERNEL_CUH
#define SOBEL_KERNEL_CUH

__global__ void sobel_kernel(unsigned char* input, unsigned char* output, int width, int height);

#endif
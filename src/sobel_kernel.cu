#include "sobel_kernel.cuh"
#include <cuda_runtime.h>

__global__ void sobel_kernel(unsigned char* input, unsigned char* output, int width, int height) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    if (x < 1 || x >= width - 1 || y < 1 || y >= height - 1) {
        if (x < width && y < height) output[y * width + x] = 0;
        return;
    }

    int idx = y * width + x;

    // Sobel Gx
    int gx = -input[(y-1)*width + (x-1)] - 2 * input[y*width + (x-1)] - input[(y+1)*width + (x-1)]
           +  input[(y-1)*width + (x+1)] + 2 * input[y*width + (x+1)] + input[(y+1)*width + (x+1)];

    // Sobel Gy
    int gy = -input[(y-1)*width + (x-1)] - 2 * input[(y-1)*width + x] - input[(y-1)*width + (x+1)]
           +  input[(y+1)*width + (x-1)] + 2 * input[(y+1)*width + x] + input[(y+1)*width + (x+1)];

    int magnitude = abs(gx) + abs(gy);
    if (magnitude > 255) magnitude = 255;

    output[idx] = static_cast<unsigned char>(magnitude);
}
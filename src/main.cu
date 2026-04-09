#include "image_io.h"
#include "sobel_kernel.cuh"
#include <cuda_runtime.h>
#include <iostream>
#include <string>

#define CHECK_CUDA(err) \
    if (err != cudaSuccess) { \
        std::cerr << "CUDA Error: " << cudaGetErrorString(err) << std::endl; \
        exit(-1); \
    }

int main(int argc, char** argv) {
    if (argc != 3) {
        std::cerr << "Usage: " << argv[0] << " <input.pgm> <output.pgm>" << std::endl;
        return -1;
    }

    std::string input_file = argv[1];
    std::string output_file = argv[2];

    Image img = load_pgm(input_file);
    std::cout << "Loaded " << img.width << "x" << img.height << " image" << std::endl;

    size_t size = img.width * img.height * sizeof(unsigned char);

    unsigned char *d_input = nullptr, *d_output = nullptr;
    CHECK_CUDA(cudaMalloc(&d_input, size));
    CHECK_CUDA(cudaMalloc(&d_output, size));
    CHECK_CUDA(cudaMemcpy(d_input, img.data.data(), size, cudaMemcpyHostToDevice));

    // Timing
    cudaEvent_t start, stop;
    CHECK_CUDA(cudaEventCreate(&start));
    CHECK_CUDA(cudaEventCreate(&stop));
    CHECK_CUDA(cudaEventRecord(start));

    dim3 block(16, 16);
    dim3 grid((img.width + block.x - 1) / block.x, (img.height + block.y - 1) / block.y);
    sobel_kernel<<<grid, block>>>(d_input, d_output, img.width, img.height);
    CHECK_CUDA(cudaGetLastError());

    CHECK_CUDA(cudaEventRecord(stop));
    CHECK_CUDA(cudaEventSynchronize(stop));

    float ms = 0;
    CHECK_CUDA(cudaEventElapsedTime(&ms, start, stop));
    std::cout << "GPU Kernel time: " << ms << " ms" << std::endl;

    Image out_img{img.width, img.height, std::vector<unsigned char>(img.width * img.height)};
    CHECK_CUDA(cudaMemcpy(out_img.data.data(), d_output, size, cudaMemcpyDeviceToHost));

    save_pgm(output_file, out_img);

    cudaFree(d_input);
    cudaFree(d_output);
    cudaEventDestroy(start);
    cudaEventDestroy(stop);

    std::cout << "Edge detection complete! Output saved to " << output_file << std::endl;
    return 0;
}
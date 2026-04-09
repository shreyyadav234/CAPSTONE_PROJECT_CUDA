# CUDA-Accelerated Sobel Edge Detection (GPU Capstone Project)

**Author:** Shrey  
**Course:** CUDA at Scale for the Enterprise (Coursera)

## Project Overview
This project implements a high-performance Sobel edge-detection filter entirely on the GPU using CUDA.  
It processes grayscale PGM images and produces edge-highlighted output images.  
The custom CUDA kernel demonstrates parallel 2D convolution – a core technique used in computer vision and enterprise image-processing pipelines.

**Why GPU?**  
- Massive speedup on large images (demonstrated with timing).  
- Shows memory management, kernel launch, and CUDA events – directly from course labs.

**Personal Goal Alignment**  
Image preprocessing is a foundational step in modern ML/computer-vision workloads. This project gave me hands-on experience I can directly apply to future TensorFlow/PyTorch GPU pipelines.

## How to Build & Run
```bash
make          # compiles with nvcc
./run.sh data/input.pgm data/output.pgm
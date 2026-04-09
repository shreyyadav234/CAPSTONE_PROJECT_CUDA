NVCC := nvcc
CUDA_PATH ?= /usr/local/cuda
TARGET := bin/edge_detect

SOURCES := src/main.cu src/sobel_kernel.cu src/image_io.cu
INCLUDES := -I$(CUDA_PATH)/include
LIBS := -L$(CUDA_PATH)/lib64 -lcudart

all: $(TARGET)

$(TARGET): $(SOURCES)
	mkdir -p bin
	$(NVCC) -o $@ $^ $(INCLUDES) $(LIBS) -O2 --gpu-architecture=compute_70

clean:
	rm -rf bin/*
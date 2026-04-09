#ifndef IMAGE_IO_H
#define IMAGE_IO_H

#include <vector>
#include <string>

struct Image {
    int width;
    int height;
    std::vector<unsigned char> data;
};

Image load_pgm(const std::string& filename);
void save_pgm(const std::string& filename, const Image& img);

#endif
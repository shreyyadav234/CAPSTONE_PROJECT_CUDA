#include "image_io.h"
#include <fstream>
#include <stdexcept>

Image load_pgm(const std::string& filename) {
    std::ifstream file(filename, std::ios::binary);
    if (!file) throw std::runtime_error("Cannot open input file: " + filename);

    std::string magic;
    file >> magic;
    if (magic != "P5") throw std::runtime_error("Only binary P5 PGM supported");

    int w, h, maxv;
    file >> w >> h >> maxv;
    file.ignore(1);  // skip newline

    Image img{w, h, std::vector<unsigned char>(w * h)};
    file.read(reinterpret_cast<char*>(img.data.data()), w * h);
    return img;
}

void save_pgm(const std::string& filename, const Image& img) {
    std::ofstream file(filename, std::ios::binary);
    file << "P5\n" << img.width << " " << img.height << "\n255\n";
    file.write(reinterpret_cast<const char*>(img.data.data()), img.data.size());
}
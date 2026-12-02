#include <iostream>
#include <chrono>
#include <cstdint>

int main() {
    auto start = std::chrono::high_resolution_clock::now();
    uint64_t acc = 0;
    for (uint64_t i = 0; i < 20000000; ++i) {
        acc += (i * 3) ^ (i >> 2);
    }
    auto end = std::chrono::high_resolution_clock::now();
    auto us = std::chrono::duration_cast<std::chrono::microseconds>(end - start).count();
    std::cout << "Result: " << acc << " | Time: " << us << " us\n";
    return 0;
}

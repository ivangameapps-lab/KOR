#include <cstdlib>
#include <iostream>
#include <chrono>
#include <cstdint>

int main(int argc, char** argv) {
    uint64_t n = argc > 1 ? strtoull(argv[1], nullptr, 10) : 100000000;
    auto start = std::chrono::high_resolution_clock::now();
    // Барьер: без него чистый цикл уезжает выше start и «стоит 0 мкс».
    asm volatile("" : "+r"(n) : : "memory");
    uint64_t sum = 0;
    for (uint64_t i = 1; i <= n; ++i) {
        sum += i * i;
    }
    auto end = std::chrono::high_resolution_clock::now();
    auto us = std::chrono::duration_cast<std::chrono::microseconds>(end - start).count();
    std::cout << "Result: " << sum << " | Time: " << us << " us\n";
    return 0;
}

#include <cstdlib>
#include <iostream>
#include <chrono>
#include <cstdint>

static uint64_t fib(uint64_t n) {
    if (n <= 1) return n;
    return fib(n - 1) + fib(n - 2);
}

volatile uint64_t g_n = 42;
volatile uint64_t g_out = 0;

int main(int argc, char** argv) {
    uint64_t n = argc > 1 ? strtoull(argv[1], nullptr, 10) : 42;
    g_n = n;
    auto start = std::chrono::high_resolution_clock::now();
    // Барьер, чтобы чистый вызов fib не уехал выше start и не «стоил 0 мкс».
    asm volatile("" ::: "memory");
    uint64_t r = fib(g_n);
    g_out = r;
    asm volatile("" ::: "memory");
    auto end = std::chrono::high_resolution_clock::now();
    auto us = std::chrono::duration_cast<std::chrono::microseconds>(end - start).count();
    std::cout << "fib(42) = " << r << " | Time: " << us << " us\n";
    return 0;
}

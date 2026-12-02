#include <iostream>
#include <chrono>
#include <cstdint>

volatile int g_sink = 0;

int main() {
    auto start = std::chrono::high_resolution_clock::now();
    for (int i = 0; i < 1000000; ++i) {
        int* ptr = new int[16];
        ptr[0] = i;
        // Барьер: адрес «уходит» наружу, иначе компилятор выбрасывает
        // пару new/delete вместе с записью.
        asm volatile("" ::"r"(ptr) : "memory");
        delete[] ptr;
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::cout << "Time: "
              << std::chrono::duration_cast<std::chrono::microseconds>(end - start).count()
              << " us\n";
}

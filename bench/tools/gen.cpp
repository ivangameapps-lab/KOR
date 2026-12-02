// Генератор входного файла: N случайных чисел, по одному в строке.
#include <cstdio>
#include <cstdlib>
#include <cstdint>

int main(int argc, char** argv) {
    int count = argc > 1 ? atoi(argv[1]) : 2000000;
    FILE* f = fopen(argc > 2 ? argv[2] : "nums.txt", "wb");
    uint64_t x = 88172645463325252ull;
    for (int i = 0; i < count; ++i) {
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        fprintf(f, "%llu\n", (unsigned long long)(x % 1000000));
    }
    fclose(f);
    return 0;
}

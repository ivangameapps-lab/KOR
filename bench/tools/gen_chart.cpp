#include <cstdio>
#include <cstdint>
#include <cstdlib>
int main(int argc, char** argv) {
    int rows = argc > 1 ? atoi(argv[1]) : 2000;
    FILE* f = fopen(argc > 2 ? argv[2] : "metrics.csv", "wb");
    uint64_t x = 88172645463325252ull;
    for (int i = 0; i < rows; ++i) {
        x ^= x << 13; x ^= x >> 7; x ^= x << 17;
        fprintf(f, "service-%04d,%llu\n", i, (unsigned long long)(x % 500000));
    }
    fclose(f);
    return 0;
}

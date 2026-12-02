#include <cstdio>
#include <cstdint>
#include <cstdlib>

int main(int argc, char** argv) {
    int total_words = argc > 1 ? atoi(argv[1]) : 2000000;
    const char* path = argc > 2 ? argv[2] : "corpus.txt";
    FILE* f = fopen(path, "wb");
    uint64_t x = 88172645463325252ull;
    int columns = 0;
    for (int i = 0; i < total_words; ++i) {
        x ^= x << 13; x ^= x >> 7; x ^= x << 17;
        // Zipf-???????? ?????????????: ???????? ??????? ??????????? ????.
        double u = (double)(x % 1000000) / 1000000.0;
        int index = (int)(3000.0 * u * u * u);
        fprintf(f, "word%d", index);
        columns += 1;
        if (columns >= 12) { fputc('\n', f); columns = 0; } else { fputc(' ', f); }
    }
    if (columns != 0) fputc('\n', f);
    fclose(f);
    return 0;
}

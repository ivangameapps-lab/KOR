#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <string>
#include <unordered_map>
#include <vector>

static bool space(char c) { return c == ' ' || c == '\n' || c == '\r' || c == '\t'; }

int main(int argc, char** argv) {
    auto t0 = std::chrono::high_resolution_clock::now();
    std::ifstream in(argv[1], std::ios::binary);
    std::string text((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    for (char& c : text) c = (char)tolower((unsigned char)c);

    std::unordered_map<std::string, uint64_t> counts;
    counts.reserve(8192);
    uint64_t total = 0;
    size_t i = 0, n = text.size();
    while (i < n) {
        while (i < n && space(text[i])) ++i;
        size_t start = i;
        while (i < n && !space(text[i])) ++i;
        if (i > start) {
            counts[text.substr(start, i - start)] += 1;
            total += 1;
        }
    }

    std::vector<std::pair<uint64_t, std::string>> top;
    top.reserve(counts.size());
    for (auto& kv : counts) top.emplace_back(kv.second, kv.first);
    int show = argc > 2 ? atoi(argv[2]) : 15;
    size_t limit = std::min<size_t>((size_t)show, top.size());
    std::partial_sort(top.begin(), top.begin() + limit, top.end(),
                      [](const auto& a, const auto& b) { return a.first > b.first; });

    auto t1 = std::chrono::high_resolution_clock::now();
    printf("words: %llu, unique: %zu, time: %lld us\n",
           (unsigned long long)total, counts.size(),
           (long long)std::chrono::duration_cast<std::chrono::microseconds>(t1 - t0).count());
    uint64_t maximum = top.empty() ? 0 : top[0].first;
    for (size_t k = 0; k < limit; ++k) {
        int width = (int)(top[k].first * 40 / maximum);
        if (width < 1) width = 1;
        printf("%llu\t", (unsigned long long)top[k].first);
        for (int b = 0; b < width; ++b) putchar('#');
        printf(" %s\n", top[k].second.c_str());
    }
    return 0;
}

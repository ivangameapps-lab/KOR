#include <algorithm>
#include <chrono>
#include <cstdio>
#include <fstream>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc < 3) {
        printf("usage: korsort <input> <output>\n");
        return 0;
    }
    auto t0 = std::chrono::high_resolution_clock::now();
    std::ifstream in(argv[1], std::ios::binary);
    if (!in) {
        printf("korsort: no such file: %s\n", argv[1]);
        return 0;
    }
    std::vector<std::string> lines;
    std::string line;
    while (std::getline(in, line)) lines.push_back(line);
    std::sort(lines.begin(), lines.end());
    std::ofstream out(argv[2], std::ios::binary);
    for (auto& item : lines) {
        out << item << '\n';
    }
    out.flush();
    auto t1 = std::chrono::high_resolution_clock::now();
    printf("lines %zu time %lld us\n", lines.size(),
           (long long)std::chrono::duration_cast<std::chrono::microseconds>(t1 - t0).count());
    return 0;
}

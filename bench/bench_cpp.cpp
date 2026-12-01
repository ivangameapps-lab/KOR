// 30 базовых задач на C++ — те же, что в bench2/bench3.
// Запуск: bench_cpp.exe <тест> <размер>

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <unordered_map>
#include <vector>

using namespace std;

struct Point {
    long long x;
    long long y;
};

static bool is_prime(long long value) {
    if (value < 2) return false;
    for (long long divisor = 2; divisor * divisor <= value; ++divisor) {
        if (value % divisor == 0) return false;
    }
    return true;
}

static long long fib_iter(long long n) {
    long long a = 0, b = 1;
    for (long long i = 0; i < n; ++i) { long long next = a + b; a = b; b = next; }
    return a;
}

static long long fib_rec(long long n) {
    if (n < 2) return n;
    return fib_rec(n - 1) + fib_rec(n - 2);
}

static long long gcd_rec(long long a, long long b) {
    while (b != 0) { long long t = b; b = a % b; a = t; }
    return a;
}

static long long rec_sum(const vector<long long> &values, long long index) {
    if (index == 0) return values[0];
    return values[index] + rec_sum(values, index - 1);
}

static string join(const vector<string> &parts, const string &sep) {
    size_t total = 0;
    for (size_t i = 0; i < parts.size(); ++i) { total += parts[i].size(); if (i) total += sep.size(); }
    string result;
    result.reserve(total);
    for (size_t i = 0; i < parts.size(); ++i) { if (i) result += sep; result += parts[i]; }
    return result;
}

static vector<string> split(const string &text, char sep) {
    vector<string> parts;
    size_t start = 0;
    for (size_t i = 0; i <= text.size(); ++i) {
        if (i == text.size() || text[i] == sep) { parts.push_back(text.substr(start, i - start)); start = i + 1; }
    }
    return parts;
}

static string json_build(const string &key, const string &value) {
    return "{\"" + key + "\":\"" + value + "\"}";
}

static string json_get(const string &json, const string &key) {
    string needle = "\"" + key + "\":\"";
    size_t pos = json.find(needle);
    if (pos == string::npos) return "";
    pos += needle.size();
    size_t end = json.find('"', pos);
    return json.substr(pos, end - pos);
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    string name = argv[1];
    long long limit = argc > 2 ? atoll(argv[2]) : 0;
    long long result = 0;

    auto started = chrono::steady_clock::now();

    if (name == "sum") {
        long long total = 0;
        for (long long i = 0; i < limit; ++i) total += i;
        result = total;
    } else if (name == "primes") {
        long long count = 0;
        for (long long v = 2; v <= limit; ++v) if (is_prime(v)) ++count;
        result = count;
    } else if (name == "fib_iter") {
        result = fib_iter(limit);
    } else if (name == "fib_rec") {
        result = fib_rec(limit);
    } else if (name == "sort_num") {
        vector<long long> values;
        values.reserve(limit);
        long long seed = 42;
        for (long long i = 0; i < limit; ++i) { seed = (seed * 1103515245 + 12345) % 2147483648LL; values.push_back(seed); }
        sort(values.begin(), values.end());
        result = values[limit / 2];
    } else if (name == "list_append") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.push_back(i);
        result = (long long)values.size();
    } else if (name == "list_pop") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.push_back(i);
        long long total = 0;
        while (!values.empty()) { total += values.back(); values.pop_back(); }
        result = total;
    } else if (name == "dict") {
        unordered_map<string, long long> data;
        for (long long i = 0; i < limit; ++i) data[to_string(i)] = i;
        long long total = 0;
        for (long long i = 0; i < limit; ++i) total += data[to_string(i)];
        result = total;
    } else if (name == "concat") {
        string text;
        for (long long i = 0; i < limit; ++i) text += "x";
        result = (long long)text.size();
    } else if (name == "join") {
        vector<string> parts;
        for (long long i = 0; i < limit; ++i) parts.push_back("item");
        started = chrono::steady_clock::now();
        result = (long long)join(parts, ",").size();
    } else if (name == "sort_str") {
        vector<string> parts;
        parts.reserve(limit);
        long long seed = 7;
        for (long long i = 0; i < limit; ++i) { seed = (seed * 1103515245 + 12345) % 2147483648LL; parts.push_back("k" + to_string(seed)); }
        sort(parts.begin(), parts.end());
        result = (long long)parts[limit / 2].size();
    } else if (name == "split") {
        vector<string> base(1000, "chunk");
        string big = join(base, ",");
        for (long long i = 0; i < limit; ++i) result += (long long)split(big, ',').size();
    } else if (name == "nested") {
        long long total = 0;
        for (long long r = 0; r < limit; ++r) for (long long c = 0; c < limit; ++c) total += (r * c) % 7;
        result = total;
    } else if (name == "gcd") {
        long long total = 0;
        for (long long i = 1; i <= limit; ++i) total += gcd_rec(i, 7919);
        result = total;
    } else if (name == "structs") {
        long long total = 0;
        for (long long i = 0; i < limit; ++i) { Point p{i, i * 2}; total += p.x + p.y; }
        result = total;
    } else if (name == "file") {
        string chunk;
        for (int i = 0; i < 10000; ++i) chunk += "0123456789";
        { ofstream out("bench_tmp.txt", ios::binary); out.write(chunk.data(), chunk.size()); }
        string text;
        { ifstream in("bench_tmp.txt", ios::binary); text.assign(istreambuf_iterator<char>(in), istreambuf_iterator<char>()); }
        for (long long i = 0; i < limit; ++i) result += (long long)text.size();
        remove("bench_tmp.txt");
    } else if (name == "recursion") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.push_back(i);
        result = rec_sum(values, limit - 1);
    } else if (name == "find") {
        string haystack;
        for (int i = 0; i < 100; ++i) haystack += "abcdefghij";
        for (long long i = 0; i < limit; ++i) result += (long long)haystack.find("jkl") + 1;
    } else if (name == "json") {
        for (long long i = 0; i < limit; ++i) {
            string encoded = json_build("k", to_string(i));
            result += (long long)json_get(encoded, "k").size();
        }
    } else if (name == "upper") {
        for (long long i = 0; i < limit; ++i) {
            string word = "ABCDEFGH";
            for (char &c : word) c = (char)tolower((unsigned char)c);
            result += (long long)word.size();
        }
    } else if (name == "slice") {
        string text;
        for (int i = 0; i < 100; ++i) text += "abcdefghij";
        for (long long i = 0; i < limit; ++i) result += (long long)text.substr(0, 5).size();
    } else if (name == "insert_front") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.insert(values.begin(), i);
        result = (long long)values.size();
    } else if (name == "remove_mid") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.push_back(i);
        for (long long i = 0; i < limit; ++i) values.erase(values.begin());
        result = (long long)values.size();
    } else if (name == "dict_remove") {
        unordered_map<string, long long> data;
        for (long long i = 0; i < limit; ++i) data[to_string(i)] = i;
        for (long long i = 0; i < limit; ++i) data.erase(to_string(i));
        result = (long long)data.size();
    } else if (name == "to_str") {
        for (long long i = 0; i < limit; ++i) result += (long long)to_string(i).size();
    } else if (name == "sort_sorted") {
        vector<long long> values;
        for (long long i = 0; i < limit; ++i) values.push_back(i);
        sort(values.begin(), values.end());
        result = values[limit / 2];
    } else if (name == "nested3") {
        long long total = 0;
        for (long long a = 0; a < limit; ++a)
            for (long long b = 0; b < limit; ++b)
                for (long long c = 0; c < limit; ++c) total += (a + b + c) % 7;
        result = total;
    } else if (name == "sum_squares") {
        long long total = 0;
        for (long long i = 0; i < limit; ++i) total += i * i;
        result = total;
    } else {
        fprintf(stderr, "unknown: %s\n", name.c_str());
        return 1;
    }

    long long elapsed = chrono::duration_cast<chrono::microseconds>(chrono::steady_clock::now() - started).count();
    printf("%s\t%lld\t%lld\n", name.c_str(), elapsed, result);
    return 0;
}

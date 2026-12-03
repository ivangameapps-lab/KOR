// 50 базовых задач на C++ — те же, что в bench4.kor.
// Сборка: clang++ -O3 -fwrapv -std=c++17 bench4.cpp -o bench4_cpp.exe

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <string>
#include <unordered_map>
#include <vector>

using namespace std;
using i64 = long long;
using u64 = unsigned long long;

static i64 t_sum(i64 n) { u64 t = (u64)(n % 7); for (u64 i = 0; i < (u64)n; ++i) t = (t + i) % 1000000007; return (i64)t; }

static i64 t_sum_sq(i64 n) { u64 t = (u64)(n % 7); for (u64 i = 0; i < (u64)n; ++i) t = (t + i * i) % 1000000007; return (i64)t; }

static i64 t_collatz(i64 n) {
    i64 total = 0;
    for (i64 i = 1; i <= n; ++i) {
        i64 x = i, steps = 0;
        while (x != 1) { x = (x % 2 == 0) ? x / 2 : 3 * x + 1; ++steps; }
        total += steps;
    }
    return total;
}

static i64 t_fact(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        i64 f = 1 + n % 7;
        for (i64 k = 1; k <= 10; ++k) f = (f * k) % 1000000007;
        total += f;
    }
    return total;
}

static i64 t_fib_iter(i64 n) {
    i64 a = 0, b = 1;
    for (i64 i = 0; i < n; ++i) { i64 next = a + b; a = b; b = next; }
    return a;
}

static bool t_prime_one(i64 value) {
    if (value < 2) return false;
    for (i64 d = 2; d * d <= value; ++d) if (value % d == 0) return false;
    return true;
}

static i64 t_primes(i64 n) {
    i64 count = 0;
    for (i64 i = 2; i <= n; ++i) if (t_prime_one(i)) ++count;
    return count;
}

static i64 t_gcd_one(i64 a, i64 b) { while (b != 0) { i64 t = b; b = a % b; a = t; } return a; }

static i64 t_gcd(i64 n) { i64 t = 0; for (i64 i = 1; i <= n; ++i) t += t_gcd_one(i, 7919); return t; }

static i64 t_nested(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) for (i64 j = 0; j < n; ++j) total += (i * j) % 7;
    return total;
}

static i64 t_nested3(i64 n) {
    i64 total = 0;
    for (i64 a = 0; a < n; ++a) for (i64 b = 0; b < n; ++b) for (i64 c = 0; c < n; ++c) total += (a + b + c) % 7;
    return total;
}

static i64 t_prng(i64 n) {
    i64 x = 12345, total = 0;
    for (i64 i = 0; i < n; ++i) { x = (x * 48271) % 2147483647; total += x % 1000; }
    return total;
}

static i64 t_popcount(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        u64 x = (u64)i, bits = 0;
        while (x != 0) { bits += x & 1; x >>= 1; }
        total += bits;
    }
    return total;
}

static i64 t_revbits(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        u64 x = (u64)i, r = 0;
        for (int k = 0; k < 32; ++k) { r = r * 2 + (x & 1); x >>= 1; }
        total += (i64)(r % 1000);
    }
    return total;
}

static i64 t_isqrt(i64 n) {
    u64 total = 0;
    for (u64 i = 1; i <= (u64)n; ++i) { u64 r = 0; while ((r + 1) * (r + 1) <= i) ++r; total += r; }
    return (i64)total;
}

static i64 t_digit_sum(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) { i64 x = i; while (x > 0) { total += x % 10; x /= 10; } }
    return total;
}

static i64 t_mod_chain(i64 n) {
    i64 x = 42, total = 0;
    for (i64 i = 0; i < n; ++i) { x = (x * 1103515245 + 12345) % 2147483648LL; total += x % 1000; }
    return total;
}

static i64 t_harmonic(i64 n) {
    double sum = 0.0;
    for (i64 i = 1; i <= n; ++i) sum += 1.0 / (double)i;
    return (i64)(sum * 1000000.0);
}

static i64 t_float_mul(i64 n) {
    double x = 1.0;
    for (i64 i = 0; i < n; ++i) x *= 1.000001;
    return (i64)x;
}

static i64 t_sqrt_sum(i64 n) {
    double sum = 0.0;
    for (i64 i = 1; i <= n; ++i) sum += (double)i / 2.0;
    return (i64)sum;
}

static i64 t_concat(i64 n) { string s; for (i64 i = 0; i < n; ++i) s += 'x'; return (i64)s.size(); }

static i64 t_join(i64 n) {
    vector<string> parts;
    parts.reserve(n);
    for (i64 i = 0; i < n; ++i) parts.push_back("item");
    string out;
    out.reserve(parts.size() * 5);
    for (size_t i = 0; i < parts.size(); ++i) { if (i) out += ','; out += parts[i]; }
    return (i64)out.size();
}

static i64 t_split(i64 n) {
    vector<string> base(1000, "chunk");
    string big;
    big.reserve(6000);
    for (size_t i = 0; i < base.size(); ++i) { if (i) big += ','; big += base[i]; }
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        i64 parts = 1;
        for (size_t k = 0; k < big.size(); ++k) if (big[k] == ',') ++parts;
        total += parts;
    }
    return total;
}

static i64 t_lower(i64 n) {
    string word;
    for (i64 k = 0; k < n % 3 + 1; ++k) word += "ABCDEFGH";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        string copy = word;
        for (char &c : copy) if (c >= 'A' && c <= 'Z') c = (char)(c + 32);
        total += (i64)copy.size();
    }
    return total;
}

static i64 t_slice(i64 n) {
    string text;
    for (int i = 0; i < 100; ++i) text += "abcdefghij";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) { i64 length = 3 + i % 7; total += (i64)text.substr(i % 5, (size_t)length).size(); }
    return total;
}

static i64 t_trim(i64 n) {
    const string text = "   padded text   ";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        size_t b = text.find_first_not_of(" \t\r\n");
        size_t e = text.find_last_not_of(" \t\r\n");
        total += (i64)(e - b + 1);
    }
    return total;
}

static i64 t_find(i64 n) {
    string haystack;
    for (int i = 0; i < 100; ++i) haystack += "abcdefghij";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) { string needle = to_string(i % 10) + "jkl"; total += (i64)haystack.find(needle) + 1; }
    return total;
}

static i64 t_replace(i64 n) {
    string text;
    for (int i = 0; i < 50; ++i) text += "a-b-c-d-e-";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        string out;
        out.reserve(text.size());
        for (char c : text) out += (c == '-') ? '_' : c;
        total += (i64)out.size();
    }
    return total;
}

static i64 t_to_str(i64 n) { i64 total = 0; for (i64 i = 0; i < n; ++i) total += (i64)to_string(i).size(); return total; }

static i64 t_parse(i64 n) { i64 total = 0; for (i64 i = 0; i < n; ++i) total += stoll(to_string(i)); return total; }

static i64 t_strcmp(i64 n) {
    const string a = to_string(n) + "tail";
    const string b = to_string(n) + "tail";
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) if (a == b) ++total;
    return total;
}

static i64 t_repeat(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        i64 times = i % 8 + 1;
        string s;
        s.reserve(2 * times);
        for (i64 k = 0; k < times; ++k) s += "ab";
        total += (i64)s.size();
    }
    return total;
}

static i64 t_list_append(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    return (i64)v.size();
}

static i64 t_list_pop(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    i64 total = 0;
    while (!v.empty()) { total += v.back(); v.pop_back(); }
    return total;
}

static i64 t_insert_front(i64 n) {
    vector<i64> v;
    for (i64 i = 0; i < n; ++i) v.insert(v.begin(), i);
    return v[0];
}

static i64 t_remove_front(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) { total += v[0]; v.erase(v.begin()); }
    return total;
}

static i64 t_index_sum(i64 n) {
    vector<i64> v;
    v.reserve((size_t)n);
    for (u64 i = 0; i < (u64)n; ++i) v.push_back((i64)(i % 1000));
    i64 total = 0;
    for (u64 i = 0; i < (u64)n; ++i) total += v[(size_t)i];
    return total;
}

static i64 t_sort_num(i64 n) {
    vector<i64> v;
    v.reserve(n);
    i64 seed = 42;
    for (i64 i = 0; i < n; ++i) { seed = (seed * 1103515245 + 12345) % 2147483648LL; v.push_back(seed); }
    sort(v.begin(), v.end());
    return v[n / 2];
}

static i64 t_sort_sorted(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    sort(v.begin(), v.end());
    return v[n / 2];
}

static i64 t_reverse(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    i64 left = 0, right = n - 1;
    while (left < right) { i64 t = v[left]; v[left] = v[right]; v[right] = t; ++left; --right; }
    return v[0] + v[n - 1];
}

static i64 t_dict(i64 n) {
    unordered_map<string, i64> d;
    for (i64 i = 0; i < n; ++i) d[to_string(i)] = i;
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) total += d[to_string(i)];
    return total;
}

static i64 t_dict_remove(i64 n) {
    unordered_map<string, i64> d;
    for (i64 i = 0; i < n; ++i) d[to_string(i)] = i;
    for (i64 i = 0; i < n; ++i) d.erase(to_string(i));
    return (i64)d.size();
}

static i64 t_dict_keys(i64 n) {
    unordered_map<string, i64> d;
    for (i64 i = 0; i < n; ++i) d["key" + to_string(i)] = i;
    i64 total = 0;
    for (auto &kv : d) total += (i64)kv.first.size();
    return total;
}

static i64 t_dict_str(i64 n) {
    unordered_map<string, string> d;
    for (i64 i = 0; i < n; ++i) d[to_string(i)] = string((size_t)(i % 5 + 1), 'v');
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) total += (i64)d[to_string(i)].size();
    return total;
}

static i64 t_json(i64 n) {
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) {
        string key = "k", value = to_string(i);
        string encoded = "{\"" + key + "\":\"" + value + "\"}";
        string needle = "\"" + key + "\":\"";
        size_t pos = encoded.find(needle) + needle.size();
        size_t end = encoded.find('"', pos);
        total += (i64)(end - pos);
    }
    return total;
}

static i64 t_rec_sum(const vector<i64> &values, i64 index) {
    if (index == 0) return values[0];
    return values[index] + t_rec_sum(values, index - 1);
}

static i64 t_recursion(i64 n) {
    vector<i64> v;
    v.reserve(n);
    for (i64 i = 0; i < n; ++i) v.push_back(i);
    return t_rec_sum(v, n - 1);
}

static i64 t_fib_rec(i64 n) { if (n < 2) return n; return t_fib_rec(n - 1) + t_fib_rec(n - 2); }

static i64 t_matmul(i64 n) {
    size_t total_cells = (size_t)(n * n);
    vector<i64> a(total_cells), b(total_cells), c(total_cells, 0);
    for (size_t i = 0; i < total_cells; ++i) { a[i] = (i64)i % 97; b[i] = (i64)(i * 3) % 89; }
    for (i64 row = 0; row < n; ++row)
        for (i64 col = 0; col < n; ++col) {
            i64 acc = 0;
            for (i64 k = 0; k < n; ++k) acc += a[row * n + k] * b[k * n + col];
            c[row * n + col] = acc % 1000003;
        }
    i64 total = 0;
    for (size_t i = 0; i < total_cells; ++i) total += c[i];
    return total;
}

static i64 t_file(i64 n) {
    string chunk;
    for (int i = 0; i < 10000; ++i) chunk += "0123456789";
    { ofstream out("bench4_tmp.txt", ios::binary); out.write(chunk.data(), chunk.size()); }
    string text;
    { ifstream in("bench4_tmp.txt", ios::binary); text.assign(istreambuf_iterator<char>(in), istreambuf_iterator<char>()); }
    i64 total = 0;
    for (i64 i = 0; i < n; ++i) total += (i64)text.size();
    remove("bench4_tmp.txt");
    return total;
}

static i64 t_sieve(i64 n) {
    vector<char> flags((size_t)n + 1, 1);
    flags[0] = flags[1] = 0;
    for (i64 p = 2; p * p <= n; ++p)
        if (flags[p])
            for (i64 m = p * p; m <= n; m += p) flags[m] = 0;
    i64 count = 0;
    for (i64 i = 0; i <= n; ++i) count += flags[i];
    return count;
}

static i64 t_bst(i64 n) {
    vector<i64> left(n, -1), right(n, -1), key(n, 0);
    i64 used = 0, found = 0;
    for (i64 i = 0; i < n; ++i) {
        i64 value = (i * 7919) % 100003;
        if (used == 0) { key[0] = value; used = 1; }
        else {
            i64 node = 0;
            while (true) {
                if (value < key[node]) {
                    if (left[node] < 0) { left[node] = used; key[used] = value; ++used; break; }
                    node = left[node];
                } else {
                    if (right[node] < 0) { right[node] = used; key[used] = value; ++used; break; }
                    node = right[node];
                }
            }
        }
    }
    for (i64 i = 0; i < n; ++i) {
        i64 value = (i * 7919) % 100003;
        i64 node = 0, hit = 0;
        while (node >= 0) {
            if (key[node] == value) { hit = 1; break; }
            node = (value < key[node]) ? left[node] : right[node];
        }
        found += hit;
    }
    return found;
}

static i64 t_builder(i64 n) {
    string text;
    for (i64 i = 0; i < n; ++i) { text += "item"; text += to_string(i); text += ';'; }
    return (i64)text.size();
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    string name = argv[1];
    i64 limit = argc > 2 ? atoll(argv[2]) : 0;
    i64 result = 0;
    auto started = chrono::steady_clock::now();

    if (name == "sum") result = t_sum(limit);
    else if (name == "sum_sq") result = t_sum_sq(limit);
    else if (name == "collatz") result = t_collatz(limit);
    else if (name == "fact") result = t_fact(limit);
    else if (name == "fib_iter") result = t_fib_iter(limit);
    else if (name == "primes") result = t_primes(limit);
    else if (name == "gcd") result = t_gcd(limit);
    else if (name == "nested") result = t_nested(limit);
    else if (name == "nested3") result = t_nested3(limit);
    else if (name == "prng") result = t_prng(limit);
    else if (name == "popcount") result = t_popcount(limit);
    else if (name == "revbits") result = t_revbits(limit);
    else if (name == "isqrt") result = t_isqrt(limit);
    else if (name == "digit_sum") result = t_digit_sum(limit);
    else if (name == "mod_chain") result = t_mod_chain(limit);
    else if (name == "harmonic") result = t_harmonic(limit);
    else if (name == "float_mul") result = t_float_mul(limit);
    else if (name == "sqrt_sum") result = t_sqrt_sum(limit);
    else if (name == "concat") result = t_concat(limit);
    else if (name == "join") result = t_join(limit);
    else if (name == "split") result = t_split(limit);
    else if (name == "lower") result = t_lower(limit);
    else if (name == "slice") result = t_slice(limit);
    else if (name == "trim") result = t_trim(limit);
    else if (name == "find") result = t_find(limit);
    else if (name == "replace") result = t_replace(limit);
    else if (name == "to_str") result = t_to_str(limit);
    else if (name == "parse") result = t_parse(limit);
    else if (name == "strcmp") result = t_strcmp(limit);
    else if (name == "repeat") result = t_repeat(limit);
    else if (name == "list_append") result = t_list_append(limit);
    else if (name == "list_pop") result = t_list_pop(limit);
    else if (name == "insert_front") result = t_insert_front(limit);
    else if (name == "remove_front") result = t_remove_front(limit);
    else if (name == "index_sum") result = t_index_sum(limit);
    else if (name == "sort_num") result = t_sort_num(limit);
    else if (name == "sort_sorted") result = t_sort_sorted(limit);
    else if (name == "reverse") result = t_reverse(limit);
    else if (name == "dict") result = t_dict(limit);
    else if (name == "dict_remove") result = t_dict_remove(limit);
    else if (name == "dict_keys") result = t_dict_keys(limit);
    else if (name == "dict_str") result = t_dict_str(limit);
    else if (name == "json") result = t_json(limit);
    else if (name == "recursion") result = t_recursion(limit);
    else if (name == "fib_rec") result = t_fib_rec(limit);
    else if (name == "matmul") result = t_matmul(limit);
    else if (name == "file") result = t_file(limit);
    else if (name == "sieve") result = t_sieve(limit);
    else if (name == "bst") result = t_bst(limit);
    else if (name == "builder") result = t_builder(limit);
    else { fprintf(stderr, "unknown: %s\n", name.c_str()); return 1; }

    i64 elapsed = chrono::duration_cast<chrono::microseconds>(chrono::steady_clock::now() - started).count();
    printf("%s\t%lld\t%llu\n", name.c_str(), (long long)elapsed, (unsigned long long)result);
    return 0;
}

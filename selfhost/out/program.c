// сгенерировано korc.kor — компилятором KOR на KOR
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#ifdef _WIN32
#include <io.h>
#include <fcntl.h>
#endif

static const char* kor_concat(const char* a, const char* b) {
    size_t la = strlen(a);
    size_t lb = strlen(b);
    char* r = (char*)malloc(la + lb + 1);
    memcpy(r, a, la);
    memcpy(r + la, b, lb + 1);
    return r;
}
static void kor_print_bool(long long v) { fputs(v ? "true" : "false", stdout); }

static long long kor_fib(long long a0) {
    long long v0 = a0;
    if ((v0 < 2)) {
    return v0;
    }
    return ((kor_fib((v0 - 1))) + (kor_fib((v0 - 2))));
}

static const char* kor_classify(long long a0) {
    long long v0 = a0;
    if ((v0 < 0)) {
    return "negative";
    } else {
    if ((v0 == 0)) {
    return "zero";
    }
    }
    return "positive";
}

static long long kor_gcd(long long a0, long long a1) {
    long long v0 = a0;
    long long v1 = a1;
    while ((v1 != 0)) {
    long long v2 = v1;
    v1 = (v0 % v1);
    v0 = v2;
    }
    return v0;
}

static void kor_count_down(long long a0) {
    long long v0 = a0;
    while ((v0 > 0)) {
    if (((v0 % 2) == 0)) {
    fputs("even", stdout);
    fputc(' ', stdout);
    printf("%lld", v0);
    fputc('\n', stdout);
    } else {
    fputs("odd", stdout);
    fputc(' ', stdout);
    printf("%lld", v0);
    fputc('\n', stdout);
    }
    v0 = (v0 - 1);
    }
}

int main(void) {
    #ifdef _WIN32
        _setmode(_fileno(stdout), _O_BINARY);
    #endif
    printf("%lld", (kor_fib(10)));
    fputc('\n', stdout);
    fputs((kor_classify((-3))), stdout);
    fputc('\n', stdout);
    fputs((kor_classify(0)), stdout);
    fputc('\n', stdout);
    fputs((kor_classify(7)), stdout);
    fputc('\n', stdout);
    printf("%lld", (kor_gcd(48, 18)));
    fputc('\n', stdout);
    (kor_count_down(4));
    fputs((kor_concat((kor_concat("a", "b")), "c")), stdout);
    fputc('\n', stdout);
    kor_print_bool((!0));
    fputc('\n', stdout);
    kor_print_bool(((1 < 2) && (3 >= 3)));
    fputc('\n', stdout);
    return 0;
}


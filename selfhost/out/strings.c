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

static long long kor_same(const char* a0, const char* a1) {
    const char* v0 = a0;
    const char* v1 = a1;
    return (strcmp(v0, v1) == 0);
}

int main(void) {
    #ifdef _WIN32
        _setmode(_fileno(stdout), _O_BINARY);
    #endif
    fputs("Привет, KOR!", stdout);
    fputc('\n', stdout);
    const char* v0 = "KOR";
    fputs((kor_concat("язык ", v0)), stdout);
    fputc('\n', stdout);
    kor_print_bool((kor_same("abc", "abc")));
    fputc('\n', stdout);
    kor_print_bool((kor_same("abc", "abd")));
    fputc('\n', stdout);
    kor_print_bool((strcmp("a", "b") < 0));
    fputc('\n', stdout);
    kor_print_bool((strcmp("abc", "abd") <= 0));
    fputc('\n', stdout);
    long long v1 = 0;
    while ((v1 < 6)) {
    v1 = (v1 + 1);
    if ((v1 == 2)) {
    continue;
    }
    if ((v1 == 4)) {
    break;
    }
    printf("%lld", v1);
    fputc('\n', stdout);
    }
    return 0;
}


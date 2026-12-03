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

int main(void) {
    #ifdef _WIN32
        _setmode(_fileno(stdout), _O_BINARY);
    #endif
    fputs("Привет, KOR!", stdout);
    fputc('\n', stdout);
    return 0;
}


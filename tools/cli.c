/* CLI-рантайм KOR: аргументы, окружение, время.
 *
 * Один исходник на обе платформы: под Windows тянем windows.h ради
 * GetTickCount64, под Linux — extern-объявления вручную.
 *
 * Генерируется в src/cli.windows.ll и src/cli.linux.ll
 * (tools/gen-cli.ps1).
 */

typedef unsigned long long kor_size;

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_str_new(void *data, long long len);
extern void *kor_list_new(long long kind, long long capacity);
extern void kor_list_append(void *list, long long value, void *file, int line);
extern void kor_str_release(void *text);

extern int kor_argc;
extern char **kor_argv;

extern kor_size strlen(const char *text);
extern void *malloc(kor_size size);
extern void free(void *block);
extern char *getenv(const char *name);
extern long long time(long long *timer);

#ifdef _WIN32
#include <windows.h>
#endif

/* Windows отдаёт argv в системной кодировке — переводим в UTF-8. */
static void *kor_text_from_native(const char *text) {
#ifdef _WIN32
    int wide_length = MultiByteToWideChar(CP_ACP, 0, text, -1, 0, 0);
    if (wide_length <= 1) {
        return kor_str_new("", 0);
    }
    wchar_t *wide = (wchar_t *)malloc((kor_size)wide_length * 2);
    if (wide == 0) {
        return kor_str_new("", 0);
    }
    MultiByteToWideChar(CP_ACP, 0, text, -1, wide, wide_length);

    int utf8_length = WideCharToMultiByte(CP_UTF8, 0, wide, -1, 0, 0, 0, 0);
    if (utf8_length <= 1) {
        free(wide);
        return kor_str_new("", 0);
    }
    char *utf8 = (char *)malloc((kor_size)utf8_length);
    if (utf8 == 0) {
        free(wide);
        return kor_str_new("", 0);
    }
    WideCharToMultiByte(CP_UTF8, 0, wide, -1, utf8, utf8_length, 0, 0);
    void *result = kor_str_new(utf8, (long long)utf8_length - 1);
    free(utf8);
    free(wide);
    return result;
#else
    return kor_str_new((void *)text, (long long)strlen(text));
#endif
}

/* Аргументы командной строки без имени программы: список строк. */
void *kor_args(void) {
    void *list = kor_list_new(2, 0);
    int index = 1;
    while (index < kor_argc) {
        void *item = kor_text_from_native(kor_argv[index]);
        kor_list_append(list, (long long)(kor_size)item, 0, 0);
        kor_str_release(item);
        index += 1;
    }
    return list;
}

/* Значение переменной окружения или пустая строка. */
void *kor_env(void *name_handle) {
    KorStr *name = (KorStr *)name_handle;
    char *value = getenv(name->data);
    if (value == 0) {
        return kor_str_new("", 0);
    }
    return kor_text_from_native(value);
}

/* Монотонные миллисекунды (для замеров). */
long long kor_clock_ms(void) {
#ifdef _WIN32
    return (long long)GetTickCount64();
#else
    struct kor_timespec {
        long long seconds;
        long long nanoseconds;
    };
    struct kor_timespec now;
    extern int clock_gettime(int clock, void *time);
    if (clock_gettime(1, &now) != 0) {
        return 0;
    }
    return now.seconds * 1000 + now.nanoseconds / 1000000;
#endif
}

/* Микросекунды с высоким разрешением — для честных замеров. */
long long kor_clock_us(void) {
    static volatile long long kor_clock_calls = 0;
    kor_clock_calls = kor_clock_calls + 1;
#ifdef _WIN32
    LARGE_INTEGER frequency;
    LARGE_INTEGER counter;
    if (QueryPerformanceFrequency(&frequency) == 0) {
        return 0;
    }
    QueryPerformanceCounter(&counter);
    return (long long)((counter.QuadPart * 1000000) / frequency.QuadPart);
#else
    struct kor_timespec_us {
        long long seconds;
        long long nanoseconds;
    };
    struct kor_timespec_us now;
    extern int clock_gettime(int clock, void *time);
    if (clock_gettime(1, &now) != 0) {
        return 0;
    }
    return now.seconds * 1000000 + now.nanoseconds / 1000;
#endif
}

/* Текущее время UTC строкой: YYYY-MM-DD HH:MM:SS. */
void *kor_now(void) {
    long long seconds = time(0);
    long long days = seconds / 86400;
    long long rest = seconds % 86400;

    /* Гражданская дата из числа дней (алгоритм Говарда Хиннанта). */
    long long z = days + 719468;
    long long era = (z >= 0 ? z : z - 146096) / 146097;
    long long doe = z - era * 146097;
    long long yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    long long year = yoe + era * 400;
    long long doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    long long mp = (5 * doy + 2) / 153;
    long long day = doy - (153 * mp + 2) / 5 + 1;
    long long month = mp + (mp < 10 ? 3 : -9);
    year += (month <= 2);

    long long hour = rest / 3600;
    long long minute = (rest - hour * 3600) / 60;
    long long second = rest % 60;

    char text[20];
    text[0] = (char)('0' + (year / 1000) % 10);
    text[1] = (char)('0' + (year / 100) % 10);
    text[2] = (char)('0' + (year / 10) % 10);
    text[3] = (char)('0' + year % 10);
    text[4] = '-';
    text[5] = (char)('0' + (month / 10) % 10);
    text[6] = (char)('0' + month % 10);
    text[7] = '-';
    text[8] = (char)('0' + (day / 10) % 10);
    text[9] = (char)('0' + day % 10);
    text[10] = ' ';
    text[11] = (char)('0' + (hour / 10) % 10);
    text[12] = (char)('0' + hour % 10);
    text[13] = ':';
    text[14] = (char)('0' + (minute / 10) % 10);
    text[15] = (char)('0' + minute % 10);
    text[16] = ':';
    text[17] = (char)('0' + (second / 10) % 10);
    text[18] = (char)('0' + second % 10);

    return kor_str_new(text, 19);
}

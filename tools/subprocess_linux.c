/* Subprocess KOR для Linux: popen/pclose + system.
 *
 * Без заголовков, чтобы IR собирался на Windows.
 * Генерируется в src/subprocess.linux.ll.
 */

typedef unsigned long long kor_size;

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_str_new(void *data, long long len);
extern void *malloc(kor_size size);
extern void free(void *block);
extern void *memcpy(void *destination, const void *source, kor_size length);

extern void *popen(const char *command, const char *mode);
extern int pclose(void *stream);
extern int system(const char *command);
extern kor_size fread(void *buffer, kor_size size, kor_size count, void *stream);

void *kor_run_capture(void *command_handle) {
    KorStr *command = (KorStr *)command_handle;
    void *pipe = popen(command->data, "r");
    if (pipe == 0) {
        return kor_str_new("", 0);
    }

    long long capacity = 4096;
    long long length = 0;
    char *buffer = (char *)malloc((kor_size)capacity + 1);
    if (buffer == 0) {
        pclose(pipe);
        return kor_str_new("", 0);
    }

    while (1) {
        if (length == capacity) {
            long long bigger = capacity * 2;
            char *next = (char *)malloc((kor_size)bigger + 1);
            if (next == 0) {
                break;
            }
            memcpy(next, buffer, (kor_size)length);
            free(buffer);
            buffer = next;
            capacity = bigger;
        }
        kor_size got = fread(buffer + length, 1, (kor_size)(capacity - length), pipe);
        if (got == 0) {
            break;
        }
        length += (long long)got;
    }

    pclose(pipe);
    buffer[length] = 0;
    void *text = kor_str_new(buffer, length);
    free(buffer);
    return text;
}

long long kor_run_status(void *command_handle) {
    KorStr *command = (KorStr *)command_handle;
    int status = system(command->data);
    if (status < 0) {
        return -1;
    }
    return (long long)((status >> 8) & 0xFF);
}

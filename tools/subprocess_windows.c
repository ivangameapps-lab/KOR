/* Subprocess KOR для Windows: запуск внешней программы и захват вывода.
 *
 * Из этого файла генерируется src/subprocess.windows.ll
 * (tools/gen-subprocess.ps1).
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_str_new(void *data, long long len);
extern void *malloc(unsigned long long size);
extern void free(void *block);

/* Запускает команду и возвращает весь stdout строкой. */
void *kor_run_capture(void *command_handle) {
    KorStr *command = (KorStr *)command_handle;
    FILE *pipe = _popen(command->data, "rb");
    if (pipe == 0) {
        return kor_str_new("", 0);
    }

    long long capacity = 4096;
    long long length = 0;
    char *buffer = (char *)malloc((unsigned long long)capacity + 1);
    if (buffer == 0) {
        _pclose(pipe);
        return kor_str_new("", 0);
    }

    while (1) {
        if (length == capacity) {
            long long bigger = capacity * 2;
            char *next = (char *)malloc((unsigned long long)bigger + 1);
            if (next == 0) {
                break;
            }
            memcpy(next, buffer, (unsigned long long)length);
            free(buffer);
            buffer = next;
            capacity = bigger;
        }
        size_t got = fread(buffer + length, 1, (size_t)(capacity - length), pipe);
        if (got == 0) {
            break;
        }
        length += (long long)got;
    }

    _pclose(pipe);
    buffer[length] = 0;
    void *text = kor_str_new(buffer, length);
    free(buffer);
    return text;
}

/* Запускает команду и возвращает код возврата. */
long long kor_run_status(void *command_handle) {
    KorStr *command = (KorStr *)command_handle;
    int status = system(command->data);
    return (long long)status;
}

/* Потоки KOR для Windows (Win32 threads).
 *
 * Из этого файла генерируется src/threads.windows.ll (tools/gen-threads.ps1).
 *
 * Модель простая: KOR-функция вида `fc worker(ptr<num>:data) -> void`
 * запускается в отдельном потоке, получая один указатель. Это позволяет
 * делить память между потоками без глобальных переменных: указатель один,
 * данные в нём общие.
 */

#include <windows.h>
#include <stdlib.h>

typedef struct KorThreadStart {
    void (*entry)(void *);
    void *data;
} KorThreadStart;

static DWORD WINAPI kor_thread_proc(LPVOID parameter) {
    KorThreadStart *start = (KorThreadStart *)parameter;
    start->entry(start->data);
    free(start);
    return 0;
}

/* Запускает worker(data) в новом потоке. Возвращает handle или 0. */
long long kor_thread_start(void *entry, void *data) {
    KorThreadStart *start = (KorThreadStart *)malloc(sizeof(KorThreadStart));
    if (start == 0) {
        return 0;
    }
    start->entry = (void (*)(void *))entry;
    start->data = data;

    HANDLE handle = CreateThread(0, 0, kor_thread_proc, start, 0, 0);
    if (handle == 0) {
        free(start);
        return 0;
    }
    return (long long)handle;
}

/* Ждёт завершения потока и освобождает handle. */
void kor_thread_join(long long handle) {
    if (handle == 0) {
        return;
    }
    WaitForSingleObject((HANDLE)handle, INFINITE);
    CloseHandle((HANDLE)handle);
}

/* Спит заданное число миллисекунд. */
void kor_thread_sleep(long long millis) {
    if (millis < 0) {
        millis = 0;
    }
    Sleep((DWORD)millis);
}

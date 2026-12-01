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

/* --- Пул задач ---------------------------------------------------------
 *
 * Отличие от kor_thread_start: поток не создаётся на каждый вызов, задачи
 * кладутся в очередь и выполняются четырьмя рабочими потоками.
 */

typedef struct KorTask {
    void (*entry)(void *);
    void *data;
    struct KorTask *next;
    int done;
} KorTask;

static CRITICAL_SECTION kor_task_lock;
static CONDITION_VARIABLE kor_task_work;
static CONDITION_VARIABLE kor_task_done;
static KorTask *kor_task_head = 0;
static KorTask *kor_task_tail = 0;
static int kor_task_started = 0;

static DWORD WINAPI kor_task_worker(LPVOID parameter) {
    (void)parameter;
    while (1) {
        EnterCriticalSection(&kor_task_lock);
        while (kor_task_head == 0) {
            SleepConditionVariableCS(&kor_task_work, &kor_task_lock, INFINITE);
        }
        KorTask *task = kor_task_head;
        kor_task_head = task->next;
        if (kor_task_head == 0) {
            kor_task_tail = 0;
        }
        LeaveCriticalSection(&kor_task_lock);

        task->entry(task->data);

        EnterCriticalSection(&kor_task_lock);
        task->done = 1;
        WakeAllConditionVariable(&kor_task_done);
        LeaveCriticalSection(&kor_task_lock);
    }
    return 0;
}

static void kor_task_pool_start(void) {
    if (kor_task_started) {
        return;
    }
    InitializeCriticalSection(&kor_task_lock);
    InitializeConditionVariable(&kor_task_work);
    InitializeConditionVariable(&kor_task_done);
    for (int index = 0; index < 4; index += 1) {
        CreateThread(0, 0, kor_task_worker, 0, 0, 0);
    }
    kor_task_started = 1;
}

long long kor_task_start(void *entry, void *data) {
    kor_task_pool_start();
    KorTask *task = (KorTask *)malloc(sizeof(KorTask));
    if (task == 0) {
        return 0;
    }
    task->entry = (void (*)(void *))entry;
    task->data = data;
    task->next = 0;
    task->done = 0;

    EnterCriticalSection(&kor_task_lock);
    if (kor_task_tail != 0) {
        kor_task_tail->next = task;
    } else {
        kor_task_head = task;
    }
    kor_task_tail = task;
    WakeConditionVariable(&kor_task_work);
    LeaveCriticalSection(&kor_task_lock);
    return (long long)task;
}

void kor_task_await(long long handle) {
    KorTask *task = (KorTask *)handle;
    if (task == 0) {
        return;
    }
    EnterCriticalSection(&kor_task_lock);
    while (!task->done) {
        SleepConditionVariableCS(&kor_task_done, &kor_task_lock, INFINITE);
    }
    LeaveCriticalSection(&kor_task_lock);
    free(task);
}
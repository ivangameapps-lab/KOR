/* Потоки KOR для Linux (pthreads).
 *
 * Без заголовков: extern-объявления вручную, чтобы IR собирался на Windows.
 * Генерируется в src/threads.linux.ll (tools/gen-linux.ps1).
 */

extern void *malloc(unsigned long long size);
extern void free(void *block);

extern int pthread_create(
    unsigned long long *thread,
    const void *attributes,
    void *(*start)(void *),
    void *argument);
extern int pthread_join(unsigned long long thread, void **result);
extern int usleep(unsigned int microseconds);

typedef struct KorThreadStart {
    void (*entry)(void *);
    void *data;
} KorThreadStart;

static void *kor_thread_proc(void *parameter) {
    KorThreadStart *start = (KorThreadStart *)parameter;
    start->entry(start->data);
    free(start);
    return 0;
}

long long kor_thread_start(void *entry, void *data) {
    KorThreadStart *start = (KorThreadStart *)malloc(sizeof(KorThreadStart));
    if (start == 0) {
        return 0;
    }
    start->entry = (void (*)(void *))entry;
    start->data = data;

    unsigned long long thread = 0;
    if (pthread_create(&thread, 0, kor_thread_proc, start) != 0) {
        free(start);
        return 0;
    }
    return (long long)thread;
}

void kor_thread_join(long long thread) {
    if (thread == 0) {
        return;
    }
    pthread_join((unsigned long long)thread, 0);
}

void kor_thread_sleep(long long millis) {
    if (millis < 0) {
        millis = 0;
    }
    usleep((unsigned int)(millis * 1000));
}

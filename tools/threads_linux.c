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
extern int pthread_mutex_init(void *mutex, const void *attributes);
extern int pthread_mutex_lock(void *mutex);
extern int pthread_mutex_unlock(void *mutex);
extern int pthread_cond_init(void *condition, const void *attributes);
extern int pthread_cond_wait(void *condition, void *mutex);
extern int pthread_cond_broadcast(void *condition);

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

/* --- Пул задач (pthreads) ---------------------------------------------- */

typedef struct KorTask {
    void (*entry)(void *);
    void *data;
    struct KorTask *next;
    int done;
} KorTask;

static void *kor_task_lock = 0;
static void *kor_task_work = 0;
static void *kor_task_done = 0;
static KorTask *kor_task_head = 0;
static KorTask *kor_task_tail = 0;
static int kor_task_started = 0;

static void *kor_task_worker(void *argument) {
    (void)argument;
    while (1) {
        pthread_mutex_lock(kor_task_lock);
        while (kor_task_head == 0) {
            pthread_cond_wait(kor_task_work, kor_task_lock);
        }
        KorTask *task = kor_task_head;
        kor_task_head = task->next;
        if (kor_task_head == 0) {
            kor_task_tail = 0;
        }
        pthread_mutex_unlock(kor_task_lock);

        task->entry(task->data);

        pthread_mutex_lock(kor_task_lock);
        task->done = 1;
        pthread_cond_broadcast(kor_task_done);
        pthread_mutex_unlock(kor_task_lock);
    }
    return 0;
}

static void kor_task_pool_start(void) {
    if (kor_task_started) {
        return;
    }
    kor_task_lock = malloc(64);
    kor_task_work = malloc(64);
    kor_task_done = malloc(64);
    pthread_mutex_init(kor_task_lock, 0);
    pthread_cond_init(kor_task_work, 0);
    pthread_cond_init(kor_task_done, 0);
    for (int index = 0; index < 4; index += 1) {
        unsigned long long thread = 0;
        pthread_create(&thread, 0, kor_task_worker, 0);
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

    pthread_mutex_lock(kor_task_lock);
    if (kor_task_tail != 0) {
        kor_task_tail->next = task;
    } else {
        kor_task_head = task;
    }
    kor_task_tail = task;
    pthread_cond_broadcast(kor_task_work);
    pthread_mutex_unlock(kor_task_lock);
    return (long long)task;
}

void kor_task_await(long long handle) {
    KorTask *task = (KorTask *)handle;
    if (task == 0) {
        return;
    }
    pthread_mutex_lock(kor_task_lock);
    while (!task->done) {
        pthread_cond_wait(kor_task_done, kor_task_lock);
    }
    pthread_mutex_unlock(kor_task_lock);
    free(task);
}
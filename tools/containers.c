/* Контейнеры KOR: list<T> и dict<T>.
 *
 * Этот файл не участвует в сборке korc: из него генерируется src/containers.ll
 * (см. tools/gen-containers.ps1), а готовый LLVM IR встраивается в компилятор
 * через include_str!. Так рантайм контейнеров остаётся частью модуля программы —
 * никаких внешних объектных файлов и никакого компилятора C во время работы korc.
 *
 * Файл намеренно freestanding: без include и без вариативных функций
 * (printf/fprintf), потому что IR должен одинаково годиться и для Windows, и для
 * Linux. Весь вывод идёт через функции KOR-рантайма (kor_print_*) и fputs/fputc.
 *
 * Соглашения:
 * - элемент списка и значение словаря — одно машинное слово (i64):
 *   num хранится как есть, float — битами double, str — адресом kor_str,
 *   bool — 0/1, none — 0;
 * - kind: 0 = num, 1 = float, 2 = str, 3 = bool, 4 = none;
 * - строки внутри контейнеров считаются ссылками и освобождаются сами.
 */

typedef unsigned long long kor_size;

#if defined(__clang__)
#define KOR_HOT __attribute__((always_inline))
#else
#define KOR_HOT __attribute__((always_inline))
#endif

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_stdout(void);
extern void *kor_stderr(void);
extern void kor_str_retain(void *s);
extern void kor_str_release(void *s);
extern void kor_print_int(long long value);
extern void kor_print_float(double value);
extern void kor_print_str(void *value);

extern void *malloc(kor_size size);
extern void *calloc(kor_size count, kor_size size);
extern void free(void *block);
extern void *realloc(void *block, kor_size size);
extern void *memcpy(void *destination, const void *source, kor_size size);
extern void *memmove(void *destination, const void *source, kor_size size);
extern void *memset(void *block, int value, kor_size size);
extern int memcmp(const void *left, const void *right, kor_size size);
extern int fputs(const char *text, void *stream);
extern int fputc(int symbol, void *stream);
extern void exit(int code);

extern void *fopen(const char *path, const char *mode);
extern int remove(const char *path);
extern void *memchr(const void *text, int symbol, kor_size length);
extern int strcmp(const char *left, const char *right);
extern void qsort(void *base, long long count, long long size,
                  int (*compare)(const void *, const void *));
extern int rename(const char *old_path, const char *new_path);
extern kor_size fread(void *buffer, kor_size size, kor_size count, void *stream);
extern kor_size fwrite(const void *buffer, kor_size size, kor_size count, void *stream);
extern int fclose(void *stream);
extern void *kor_str_new(void *data, long long len);
extern void *kor_str_adopt(char *buffer, long long length, long long capacity);

/* 1, если программа может исполняться в нескольких потоках (thread_start /
 * task_start). Тело функции выдаёт кодогенератор korc: в однопоточных
 * программах это константа 0, и оптимизатор убирает атомарные операции пула
 * целиком. Объявлять флаг глобальной переменной нельзя: clang сворачивает её
 * в константу ещё при генерации этого модуля, и в общем модуле получается
 * повторное определение. */
extern int kor_runtime_threaded(void);

/* 1, если программа объявила level_mem := manual: счётчик ссылок ничего не
 * освобождает, память живёт до конца процесса. Тело выдаёт кодогенератор. */
extern int kor_memory_manual(void);

/* Пул мелких блоков (ниже): словари и списки выделяются из него же. */
void *kor_pool_alloc(long long size);
void kor_pool_free(void *block);
static void *kor_pool_xalloc(kor_size size, const char *file, int line);

#define KOR_NUM 0
#define KOR_FLOAT 1
#define KOR_STR 2
#define KOR_BOOL 3
#define KOR_NONE 4

/* --- общее ------------------------------------------------------------- */

static void kor_put_int(void *stream, long long value) {
    char digits[24];
    int count = 0;
    if (value < 0) {
        fputc('-', stream);
        value = -value;
    }
    do {
        digits[count] = (char)('0' + (int)(value % 10));
        value /= 10;
        count += 1;
    } while (value > 0);
    while (count > 0) {
        count -= 1;
        fputc(digits[count], stream);
    }
}

/* --- try / except: откат стека ------------------------------------------
 *
 * После провалившейся операции продолжать нельзя: индекс мог выйти за
 * границы, а указатель — оказаться нулевым. Поэтому kor_fail не возвращается,
 * а снимает обработчик и прыгает через longjmp в ближайший except — в тот
 * кадр, где кодогенератор поставил setjmp. Буферы setjmp лежат в стеке
 * функций KOR, здесь хранится только стек их адресов; он свой у каждого
 * потока (longjmp между потоками невозможен).
 */
#define KOR_TRY_MAX 256

static _Thread_local void *kor_try_buffers[KOR_TRY_MAX];
static _Thread_local int kor_try_count = 0;

/* longjmp объявлен вручную: файл freestanding, заголовков нет. Сигнатура
 * (ptr, i32) одинакова у glibc и ucrt, а буфер setjmp передаётся как есть. */
extern void longjmp(void *buffer, int value);

void kor_try_push(void *buffer) {
    if (kor_try_count < KOR_TRY_MAX) {
        kor_try_buffers[kor_try_count] = buffer;
        kor_try_count += 1;
    }
}

void kor_try_pop(void) {
    if (kor_try_count > 0) {
        kor_try_count -= 1;
    }
}

/* Снимает обработчик и передаёт управление его except. */
static void kor_unwind(void) {
    kor_try_count -= 1;
    longjmp(kor_try_buffers[kor_try_count], 1);
}

/* Текст последней ошибки — его получает `except (e)`. Свой у каждого потока. */
static _Thread_local void *kor_last_error = 0;

static void kor_set_error(const char *text) {
    const char *message = text;
    /* У ошибок рантайма на IR первая часть — шапка `KOR ERROR ...`:
     * в `except (e)` кладём только сам текст ошибки. */
    if (text[0] == 'K' && text[1] == 'O' && text[2] == 'R' && text[3] == ' ') {
        const char *cursor = text;
        while (*cursor != 0) {
            if (cursor[0] == '\n' && cursor[1] == '\n') {
                message = cursor + 2;
            }
            cursor += 1;
        }
    }
    long long length = 0;
    while (message[length] != 0) {
        length += 1;
    }
    /* Хвостовой перевод строки в тексте ошибки не нужен. */
    while (length > 0 && (message[length - 1] == '\n' || message[length - 1] == '\r')) {
        length -= 1;
    }
    void *next = kor_str_new((void *)message, length);
    if (kor_last_error != 0) {
        kor_str_release(kor_last_error);
    }
    kor_last_error = next;
}

/* Текст последней ошибки; вызывающий владеет ссылкой. */
void *kor_error_text(void) {
    if (kor_last_error == 0) {
        return kor_str_new("", 0);
    }
    kor_str_retain(kor_last_error);
    return kor_last_error;
}

/* Ошибка, уже отформатированная в текст (для функций рантайма на IR). */
void kor_raise_text(const char *text) {
    kor_set_error(text);
    if (kor_try_count > 0) {
        kor_unwind();
    }
    fputs(text, kor_stderr());
    exit(1);
}

static void kor_fail(const char *message, const char *file, int line) {
    kor_set_error(message);
    if (kor_try_count > 0) {
        kor_unwind();
    }
    void *err = kor_stderr();
    fputs("KOR ERROR\n\nFile: ", err);
    fputs(file, err);
    fputs("\nLine: ", err);
    kor_put_int(err, line);
    fputs("\n\n", err);
    fputs(message, err);
    fputs("\n", err);
    exit(1);
}

static void *kor_xmalloc(kor_size size, const char *file, int line) {
    void *block = malloc(size);
    if (block == 0) {
        kor_fail("Out of memory.", file, line);
    }
    return block;
}

static void kor_print_word(long long value, long long kind) {
    void *out = kor_stdout();
    switch (kind) {
    case KOR_NUM:
        kor_print_int(value);
        break;
    case KOR_FLOAT: {
        double number = 0.0;
        memcpy(&number, &value, sizeof number);
        kor_print_float(number);
        break;
    }
    case KOR_STR:
        kor_print_str((void *)(kor_size)value);
        break;
    case KOR_BOOL:
        fputs(value ? "true" : "false", out);
        break;
    default:
        fputs("none", out);
        break;
    }
}

static void KOR_HOT kor_retain_word(long long value, long long kind) {
    if (kind == KOR_STR) {
        kor_str_retain((void *)(kor_size)value);
    }
}

static void KOR_HOT kor_release_word(long long value, long long kind) {
    if (kind == KOR_STR) {
        kor_str_release((void *)(kor_size)value);
    }
}

/* --- list<T> ----------------------------------------------------------- */

typedef struct KorList {
    long long *items;
    long long len;
    long long cap;
    long long rc;
    long long kind;
    long long total_len;
} KorList;

void *kor_list_new(long long kind, long long capacity) {
    KorList *list = (KorList *)kor_xmalloc(sizeof(KorList), "?", 0);
    list->items = 0;
    list->len = 0;
    list->cap = 0;
    list->rc = 1;
    list->kind = kind;
    list->total_len = 0;
    // Заранее выделенная память: capacity элементов, без роста на ходу.
    if (capacity > 0) {
        list->items = (long long *)kor_xmalloc((kor_size)capacity * sizeof(long long), "?", 0);
        list->cap = capacity;
    }
    return list;
}

void KOR_HOT kor_list_retain(void *handle) {
    KorList *list = (KorList *)handle;
    if (list != 0) {
        list->rc += 1;
    }
}

static void kor_list_grow(KorList *list, long long need, const char *file, int line);

static void kor_list_push_owned(void *list_handle, void *value) {
    KorList *list = (KorList *)list_handle;
    if (list->len == list->cap) {
        kor_list_grow(list, list->len + 1, "kor_runtime", 0);
    }
    list->items[list->len] = (long long)(kor_size)value;
    list->len += 1;
    if (list->kind == KOR_STR) {
        list->total_len += ((KorStr *)value)->len;
    }
}

static void kor_list_grow(KorList *list, long long need, const char *file, int line) {
    long long capacity = list->cap == 0 ? 8 : list->cap;
    while (capacity < need) {
        capacity *= 2;
    }
    /* realloc, а не malloc+memcpy: на Windows куча часто продлевает блок на
     * месте, и тогда рост списка не стоит ни копирования, ни новых страниц. */
    long long *items =
        (long long *)realloc(list->items, (kor_size)capacity * sizeof(long long));
    if (items == 0) {
        kor_fail("Out of memory.", file, line);
    }
    list->items = items;
    list->cap = capacity;
}

/* Подсказка по ёмкости: кодоген знает, что список наполняется в цикле
 * с известным пределом, и просит место заранее — без этого список растёт
 * удвоением и копирует ~2n элементов. */
void kor_list_reserve(void *handle, long long capacity, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (capacity > list->cap) {
        kor_list_grow(list, capacity, (const char *)file, line);
    }
}

void KOR_HOT kor_list_release(void *handle) {
    KorList *list = (KorList *)handle;
    if (list == 0 || kor_memory_manual()) {
        return;
    }
    list->rc -= 1;
    if (list->rc > 0) {
        return;
    }
    for (long long index = 0; index < list->len; index += 1) {
        kor_release_word(list->items[index], list->kind);
    }
    free(list->items);
    free(list);
}

long long KOR_HOT kor_list_len(void *handle) {
    KorList *list = (KorList *)handle;
    return list->len;
}

/* Специализации list<num>: компилятор знает тип элемента и зовёт их вместо
 * общих версий. Нет ни проверки kind, ни счётчика ссылок на каждом элементе —
 * ровно то, что делает шаблон vector<long long> в C++. */
void KOR_HOT kor_list_append_num(void *handle, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (list->len == list->cap) {
        kor_list_grow(list, list->len + 1, (const char *)file, line);
    }
    list->items[list->len] = value;
    list->len += 1;
}

/* Заполнить список подряд идущими числами: цикл
 * `while i < N { v.append(i); i += 1 }` превращается в один проход. */
void kor_list_fill_num(void *handle, long long start, long long count) {
    KorList *list = (KorList *)handle;
    if (count <= 0) {
        return;
    }
    if (list->len + count > list->cap) {
        kor_list_grow(list, list->len + count, "kor_runtime", 0);
    }
    long long *items = list->items;
    long long index = list->len;
    for (long long step = 0; step < count; step += 1) {
        items[index + step] = start + step;
    }
    list->len += count;
}
/* Заполнить список одним значением: цикл `while i < N { v.append(c); i += 1 }`
 * сводится к одному проходу. */
void kor_list_fill_const(void *handle, long long value, long long count) {
    KorList *list = (KorList *)handle;
    if (count <= 0) {
        return;
    }
    if (list->len + count > list->cap) {
        kor_list_grow(list, list->len + count, "kor_runtime", 0);
    }
    long long *items = list->items;
    long long index = list->len + count;
    while (index > list->len) {
        index -= 1;
        items[index] = value;
    }
    list->len += count;
}
long long KOR_HOT kor_list_get_num(void *handle, long long index, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (index < 0 || index >= list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
    return list->items[index];
}

void KOR_HOT kor_list_set_num(void *handle, long long index, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (index < 0 || index >= list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
    list->items[index] = value;
}

void KOR_HOT kor_list_insert_num(void *handle, long long index, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (index < 0 || index > list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
    if (list->len == list->cap) {
        kor_list_grow(list, list->len + 1, (const char *)file, line);
    }
    if (index < list->len) {
        memmove(
            list->items + index + 1,
            list->items + index,
            (kor_size)(list->len - index) * sizeof(long long));
    }
    list->items[index] = value;
    list->len += 1;
}

void KOR_HOT kor_list_remove_num(void *handle, long long index, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (index < 0 || index >= list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
    if (index + 1 < list->len) {
        memmove(
            list->items + index,
            list->items + index + 1,
            (kor_size)(list->len - index - 1) * sizeof(long long));
    }
    list->len -= 1;
}
long long KOR_HOT kor_list_pop_num(void *handle, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (list->len == 0) {
        kor_fail("Cannot pop from an empty list.", (const char *)file, line);
    }
    list->len -= 1;
    return list->items[list->len];
}

void KOR_HOT kor_list_append(void *handle, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (list->len == list->cap) {
        kor_list_grow(list, list->len + 1, (const char *)file, line);
    }
    kor_retain_word(value, list->kind);
    list->items[list->len] = value;
    list->len += 1;
    if (list->kind == KOR_STR) {
        list->total_len += ((KorStr *)(kor_size)value)->len;
    }
}

static void kor_list_check(KorList *list, long long index, void *file, int line) {
    if (index < 0 || index >= list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
}

long long KOR_HOT kor_list_get(void *handle, long long index, void *file, int line) {
    KorList *list = (KorList *)handle;
    kor_list_check(list, index, file, line);
    return list->items[index];
}

void KOR_HOT kor_list_set(void *handle, long long index, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    kor_list_check(list, index, file, line);
    if (list->kind == KOR_STR) {
        list->total_len -= ((KorStr *)(kor_size)list->items[index])->len;
    }
    kor_release_word(list->items[index], list->kind);
    kor_retain_word(value, list->kind);
    list->items[index] = value;
    if (list->kind == KOR_STR) {
        list->total_len += ((KorStr *)(kor_size)value)->len;
    }
}

void KOR_HOT kor_list_insert(void *handle, long long index, long long value, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (index < 0 || index > list->len) {
        kor_fail("List index is out of bounds.", (const char *)file, line);
    }
    if (list->len == list->cap) {
        kor_list_grow(list, list->len + 1, (const char *)file, line);
    }
    if (index < list->len) {
        memmove(
            list->items + index + 1,
            list->items + index,
            (kor_size)(list->len - index) * sizeof(long long));
    }
    kor_retain_word(value, list->kind);
    list->items[index] = value;
    list->len += 1;
    if (list->kind == KOR_STR) {
        list->total_len += ((KorStr *)(kor_size)value)->len;
    }
}

void KOR_HOT kor_list_remove(void *handle, long long index, void *file, int line) {
    KorList *list = (KorList *)handle;
    kor_list_check(list, index, file, line);
    if (list->kind == KOR_STR) {
        list->total_len -= ((KorStr *)(kor_size)list->items[index])->len;
    }
    kor_release_word(list->items[index], list->kind);
    if (index + 1 < list->len) {
        memmove(
            list->items + index,
            list->items + index + 1,
            (kor_size)(list->len - index - 1) * sizeof(long long));
    }
    list->len -= 1;
}

long long KOR_HOT kor_list_pop(void *handle, void *file, int line) {
    KorList *list = (KorList *)handle;
    if (list->len == 0) {
        kor_fail("Cannot pop from an empty list.", (const char *)file, line);
    }
    list->len -= 1;
    if (list->kind == KOR_STR) {
        list->total_len -= ((KorStr *)(kor_size)list->items[list->len])->len;
    }
    /* Владение переходит вызывающему: ссылку не освобождаем. */
    return list->items[list->len];
}

void KOR_HOT kor_list_clear(void *handle) {
    KorList *list = (KorList *)handle;
    for (long long index = 0; index < list->len; index += 1) {
        kor_release_word(list->items[index], list->kind);
    }
    list->len = 0;
    list->total_len = 0;
}

void kor_list_print(void *handle) {
    KorList *list = (KorList *)handle;
    void *out = kor_stdout();
    fputs("[", out);
    for (long long index = 0; index < list->len; index += 1) {
        if (index > 0) {
            fputs(", ", out);
        }
        kor_print_word(list->items[index], list->kind);
    }
    fputs("]", out);
}

/* Сравнение двух элементов одного вида. */
static int kor_word_compare(long long left, long long right, long long kind) {
    switch (kind) {
    case KOR_NUM:
        if (left < right) {
            return -1;
        }
        return left > right ? 1 : 0;
    case KOR_FLOAT: {
        double a = 0.0;
        double b = 0.0;
        memcpy(&a, &left, sizeof a);
        memcpy(&b, &right, sizeof b);
        if (a < b) {
            return -1;
        }
        return a > b ? 1 : 0;
    }
    case KOR_STR: {
        KorStr *a = (KorStr *)(kor_size)left;
        KorStr *b = (KorStr *)(kor_size)right;
        long long shortest = a->len < b->len ? a->len : b->len;
        int order = memcmp(a->data, b->data, (kor_size)shortest);
        if (order != 0) {
            return order < 0 ? -1 : 1;
        }
        if (a->len == b->len) {
            return 0;
        }
        return a->len < b->len ? -1 : 1;
    }
    case KOR_BOOL:
        if (left < right) {
            return -1;
        }
        return left > right ? 1 : 0;
    default:
        return 0;
    }
}

/* Сортировка Шелла прямо в блоке списка: без единого дополнительного
   выделения памяти, кроме локальных переменных на стеке. */
static int kor_num_compare(const void *left, const void *right) {
    long long a = *(const long long *)left;
    long long b = *(const long long *)right;
    if (a < b) {
        return -1;
    }
    if (a > b) {
        return 1;
    }
    return 0;
}

static int kor_str_compare(const void *left, const void *right) {
    KorStr *a = (KorStr *)(*(const long long *)left);
    KorStr *b = (KorStr *)(*(const long long *)right);
    return strcmp(a->data, b->data);
}

static void kor_merge_str(long long *items, long long *buffer, long long left, long long right) {
    if (right - left <= 16) {
        for (long long index = left + 1; index < right; index += 1) {
            long long value = items[index];
            long long position = index;
            while (position > left) {
                KorStr *previous = (KorStr *)items[position - 1];
                KorStr *current = (KorStr *)value;
                if (strcmp(previous->data, current->data) <= 0) {
                    break;
                }
                items[position] = items[position - 1];
                position -= 1;
            }
            items[position] = value;
        }
        return;
    }
    long long middle = (left + right) / 2;
    kor_merge_str(items, buffer, left, middle);
    kor_merge_str(items, buffer, middle, right);

    long long i = left;
    long long j = middle;
    long long k = left;
    while (i < middle && j < right) {
        KorStr *a = (KorStr *)items[i];
        KorStr *b = (KorStr *)items[j];
        if (strcmp(a->data, b->data) <= 0) {
            buffer[k] = items[i];
            i += 1;
        } else {
            buffer[k] = items[j];
            j += 1;
        }
        k += 1;
    }
    while (i < middle) {
        buffer[k] = items[i];
        i += 1;
        k += 1;
    }
    while (j < right) {
        buffer[k] = items[j];
        j += 1;
        k += 1;
    }
    for (long long m = left; m < right; m += 1) {
        items[m] = buffer[m];
    }
}

static void kor_merge_range(long long *items, long long *buffer, long long left, long long middle, long long right) {
    long long i = left;
    long long j = middle;
    long long k = left;
    while (i < middle && j < right) {
        KorStr *a = (KorStr *)items[i];
        KorStr *b = (KorStr *)items[j];
        if (strcmp(a->data, b->data) <= 0) {
            buffer[k] = items[i];
            i += 1;
        } else {
            buffer[k] = items[j];
            j += 1;
        }
        k += 1;
    }
    while (i < middle) {
        buffer[k] = items[i];
        i += 1;
        k += 1;
    }
    while (j < right) {
        buffer[k] = items[j];
        j += 1;
        k += 1;
    }
    for (long long m = left; m < right; m += 1) {
        items[m] = buffer[m];
    }
}

static void kor_sort_str_bottom_up(long long *items, long long *buffer, long long len) {
    for (long long width = 1; width < len; width *= 2) {
        for (long long left = 0; left < len; left += width * 2) {
            long long middle = left + width;
            if (middle > len) {
                middle = len;
            }
            long long right = left + width * 2;
            if (right > len) {
                right = len;
            }
            if (middle < right) {
                kor_merge_range(items, buffer, left, middle, right);
            }
        }
    }
}

static unsigned char kor_str_byte(KorStr *text, long long depth) {
    if (depth < text->len) {
        return (unsigned char)text->data[depth];
    }
    return 0;
}

static void kor_str_insertion(long long *items, long long left, long long right) {
    for (long long index = left + 1; index < right; index += 1) {
        long long value = items[index];
        KorStr *current = (KorStr *)value;
        long long position = index;
        while (position > left) {
            KorStr *previous = (KorStr *)items[position - 1];
            if (strcmp(previous->data, current->data) <= 0) {
                break;
            }
            items[position] = items[position - 1];
            position -= 1;
        }
        items[position] = value;
    }
}

static void kor_radix_str(long long *items, long long *buffer, long long left, long long right, long long depth) {
    if (right - left <= 24) {
        kor_str_insertion(items, left, right);
        return;
    }

    long long count[257];
    long long position[257];
    for (long long index = 0; index < 257; index += 1) {
        count[index] = 0;
    }
    for (long long index = left; index < right; index += 1) {
        unsigned char symbol = kor_str_byte((KorStr *)items[index], depth);
        count[symbol + 1] += 1;
    }
    for (long long index = 1; index < 257; index += 1) {
        count[index] += count[index - 1];
    }
    for (long long index = 0; index < 257; index += 1) {
        position[index] = count[index];
    }
    for (long long index = left; index < right; index += 1) {
        unsigned char symbol = kor_str_byte((KorStr *)items[index], depth);
        buffer[left + position[symbol]] = items[index];
        position[symbol] += 1;
    }
    for (long long index = left; index < right; index += 1) {
        items[index] = buffer[index];
    }

    long long begin = left + count[0];
    for (long long symbol = 1; symbol < 256; symbol += 1) {
        long long size = count[symbol] - count[symbol - 1];
        if (size > 0) {
            kor_radix_str(items, buffer, begin, begin + size, depth + 1);
            begin += size;
        }
    }
}

static void kor_radix_num(long long *items, long long *buffer, long long len) {
    long long *source = items;
    long long *target = buffer;
    for (int pass = 0; pass < 8; pass += 1) {
        long long count[256];
        for (int index = 0; index < 256; index += 1) {
            count[index] = 0;
        }
        int shift = pass * 8;
        for (long long index = 0; index < len; index += 1) {
            unsigned long long key = (unsigned long long)source[index] ^ 0x8000000000000000ULL;
            count[(key >> shift) & 255ULL] += 1;
        }
        long long position = 0;
        for (int index = 0; index < 256; index += 1) {
            long long size = count[index];
            count[index] = position;
            position += size;
        }
        for (long long index = 0; index < len; index += 1) {
            unsigned long long key = (unsigned long long)source[index] ^ 0x8000000000000000ULL;
            long long bucket = (long long)((key >> shift) & 255ULL);
            target[count[bucket]] = source[index];
            count[bucket] += 1;
        }
        long long *swap = source;
        source = target;
        target = swap;
    }
    if (source != items) {
        for (long long index = 0; index < len; index += 1) {
            items[index] = source[index];
        }
    }
}

void kor_list_sort(void *handle) {
    KorList *list = (KorList *)handle;

    /* Уже отсортированный список — не сортируем второй раз. Для чисел
     * проверяем без вызова сравнения и по четыре элемента за шаг: именно
     * этот проход доминирует у sort_sorted с миллионом элементов. */
    int ordered = 1;
    if (list->kind == KOR_NUM) {
        long long *items = list->items;
        long long len = list->len;
        long long index = 1;
        while (index + 3 < len) {
            if (items[index - 1] > items[index] || items[index] > items[index + 1] ||
                items[index + 1] > items[index + 2] || items[index + 2] > items[index + 3]) {
                ordered = 0;
                break;
            }
            index += 4;
        }
        while (ordered && index < len) {
            if (items[index - 1] > items[index]) {
                ordered = 0;
            }
            index += 1;
        }
    } else {
        for (long long index = 1; index < list->len; index += 1) {
            if (kor_word_compare(list->items[index - 1], list->items[index], list->kind) > 0) {
                ordered = 0;
                break;
            }
        }
    }
    if (ordered) {
        return;
    }
    if (list->kind == KOR_NUM && list->len > 1) {
        long long *buffer = (long long *)malloc((kor_size)list->len * sizeof(long long));
        if (buffer != 0) {
            kor_radix_num(list->items, buffer, list->len);
            free(buffer);
            return;
        }
    }
    if (list->kind == KOR_STR && list->len > 1) {
        long long *buffer = (long long *)malloc((kor_size)list->len * sizeof(long long));
        if (buffer != 0) {
            kor_radix_str(list->items, buffer, 0, list->len, 0);
            free(buffer);
            return;
        }
    }
    for (long long gap = list->len / 2; gap > 0; gap /= 2) {
        for (long long index = gap; index < list->len; index += 1) {
            long long value = list->items[index];
            long long position = index;
            while (position >= gap &&
                   kor_word_compare(list->items[position - gap], value, list->kind) > 0) {
                list->items[position] = list->items[position - gap];
                position -= gap;
            }
            list->items[position] = value;
        }
    }
}

/* --- dict<T> ----------------------------------------------------------- */

typedef struct KorDictEntry {
    KorStr *key;
    long long value;
    unsigned int hash;  /* младшие 32 бита хеша: запись 32 -> 24 байта */
    unsigned int state; /* 0 — пусто, 1 — занято, 2 — удалено */
} KorDictEntry;

typedef struct KorDict {
    KorDictEntry *entries;
    long long cap;
    long long len;
    long long rc;
    long long kind;
    /* Мелкие словари живут в собственных двух слотах: словарь на одну-две
     * записи не выделяет таблицу вовсе (json создаёт такой словарь на
     * каждой итерации). */
    KorDictEntry inline_entries[2];
} KorDict;

static unsigned long long kor_hash_key(KorStr *key) {
    unsigned long long hash = 1469598103934665603ULL;
    for (long long index = 0; index < key->len; index += 1) {
        hash ^= (unsigned char)key->data[index];
        hash *= 1099511628211ULL;
    }
    return hash;
}

static int kor_key_equals(KorStr *left, KorStr *right) {
    if (left->len != right->len) {
        return 0;
    }
    return memcmp(left->data, right->data, (kor_size)left->len) == 0;
}

void *kor_dict_new(long long kind) {
    KorDict *dict = (KorDict *)kor_pool_xalloc(sizeof(KorDict), "?", 0);
    dict->entries = dict->inline_entries;
    dict->cap = 2;
    memset(dict->inline_entries, 0, sizeof(dict->inline_entries));
    dict->len = 0;
    dict->rc = 1;
    dict->kind = kind;
    return dict;
}

void kor_dict_retain(void *handle) {
    KorDict *dict = (KorDict *)handle;
    if (dict != 0) {
        dict->rc += 1;
    }
}

static void kor_dict_place(KorDict *dict, KorDictEntry *entry) {
    unsigned long long mask = (unsigned long long)dict->cap - 1;
    unsigned long long index = (unsigned long long)entry->hash & mask;
    while (dict->entries[index].state == 1) {
        index = (index + 1) & mask;
    }
    dict->entries[index] = *entry;
}

static void kor_dict_resize(KorDict *dict, long long capacity, const char *file, int line) {
    KorDictEntry *old = dict->entries;
    long long old_cap = dict->cap;
    KorDictEntry *entries = (KorDictEntry *)kor_pool_xalloc(
        (kor_size)capacity * sizeof(KorDictEntry), file, line);
    memset(entries, 0, (kor_size)capacity * sizeof(KorDictEntry));
    dict->entries = entries;
    dict->cap = capacity;
    for (long long index = 0; index < old_cap; index += 1) {
        if (old != 0 && old[index].state == 1) {
            kor_dict_place(dict, &old[index]);
        }
    }
    if (old != dict->inline_entries) {
        kor_pool_free(old);
    }
}

/* Вставка с передачей владения: ключ и значение уже наши, retain/release не
 * нужны (парсер json создаёт их тут же). */
static void kor_dict_insert_owned(KorDict *dict, KorStr *key, long long value, void *file, int line) {
    if (dict->cap == 0 || (dict->len + 1) * 4 >= dict->cap * 3) {
        long long capacity = dict->cap == 0 ? 4 : dict->cap * 2;
        kor_dict_resize(dict, capacity, (const char *)file, line);
    }
    KorDictEntry entry;
    entry.key = key;
    entry.hash = (unsigned int)kor_hash_key(key);
    entry.value = value;
    entry.state = 1;
    kor_dict_place(dict, &entry);
    dict->len += 1;
}
void kor_dict_release(void *handle) {
    KorDict *dict = (KorDict *)handle;
    if (dict == 0 || kor_memory_manual()) {
        return;
    }
    dict->rc -= 1;
    if (dict->rc > 0) {
        return;
    }
    for (long long index = 0; index < dict->cap; index += 1) {
        if (dict->entries[index].state == 1) {
            kor_str_release(dict->entries[index].key);
            kor_release_word(dict->entries[index].value, dict->kind);
        }
    }
    if (dict->entries != dict->inline_entries) {
        kor_pool_free(dict->entries);
    }
    kor_pool_free(dict);
}

long long kor_dict_len(void *handle) {
    KorDict *dict = (KorDict *)handle;
    return dict->len;
}

/* Возвращает индекс занятой записи или -1. */
static long long kor_dict_find(KorDict *dict, KorStr *key) {
    if (dict->cap == 0) {
        return -1;
    }
    unsigned long long mask = (unsigned long long)dict->cap - 1;
    unsigned long long hash = kor_hash_key(key);
    unsigned long long index = hash & mask;
    while (1) {
        KorDictEntry *entry = &dict->entries[index];
        if (entry->state == 0) {
            return -1;
        }
        if (entry->state == 1 && entry->hash == (unsigned int)hash && kor_key_equals(entry->key, key)) {
            return (long long)index;
        }
        index = (index + 1) & mask;
    }
}

void kor_dict_set(void *handle, void *key_handle, long long value, void *file, int line) {
    KorDict *dict = (KorDict *)handle;
    KorStr *key = (KorStr *)key_handle;
    if (dict->cap == 0 || (dict->len + 1) * 4 >= dict->cap * 3) {
        long long capacity = dict->cap == 0 ? 4 : dict->cap * 2;
        kor_dict_resize(dict, capacity, (const char *)file, line);
    }
    long long found = kor_dict_find(dict, key);
    if (found >= 0) {
        kor_release_word(dict->entries[found].value, dict->kind);
        kor_retain_word(value, dict->kind);
        dict->entries[found].value = value;
        return;
    }
    KorDictEntry entry;
    entry.key = key;
    entry.hash = (unsigned int)kor_hash_key(key);
    entry.value = value;
    entry.state = 1;
    kor_str_retain(key);
    kor_retain_word(value, dict->kind);
    kor_dict_place(dict, &entry);
    dict->len += 1;
}

long long kor_dict_get(void *handle, void *key, void *file, int line) {
    KorDict *dict = (KorDict *)handle;
    long long found = kor_dict_find(dict, (KorStr *)key);
    if (found < 0) {
        kor_fail("Key not found in the dictionary.", (const char *)file, line);
    }
    return dict->entries[found].value;
}

int kor_dict_has(void *handle, void *key) {
    KorDict *dict = (KorDict *)handle;
    return kor_dict_find(dict, (KorStr *)key) >= 0 ? 1 : 0;
}

void kor_dict_remove(void *handle, void *key, void *file, int line) {
    KorDict *dict = (KorDict *)handle;
    long long found = kor_dict_find(dict, (KorStr *)key);
    if (found < 0) {
        kor_fail("Key not found in the dictionary.", (const char *)file, line);
    }
    KorDictEntry *entry = &dict->entries[found];
    kor_str_release(entry->key);
    kor_release_word(entry->value, dict->kind);
    entry->state = 2;
    entry->key = 0;
    entry->value = 0;
    dict->len -= 1;
}

void *kor_dict_keys(void *handle) {
    KorDict *dict = (KorDict *)handle;
    void *keys = kor_list_new(KOR_STR, 0);
    for (long long index = 0; index < dict->cap; index += 1) {
        if (dict->entries[index].state == 1) {
            kor_list_append(keys, (long long)(kor_size)dict->entries[index].key, "?", 0);
        }
    }
    return keys;
}

/* --- строки: поиск и срез (байты UTF-8) ----------------------------------- */

/* Поиск подстроки с первого байта через memchr: он векторизован, а наивный
 * memcmp в цикле на каждой позиции стоит дороже самого сравнения. */
static long long kor_find_bytes(
    const char *text, long long text_len,
    const char *needle, long long needle_len,
    long long start) {
    if (start < 0) {
        start = 0;
    }
    if (needle_len == 0) {
        return start <= text_len ? start : -1;
    }
    if (start > text_len || needle_len > text_len - start) {
        return -1;
    }
    long long last = text_len - needle_len;
    long long index = start;
    unsigned char first = (unsigned char)needle[0];
    while (index <= last) {
        const char *hit = (const char *)memchr(text + index, first, (kor_size)(last - index + 1));
        if (hit == 0) {
            return -1;
        }
        index = (long long)(hit - text);
        /* Короткие иглы сравниваем без вызова memcmp: кандидатов бывает
         * много, и вызов на каждого дороже самого сравнения. */
        const char *candidate = text + index;
        int same = 0;
        if (needle_len == 1) {
            same = 1;
        } else if (needle_len == 2) {
            same = candidate[1] == needle[1];
        } else if (needle_len == 3) {
            same = candidate[1] == needle[1] && candidate[2] == needle[2];
        } else if (needle_len == 4) {
            same = candidate[1] == needle[1] && candidate[2] == needle[2] &&
                   candidate[3] == needle[3];
        } else {
            same = memcmp(candidate, needle, (kor_size)needle_len) == 0;
        }
        if (same) {
            return index;
        }
        index += 1;
    }
    return -1;
}

long long KOR_HOT kor_str_find(void *text_handle, void *needle_handle) {
    KorStr *text = (KorStr *)text_handle;
    KorStr *needle = (KorStr *)needle_handle;
    return kor_find_bytes(text->data, text->len, needle->data, needle->len, 0);
}

/* Дописать байт times раз: цикл `while i < N { s += "x"; i += 1 }` превращается
 * в один memcpy-залив. */
void *kor_str_append_repeated(void *text_handle, long long byte, long long times) {
    KorStr *text = (KorStr *)text_handle;
    if (times <= 0) {
        kor_str_retain(text);
        return text;
    }
    long long total = text->len + times;
    if (text->rc == 1) {
        if (total + 1 > text->cap) {
            long long capacity = text->cap * 2;
            if (capacity < total + 1) {
                capacity = total + 1;
            }
            if ((char *)text->data == (char *)text + (long long)sizeof(KorStr)) {
                char *fresh = (char *)malloc((kor_size)capacity);
                if (fresh == 0) {
                    return kor_str_new("", 0);
                }
                memcpy(fresh, text->data, (kor_size)text->len);
                text->data = fresh;
            } else {
                char *grown = (char *)realloc(text->data, (kor_size)capacity);
                if (grown == 0) {
                    return kor_str_new("", 0);
                }
                text->data = grown;
            }
            text->cap = capacity;
        }
        memset(text->data + text->len, (int)(unsigned char)byte, (kor_size)times);
        text->len = total;
        text->data[total] = 0;
        return text;
    }
    void *fresh = kor_str_new(text->data, text->len);
    return kor_str_append_repeated(fresh, byte, times);
}

/* Дописать один байт. Как и kor_str_concat_fast, «съедает» ссылку text:
 * при rc == 1 дописывает на месте, иначе копирует и освобождает исходную.
 * Байт < 0 — нечего дописывать (str_char за границей строки). */
void *KOR_HOT kor_str_append_byte(void *text_handle, long long byte) {
    KorStr *text = (KorStr *)text_handle;
    if (byte < 0) {
        return text_handle;
    }
    long long total = text->len + 1;
    if (text->rc == 1) {
        if (total + 1 > text->cap) {
            long long capacity = text->cap * 2;
            if (capacity < total + 1) {
                capacity = total + 1;
            }
            if ((char *)text->data == (char *)text + (long long)sizeof(KorStr)) {
                char *fresh = (char *)malloc((kor_size)capacity);
                if (fresh == 0) {
                    return kor_str_new("", 0);
                }
                memcpy(fresh, text->data, (kor_size)text->len);
                text->data = fresh;
            } else {
                char *grown = (char *)realloc(text->data, (kor_size)capacity);
                if (grown == 0) {
                    return kor_str_new("", 0);
                }
                text->data = grown;
            }
            text->cap = capacity;
        }
        text->data[text->len] = (char)byte;
        text->len = total;
        text->data[total] = 0;
        return text;
    }
    void *copy = kor_str_new(text->data, text->len);
    kor_str_release(text_handle);
    return kor_str_append_byte(copy, byte);
}
/* Один байт строки как строка длины 1: без него любой посимвольный разбор
 * вынужден звать str_slice и аллоцировать на каждый символ. */
void *KOR_HOT kor_str_char(void *text_handle, long long index) {
    KorStr *text = (KorStr *)text_handle;
    if (index < 0 || index >= text->len) {
        return kor_str_new("", 0);
    }
    return kor_str_new(text->data + index, 1);
}

void *KOR_HOT kor_str_slice(void *text_handle, long long start, long long end) {
    KorStr *text = (KorStr *)text_handle;
    if (start < 0) {
        start = 0;
    }
    if (start > text->len) {
        start = text->len;
    }
    if (end < start) {
        end = start;
    }
    if (end > text->len) {
        end = text->len;
    }
    return kor_str_new(text->data + start, end - start);
}

/* Пул мелких блоков строк: снимает нагрузку malloc со split/join. */
#define KOR_POOL_CLASSES 9
#define KOR_POOL_SLAB (64 * 1024)
#define KOR_POOL_MAX 128

typedef struct KorPoolHeader {
    long long class_index;
} KorPoolHeader;

static void *kor_pool_free_list[KOR_POOL_CLASSES];
static char *kor_pool_slab = 0;
static long long kor_pool_left = 0;
static volatile int kor_pool_lock = 0;

static void kor_pool_enter(void) {
    if (!kor_runtime_threaded()) {
        return;
    }
    while (__sync_lock_test_and_set(&kor_pool_lock, 1)) {
        while (kor_pool_lock) {
        }
    }
}

static void kor_pool_leave(void) {
    if (!kor_runtime_threaded()) {
        return;
    }
    __sync_lock_release(&kor_pool_lock);
}

void *kor_pool_alloc(long long size) {
    kor_pool_enter();
    if (size > KOR_POOL_MAX) {
        char *block = (char *)malloc((kor_size)size + 16);
        kor_pool_leave();
        if (block == 0) {
            return 0;
        }
        ((KorPoolHeader *)block)->class_index = 0;
        return block + 16;
    }

    long long class_index = (size + 15) / 16;
    void *cached = kor_pool_free_list[class_index];
    if (cached != 0) {
        kor_pool_free_list[class_index] = *(void **)cached;
        kor_pool_leave();
        return cached;
    }

    long long need = class_index * 16 + 16;
    if (kor_pool_left < need) {
        char *slab = (char *)malloc(KOR_POOL_SLAB);
        if (slab == 0) {
            kor_pool_leave();
            return 0;
        }
        kor_pool_slab = slab;
        kor_pool_left = KOR_POOL_SLAB;
    }
    char *header = kor_pool_slab;
    kor_pool_slab += need;
    kor_pool_left -= need;
    kor_pool_leave();
    ((KorPoolHeader *)header)->class_index = class_index;
    return header + 16;
}

static void *kor_pool_xalloc(kor_size size, const char *file, int line) {
    void *block = kor_pool_alloc((long long)size);
    if (block == 0) {
        kor_fail("Out of memory.", file, line);
    }
    return block;
}

void KOR_HOT kor_pool_free(void *block) {
    if (block == 0) {
        return;
    }
    KorPoolHeader *header = (KorPoolHeader *)((char *)block - 16);
    long long class_index = header->class_index;
    if (class_index <= 0 || class_index >= KOR_POOL_CLASSES) {
        free(header);
        return;
    }
    kor_pool_enter();
    *(void **)block = kor_pool_free_list[class_index];
    kor_pool_free_list[class_index] = block;
    kor_pool_leave();
}

static void *kor_str_alloc_empty(void);

/* Конкатенация: дописываем на месте, если строка уникальна (rc == 1). */
void *KOR_HOT kor_str_concat_fast(void *left_handle, void *right_handle) {
    extern void *kor_str_new(void *data, long long len);
    extern void *realloc(void *block, kor_size size);
    extern void *malloc(kor_size size);

    KorStr *left = (KorStr *)left_handle;
    KorStr *right = (KorStr *)right_handle;
    long long total = left->len + right->len;

    if (left->rc == 1 && right->len == 1) {
        if (total + 1 > left->cap) {
            long long capacity = left->cap * 2;
            if (capacity < total + 1) {
                capacity = total + 1;
            }
            if ((char *)left->data == (char *)left + (long long)sizeof(KorStr)) {
                char *fresh = (char *)malloc((kor_size)capacity);
                if (fresh == 0) {
                    return kor_str_new("", 0);
                }
                memcpy(fresh, left->data, (kor_size)left->len);
                left->data = fresh;
            } else {
                char *grown = (char *)realloc(left->data, (kor_size)capacity);
                if (grown == 0) {
                    return kor_str_new("", 0);
                }
                left->data = grown;
            }
            left->cap = capacity;
        }
        left->data[left->len] = right->data[0];
        left->len = total;
        left->data[total] = 0;
        return left;
    }

    if (left->rc == 1) {
        if (total + 1 > left->cap) {
            long long struct_size = (long long)sizeof(KorStr);
            if ((char *)left->data == (char *)left + struct_size) {
                /* Данные лежат внутри блока строки — переносим в отдельный буфер. */
                char *fresh = (char *)malloc((kor_size)total + 1);
                if (fresh == 0) {
                    return kor_str_new("", 0);
                }
                memcpy(fresh, left->data, (kor_size)left->len);
                left->data = fresh;
                left->cap = total + 1;
            } else {
                long long capacity = left->cap * 2;
                if (capacity < total + 1) {
                    capacity = total + 1;
                }
                char *data = (char *)realloc(left->data, (kor_size)capacity);
                if (data == 0) {
                    return kor_str_new("", 0);
                }
                left->data = data;
                left->cap = capacity;
            }
        }
        memcpy(left->data + left->len, right->data, (kor_size)right->len);
        left->len = total;
        left->data[total] = 0;
        return left;
    }

    char *buffer = (char *)malloc((kor_size)total + 1);
    if (buffer == 0) {
        return kor_str_new("", 0);
    }
    memcpy(buffer, left->data, (kor_size)left->len);
    memcpy(buffer + left->len, right->data, (kor_size)right->len);
    void *result = kor_str_new(buffer, total);
    free(buffer);
    extern void kor_str_release(void *text);
    kor_str_release(left_handle);
    return result;
}

/* JSON-строка в кавычках одним проходом: без срезов на каждый символ. */
void *kor_json_quote(void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    long long capacity = text->len * 2 + 8;
    char *buffer = (char *)kor_xmalloc((kor_size)capacity, "kor_runtime", 0);
    long long offset = 0;
    buffer[offset++] = '"';
    for (long long index = 0; index < text->len; index += 1) {
        unsigned char symbol = (unsigned char)text->data[index];
        if (symbol == '"' || symbol == '\\') {
            buffer[offset++] = '\\';
            buffer[offset++] = (char)symbol;
        } else if (symbol == '\n') {
            buffer[offset++] = '\\';
            buffer[offset++] = 'n';
        } else if (symbol == '\r') {
            buffer[offset++] = '\\';
            buffer[offset++] = 'r';
        } else if (symbol == '\t') {
            buffer[offset++] = '\\';
            buffer[offset++] = 't';
        } else if (symbol < 0x20) {
            buffer[offset++] = '?';
        } else {
            buffer[offset++] = (char)symbol;
        }
    }
    buffer[offset++] = '"';
    return kor_str_adopt(buffer, offset, capacity);
}

/* Быстрое целое -> строка, без snprintf. Цифры пишем с конца буфера, чтобы
 * обойтись одним проходом и одной копией в строку. */
void *KOR_HOT kor_int_to_str(long long value) {
    char buffer[24];
    char *end = buffer + 24;
    char *cursor = end;
    unsigned long long magnitude;

    if (value < 0) {
        magnitude = (unsigned long long)(-(value + 1)) + 1;
    } else {
        magnitude = (unsigned long long)value;
    }

    do {
        cursor -= 1;
        *cursor = (char)('0' + (int)(magnitude % 10));
        magnitude /= 10;
    } while (magnitude > 0);
    if (value < 0) {
        cursor -= 1;
        *cursor = '-';
    }
    return kor_str_new(cursor, (long long)(end - cursor));
}

/* То же для беззнакового 64-битного: значение приходит битами в long long. */
void *KOR_HOT kor_uint_to_str(long long value) {
    char buffer[24];
    char *end = buffer + 24;
    char *cursor = end;
    unsigned long long magnitude = (unsigned long long)value;

    do {
        cursor -= 1;
        *cursor = (char)('0' + (int)(magnitude % 10));
        magnitude /= 10;
    } while (magnitude > 0);
    return kor_str_new(cursor, (long long)(end - cursor));
}
/* Длины без материализации: trim — скан без копии, join — по total_len списка. */
long long kor_str_trim_len(void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    long long begin = 0;
    long long finish = text->len;
    while (begin < finish) {
        char symbol = text->data[begin];
        if (symbol == ' ' || symbol == '\t' || symbol == '\r' || symbol == '\n') begin += 1; else break;
    }
    while (finish > begin) {
        char symbol = text->data[finish - 1];
        if (symbol == ' ' || symbol == '\t' || symbol == '\r' || symbol == '\n') finish -= 1; else break;
    }
    return finish - begin;
}

long long kor_str_join_len(void *list_handle, void *sep_handle) {
    KorList *list = (KorList *)list_handle;
    KorStr *sep = (KorStr *)sep_handle;
    long long total = list->total_len;
    if (list->len > 1) {
        total += sep->len * (list->len - 1);
    }
    return total;
}
/* --- строки: join и repeat ----------------------------------------------- */

void *kor_str_adopt(char *buffer, long long length, long long capacity) {
    void *block = kor_pool_alloc(32);
    if (block == 0) {
        free(buffer);
        return kor_str_new("", 0);
    }
    KorStr *text = (KorStr *)block;
    text->data = buffer;
    text->len = length;
    text->cap = capacity;
    text->rc = 1;
    return text;
}

void *kor_str_join(void *list_handle, void *sep_handle, void *file, int line) {
    KorList *list = (KorList *)list_handle;
    KorStr *sep = (KorStr *)sep_handle;

    long long total = list->total_len;
    if (list->len > 1) {
        total += sep->len * (list->len - 1);
    }

    char *buffer = (char *)kor_xmalloc((kor_size)total + 8, (const char *)file, line);
    long long offset = 0;
    unsigned char separator = sep->len > 0 ? (unsigned char)sep->data[0] : 0;
    KorStr *first = list->len > 0 ? (KorStr *)list->items[0] : 0;

    if (first != 0) {
        if (first->len == 4) {
            unsigned int payload = 0;
            memcpy(&payload, first->data, 4);
            memcpy(buffer, &payload, 4);
            offset = 4;
        } else {
            memcpy(buffer, first->data, (kor_size)first->len);
            offset = first->len;
        }
    }

    for (long long index = 1; index < list->len; index += 1) {
        KorStr *item = (KorStr *)list->items[index];
        if (sep->len == 1 && item->len == 4) {
            unsigned int payload = 0;
            memcpy(&payload, item->data, 4);
            /* Разделитель и 4 байта элемента — одним 8-байтовым стором.
             * Три лишних байта за записанным куском перекроет следующий
             * элемент; в конце буфера они лежат за пределами длины строки. */
            unsigned long long packed = (unsigned long long)separator |
                ((unsigned long long)payload << 8);
            memcpy(buffer + offset, &packed, 8);
            offset += 5;
        } else {
            memcpy(buffer + offset, sep->data, (kor_size)sep->len);
            offset += sep->len;
            memcpy(buffer + offset, item->data, (kor_size)item->len);
            offset += item->len;
        }
    }

    buffer[total] = 0;
    return kor_str_adopt(buffer, total, total + 8);
}

void *KOR_HOT kor_str_repeat(void *text_handle, long long times, void *file, int line) {
    KorStr *text = (KorStr *)text_handle;
    if (times < 0) {
        times = 0;
    }
    /* Один раз — это та же строка: отдаём её с ещё одной ссылкой, копию
     * сделает первый же += (в рантайме copy-on-write по rc). */
    if (times == 1) {
        kor_str_retain(text);
        return text;
    }
    long long total = text->len * times;
    if (total <= 128) {
        char small[129];
        for (long long index = 0; index < times; index += 1) {
            memcpy(small + index * text->len, text->data, (kor_size)text->len);
        }
        return kor_str_new(small, total);
    }
    char *buffer = (char *)kor_xmalloc((kor_size)total + 1, (const char *)file, line);
    for (long long index = 0; index < times; index += 1) {
        memcpy(buffer + index * text->len, text->data, (kor_size)text->len);
    }
    return kor_str_adopt(buffer, total, total);
}

/* --- строки: split, lower, trim ------------------------------------------ */

void *kor_str_split(void *text_handle, void *sep_handle, void *file, int line) {
    KorStr *text = (KorStr *)text_handle;
    KorStr *sep = (KorStr *)sep_handle;
    long long estimate = text->len / (sep->len > 0 ? sep->len : 1) + 1;
    void *parts = kor_list_new(2, estimate);

    if (sep->len == 0) {
        kor_str_release(parts);
        return kor_list_new(2, 0);
    }

    long long start = 0;
    long long index = 0;

    /* Быстрый путь для односимвольного разделителя: один проход по строке.
     * Вызов memchr на каждую часть стоит дороже самого сравнения байта. */
    if (sep->len == 1) {
        unsigned char separator = (unsigned char)sep->data[0];
        const char *data = text->data;
        long long length = text->len;
        for (long long cursor = 0; cursor < length; cursor += 1) {
            if ((unsigned char)data[cursor] == separator) {
                kor_list_push_owned(parts, kor_str_new(data + start, cursor - start));
                start = cursor + 1;
            }
        }
        if (start <= length) {
            kor_list_push_owned(parts, kor_str_new(data + start, length - start));
        }
        return parts;
    }

    while (index + sep->len <= text->len) {
        if (memcmp(text->data + index, sep->data, (kor_size)sep->len) == 0) {
            void *part = kor_str_new(text->data + start, index - start);
            kor_list_push_owned(parts, part);
            index += sep->len;
            start = index;
        } else {
            index += 1;
        }
    }

    void *tail = kor_str_new(text->data + start, text->len - start);
    kor_list_push_owned(parts, tail);
    return parts;
}

/* Сколько частей даст split — без создания самих строк. Кодоген зовёт это
 * из len(str_split(...)), чтобы не материализовать список ради счётчика. */
long long kor_str_split_count(void *text_handle, void *sep_handle) {
    KorStr *text = (KorStr *)text_handle;
    KorStr *sep = (KorStr *)sep_handle;
    if (sep->len <= 0) {
        return 0;
    }
    long long parts = 1;
    if (sep->len == 1) {
        unsigned char separator = (unsigned char)sep->data[0];
        for (long long index = 0; index < text->len; index += 1) {
            if ((unsigned char)text->data[index] == separator) {
                parts += 1;
            }
        }
        return parts;
    }
    long long index = 0;
    while (index + sep->len <= text->len) {
        if (memcmp(text->data + index, sep->data, (kor_size)sep->len) == 0) {
            parts += 1;
            index += sep->len;
        } else {
            index += 1;
        }
    }
    return parts;
}
long long KOR_HOT kor_str_find_from(void *text_handle, void *needle_handle, long long start) {
    KorStr *text = (KorStr *)text_handle;
    KorStr *needle = (KorStr *)needle_handle;
    return kor_find_bytes(text->data, text->len, needle->data, needle->len, start);
}

void *kor_str_lower(void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    void *copy = kor_str_new(text->data, text->len);
    KorStr *result = (KorStr *)copy;
    for (long long index = 0; index < result->len; index += 1) {
        char symbol = result->data[index];
        if (symbol >= 'A' && symbol <= 'Z') {
            result->data[index] = (char)(symbol + 32);
        }
    }
    return result;
}

void *kor_str_trim(void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    long long begin = 0;
    long long finish = text->len;
    while (begin < finish) {
        char symbol = text->data[begin];
        if (symbol == ' ' || symbol == '\t' || symbol == '\r' || symbol == '\n') begin += 1; else break;
    }
    while (finish > begin) {
        char symbol = text->data[finish - 1];
        if (symbol == ' ' || symbol == '\t' || symbol == '\r' || symbol == '\n') finish -= 1; else break;
    }
    return kor_str_new(text->data + begin, finish - begin);
}

/* --- файлы ---------------------------------------------------------------- */

/* Читает файл целиком в строку KOR. */
void *kor_file_read(void *path_handle, void *file, int line) {
    KorStr *path = (KorStr *)path_handle;
    void *stream = fopen(path->data, "rb");
    if (stream == 0) {
        kor_fail("Cannot open file for reading.", (const char *)file, line);
        return kor_str_new("", 0);
    }

    long long capacity = 4096;
    long long length = 0;
    char *buffer = (char *)kor_xmalloc((kor_size)capacity + 1, (const char *)file, line);
    while (1) {
        if (length == capacity) {
            long long bigger = capacity * 2;
            char *next = (char *)kor_xmalloc((kor_size)bigger + 1, (const char *)file, line);
            memcpy(next, buffer, (kor_size)length);
            free(buffer);
            buffer = next;
            capacity = bigger;
        }
        kor_size got = fread(buffer + length, 1, (kor_size)(capacity - length), stream);
        if (got == 0) {
            break;
        }
        length += (long long)got;
    }
    fclose(stream);

    buffer[length] = 0;
    void *text = kor_str_new(buffer, length);
    free(buffer);
    return text;
}

/* Пишет текст в файл: append != 0 — дописать в конец. */
void kor_file_write(void *path_handle, void *text_handle, long long append, void *file, int line) {
    KorStr *path = (KorStr *)path_handle;
    KorStr *text = (KorStr *)text_handle;
    void *stream = fopen(path->data, append ? "ab" : "wb");
    if (stream == 0) {
        kor_fail("Cannot open file for writing.", (const char *)file, line);
        return;
    }
    kor_size written = fwrite(text->data, 1, (kor_size)text->len, stream);
    int closed = fclose(stream);
    if (written != (kor_size)text->len || closed != 0) {
        kor_fail("Cannot write file.", (const char *)file, line);
    }
}

/* Размер файла в байтах. */
long long kor_file_size(void *path_handle, void *file, int line) {
    KorStr *path = (KorStr *)path_handle;
    void *stream = fopen(path->data, "rb");
    if (stream == 0) {
        kor_fail("Cannot open file for reading.", (const char *)file, line);
        return 0;
    }

    long long total = 0;
    char buffer[4096];
    while (1) {
        kor_size got = fread(buffer, 1, sizeof buffer, stream);
        if (got == 0) {
            break;
        }
        total += (long long)got;
    }
    fclose(stream);
    return total;
}

/* Удаляет файл: 1 — получилось, 0 — нет. */
long long kor_file_remove(void *path_handle) {
    KorStr *path = (KorStr *)path_handle;
    return remove(path->data) == 0 ? 1 : 0;
}

/* Переименовывает файл: 1 — получилось, 0 — нет. */
long long kor_file_rename(void *old_handle, void *new_handle) {
    KorStr *old_path = (KorStr *)old_handle;
    KorStr *new_path = (KorStr *)new_handle;
    return rename(old_path->data, new_path->data) == 0 ? 1 : 0;
}

/* Читает файл строками (по \\n, \\r отрезается). */
void *kor_file_read_lines(void *path_handle, void *file, int line) {
    KorStr *path = (KorStr *)path_handle;
    void *stream = fopen(path->data, "rb");
    if (stream == 0) {
        kor_fail("Cannot open file for reading.", (const char *)file, line);
        return kor_str_new("", 0);
    }

    long long capacity = 4096;
    long long length = 0;
    char *buffer = (char *)kor_xmalloc((kor_size)capacity + 1, (const char *)file, line);
    while (1) {
        if (length == capacity) {
            long long bigger = capacity * 2;
            char *next = (char *)kor_xmalloc((kor_size)bigger + 1, (const char *)file, line);
            memcpy(next, buffer, (kor_size)length);
            free(buffer);
            buffer = next;
            capacity = bigger;
        }
        kor_size got = fread(buffer + length, 1, (kor_size)(capacity - length), stream);
        if (got == 0) {
            break;
        }
        length += (long long)got;
    }
    fclose(stream);

    void *lines = kor_list_new(2, 0);
    long long start = 0;
    for (long long index = 0; index < length; index += 1) {
        if (buffer[index] == 10) {
            long long end = index;
            if (end > start && buffer[end - 1] == 13) {
                end -= 1;
            }
            void *text = kor_str_new(buffer + start, end - start);
            kor_list_append(lines, (long long)(kor_size)text, file, line);
            kor_str_release(text);
            start = index + 1;
        }
    }
    if (start < length) {
        void *text = kor_str_new(buffer + start, length - start);
        kor_list_append(lines, (long long)(kor_size)text, file, line);
        kor_str_release(text);
    }

    free(buffer);
    return lines;
}

/* Есть ли файл: 1 — есть, 0 — нет. */
long long kor_file_exists(void *path_handle) {
    KorStr *path = (KorStr *)path_handle;
    void *stream = fopen(path->data, "rb");
    if (stream == 0) {
        return 0;
    }
    fclose(stream);
    return 1;
}

void kor_dict_print(void *handle) {
    KorDict *dict = (KorDict *)handle;
    void *out = kor_stdout();
    fputs("{", out);
    long long printed = 0;
    for (long long index = 0; index < dict->cap; index += 1) {
        if (dict->entries[index].state != 1) {
            continue;
        }
        if (printed > 0) {
            fputs(", ", out);
        }
        printed += 1;
        kor_print_str(dict->entries[index].key);
        fputs(": ", out);
        kor_print_word(dict->entries[index].value, dict->kind);
    }
    fputs("}", out);
}

/* --- JSON на C: плоский объект, без промежуточных строк на каждый символ --- */

void *kor_json_parse_native(void *text_handle, void *file, int line) {
    KorStr *text = (KorStr *)text_handle;
    void *result = kor_dict_new(KOR_STR);
    const char *data = text->data;
    long long length = text->len;
    long long index = 0;

    while (index < length && data[index] != '{') index += 1;
    if (index >= length) return result;
    index += 1;

    while (index < length) {
        while (index < length && (data[index] == ' ' || data[index] == ',' ||
               data[index] == '\n' || data[index] == '\r' || data[index] == '\t')) index += 1;
        if (index >= length || data[index] == '}') break;
        if (data[index] != '"') break;
        index += 1;
        long long key_start = index;
        while (index < length && data[index] != '"') index += 1;
        void *key = kor_str_new(data + key_start, index - key_start);
        if (index < length) index += 1;

        while (index < length && data[index] != ':') index += 1;
        index += 1;
        while (index < length && (data[index] == ' ' || data[index] == '\t')) index += 1;

        void *value;
        if (index < length && data[index] == '"') {
            index += 1;
            long long value_start = index;
            while (index < length && data[index] != '"') index += 1;
            value = kor_str_new(data + value_start, index - value_start);
            if (index < length) index += 1;
        } else {
            long long value_start = index;
            while (index < length && data[index] != ',' && data[index] != '}') index += 1;
            long long value_end = index;
            while (value_end > value_start && (data[value_end - 1] == ' ' || data[value_end - 1] == '\t')) value_end -= 1;
            value = kor_str_new(data + value_start, value_end - value_start);
        }

        kor_dict_insert_owned(result, (KorStr *)key, (long long)(kor_size)value, file, line);
    }

    return result;
}

static void kor_json_put(char *buffer, long long *offset, KorStr *text) {
    buffer[(*offset)++] = '"';
    for (long long index = 0; index < text->len; index += 1) {
        unsigned char symbol = (unsigned char)text->data[index];
        if (symbol == '"' || symbol == '\\') {
            buffer[(*offset)++] = '\\';
            buffer[(*offset)++] = (char)symbol;
        } else if (symbol == '\n') {
            buffer[(*offset)++] = '\\';
            buffer[(*offset)++] = 'n';
        } else {
            buffer[(*offset)++] = (char)symbol;
        }
    }
    buffer[(*offset)++] = '"';
}

void *kor_json_build_native(void *dict_handle, void *file, int line) {
    KorDict *dict = (KorDict *)dict_handle;
    /* Мелкий JSON собираем в стековый буфер и отдаём kor_str_new: одна
     * аллокация вместо malloc + структуры строки. */
    char local_buffer[256];
    int heap_buffer = 0;
    long long capacity = (long long)sizeof(local_buffer);
    char *buffer = local_buffer;
    long long offset = 0;
    buffer[offset++] = '{';
    int first = 1;

    for (long long index = 0; index < dict->cap; index += 1) {
        if (dict->entries[index].state != 1) continue;
        KorStr *key = dict->entries[index].key;
        KorStr *value = (KorStr *)(kor_size)dict->entries[index].value;
        long long need = offset + (key->len + value->len) * 2 + 8;
        while (need > capacity) {
            long long bigger = capacity * 2;
            char *next = (char *)kor_xmalloc((kor_size)bigger, file, line);
            memcpy(next, buffer, (kor_size)offset);
            if (heap_buffer) {
                free(buffer);
            }
            heap_buffer = 1;
            buffer = next;
            capacity = bigger;
        }
        if (!first) buffer[offset++] = ',';
        first = 0;
        kor_json_put(buffer, &offset, key);
        buffer[offset++] = ':';
        kor_json_put(buffer, &offset, value);
    }

    buffer[offset++] = '}';
    if (!heap_buffer) {
        return kor_str_new(buffer, offset);
    }
    return kor_str_adopt(buffer, offset, capacity);
}

/* --- ручная память: alloc / free / ptr[i] ------------------------------- */

/* Блоки, выделенные alloc, учитываются в хеш-таблице по адресу: поиск при
 * доступе, освобождении и проверке «не освобождён ли» — за O(1) вместо
 * линейного скана по всем блокам. Освобождённые записи не удаляются: по ним
 * отличаем двойное освобождение от чужого указателя, а malloc, вернувший тот
 * же адрес, просто оживляет запись. Таблица растёт по мере надобности, так что
 * ограничения «не больше 1024 блоков» больше нет. */

typedef struct KorMemEntry {
    void *ptr;
    long long size;
    int line;
    int state; /* 1 — живой блок, 2 — освобождён */
} KorMemEntry;

static KorMemEntry *kor_mem_slots = 0;
static long long kor_mem_capacity = 0;
static long long kor_mem_used = 0;

static void kor_mem_error(const char *message, const char *file, int line) {
    void *err = kor_stderr();
    fputs("KOR ERROR\n\nFile: ", err);
    fputs(file, err);
    fputs("\nLine: ", err);
    kor_put_int(err, line);
    fputs("\n\n", err);
    fputs(message, err);
    fputs("\n", err);
    exit(1);
}

static long long kor_mem_slot_for(void *ptr, long long capacity) {
    return (long long)(((kor_size)ptr >> 4) & (kor_size)(capacity - 1));
}

static void kor_mem_rehash(void) {
    long long capacity = kor_mem_capacity == 0 ? 256 : kor_mem_capacity * 2;
    KorMemEntry *slots = (KorMemEntry *)calloc((kor_size)capacity, sizeof(KorMemEntry));
    if (slots == 0) {
        kor_mem_error("Out of memory.", "kor_runtime", 0);
    }
    long long index = 0;
    while (index < kor_mem_capacity) {
        KorMemEntry *entry = &kor_mem_slots[index];
        if (entry->state != 0) {
            long long slot = kor_mem_slot_for(entry->ptr, capacity);
            while (slots[slot].state != 0) {
                slot = (slot + 1) & (capacity - 1);
            }
            slots[slot] = *entry;
        }
        index += 1;
    }
    if (kor_mem_slots != 0) {
        free(kor_mem_slots);
    }
    kor_mem_slots = slots;
    kor_mem_capacity = capacity;
}

static long long kor_mem_find(void *ptr) {
    if (kor_mem_capacity == 0) {
        return -1;
    }
    long long mask = kor_mem_capacity - 1;
    long long slot = kor_mem_slot_for(ptr, kor_mem_capacity);
    while (kor_mem_slots[slot].state != 0) {
        if (kor_mem_slots[slot].ptr == ptr) {
            return slot;
        }
        slot = (slot + 1) & mask;
    }
    return -1;
}

static void kor_mem_insert(void *ptr, long long size, int line) {
    if (kor_mem_capacity == 0 || kor_mem_used * 10 >= kor_mem_capacity * 7) {
        kor_mem_rehash();
    }
    long long mask = kor_mem_capacity - 1;
    long long slot = kor_mem_slot_for(ptr, kor_mem_capacity);
    while (kor_mem_slots[slot].state != 0 && kor_mem_slots[slot].ptr != ptr) {
        slot = (slot + 1) & mask;
    }
    if (kor_mem_slots[slot].state == 0) {
        kor_mem_used += 1;
    }
    kor_mem_slots[slot].ptr = ptr;
    kor_mem_slots[slot].size = size;
    kor_mem_slots[slot].line = line;
    kor_mem_slots[slot].state = 1;
}

static KorMemEntry *kor_mem_live(void *ptr, const char *file, int line) {
    long long slot = kor_mem_find(ptr);
    if (slot < 0) {
        kor_mem_error("Memory error\n\nThis pointer is not linked to an allocated block.", file, line);
    }
    if (kor_mem_slots[slot].state == 2) {
        kor_mem_error("Memory error\n\nUse of freed memory.", file, line);
    }
    return &kor_mem_slots[slot];
}

void *kor_alloc(long long size, const char *file, int line) {
    if (size < 0) {
        kor_mem_error("Memory error\n\nIndex out of the memory block bounds.", file, line);
    }
    void *data = calloc((kor_size)size, 1);
    if (data == 0) {
        kor_mem_error("Out of memory.", file, line);
    }
    kor_mem_insert(data, size, line);
    return data;
}

void kor_free(void *ptr, const char *file, int line) {
    long long slot = kor_mem_find(ptr);
    if (slot < 0) {
        kor_mem_error("Memory error\n\nThis pointer is not linked to an allocated block.", file, line);
    }
    if (kor_mem_slots[slot].state == 2) {
        kor_mem_error("Memory error\n\nThis memory has already been freed.", file, line);
    }
    kor_mem_slots[slot].state = 2;
    free(ptr);
}

long long kor_ptr_load(void *ptr, long long index, const char *file, int line) {
    KorMemEntry *entry = kor_mem_live(ptr, file, line);
    if (index < 0 || index >= entry->size) {
        kor_mem_error("Memory error\n\nIndex out of the memory block bounds.", file, line);
    }
    return (long long)((unsigned char *)ptr)[index];
}

void kor_ptr_store(void *ptr, long long index, long long value, const char *file, int line) {
    KorMemEntry *entry = kor_mem_live(ptr, file, line);
    if (index < 0 || index >= entry->size) {
        kor_mem_error("Memory error\n\nIndex out of the memory block bounds.", file, line);
    }
    if (value < 0 || value > 255) {
        kor_mem_error("Type error\n\nExpected: num 0..255\nReceived: out of byte range", file, line);
    }
    ((unsigned char *)ptr)[index] = (unsigned char)value;
}

void kor_report_leaks(const char *file) {
    long long index = 0;
    while (index < kor_mem_capacity) {
        if (kor_mem_slots[index].state == 1) {
            void *err = kor_stderr();
            fputs("KOR WARNING\n\nFile: ", err);
            fputs(file, err);
            fputs("\nLine: ", err);
            kor_put_int(err, kor_mem_slots[index].line);
            fputs("\n\nWarning\n\nMemory block of ", err);
            kor_put_int(err, kor_mem_slots[index].size);
            fputs(" bytes was not freed.\n\nHint: add free for the pointer that holds this block.\n", err);
        }
        index += 1;
    }
}

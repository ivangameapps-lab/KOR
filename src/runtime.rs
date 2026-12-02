//! Runtime KOR — встроен в компилятор.
//!
//! Этот модуль выдаёт текст LLVM IR, который подмешивается в каждый модуль
//! программы KOR: работа со строками (UTF-8, подсчёт ссылок), ввод-вывод,
//! ручная память (alloc/free) и диагностика ошибок.
//!
//! Рантайм не зависит от платформы, кроме доступа к стандартным потокам:
//! для Windows используется `__acrt_iob_func`, для Linux — глобальные
//! `stdin`/`stdout`/`stderr` из libc.

/// Целевая платформа.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Target {
    /// x86_64 Windows (MSVC/COFF).
    Windows,
    /// x86_64 Linux (ELF, System V ABI).
    Linux,
}

impl Target {
    pub fn triple(self) -> &'static str {
        match self {
            Target::Windows => "x86_64-pc-windows-msvc",
            Target::Linux => "x86_64-unknown-linux-gnu",
        }
    }

    pub fn host() -> Target {
        if cfg!(target_os = "windows") {
            Target::Windows
        } else {
            Target::Linux
        }
    }

    pub fn from_triple(triple: &str) -> Option<Target> {
        if triple.contains("windows") {
            Some(Target::Windows)
        } else if triple.contains("linux") {
            Some(Target::Linux)
        } else {
            None
        }
    }
}

/// Экранирует байты строки в формат LLVM (`\xx` для каждого байта).
pub fn escape_bytes(text: &str) -> String {
    let mut out = String::with_capacity(text.len() * 2);
    for byte in text.as_bytes() {
        out.push_str(&format!("\\{:02X}", byte));
    }
    out
}

/// Глобальная строковая константа LLVM.
fn string_constant(name: &str, text: &str) -> String {
    let mut bytes = text.as_bytes().to_vec();
    bytes.push(0);
    let size = bytes.len();
    let escaped: String = bytes.iter().map(|b| format!("\\{:02X}", b)).collect();
    format!(
        "@{} = private unnamed_addr constant [{} x i8] c\"{}\"\n",
        name, size, escaped
    )
}

/// Готовый IR контейнеров (`list<T>`, `dict<T>`), сгенерированный из
/// `tools/containers.c` скриптом `tools/gen-containers.ps1`. Модуль нейтрален
/// к платформе: в нём нет ни заголовков, ни вариативных функций.
const CONTAINERS: &str = include_str!("containers.ll");

/// Сеть под Windows: IR, сгенерированный из tools/netsock.c.
const NETSOCK_WINDOWS: &str = include_str!("netsock.windows.ll");

/// CLI под Windows: аргументы, окружение, время.
const CLI_WINDOWS: &str = include_str!("cli.windows.ll");

/// CLI под Linux.
const CLI_LINUX: &str = include_str!("cli.linux.ll");

/// Subprocess под Windows: IR из tools/subprocess_windows.c.
const SUBPROCESS_WINDOWS: &str = include_str!("subprocess.windows.ll");

/// Subprocess под Linux: IR из tools/subprocess_linux.c.
const SUBPROCESS_LINUX: &str = include_str!("subprocess.linux.ll");

/// Потоки под Windows: IR, сгенерированный из tools/threads.c.
const THREADS_WINDOWS: &str = include_str!("threads.windows.ll");

/// Потоки под Linux: IR из tools/threads_linux.c (pthreads).
const THREADS_LINUX: &str = include_str!("threads.linux.ll");

#[allow(dead_code)]
const THREADS_LINUX_STUB: &str = r#"
; ===== Потоки KOR: заглушка для Linux =====
define i64 @kor_thread_start(ptr %entry, ptr %data) {
entry:
  ret i64 0
}
define void @kor_thread_join(i64 %handle) {
entry:
  ret void
}
define void @kor_thread_sleep(i64 %millis) {
entry:
  ret void
}
"#;

/// Сеть под Linux: IR из tools/netsock_linux.c (BSD-сокеты).
const NETSOCK_LINUX: &str = include_str!("netsock.linux.ll");

#[allow(dead_code)]
const NETSOCK_LINUX_STUB: &str = r#"
; ===== Сеть KOR: заглушка для Linux =====
@.kor.net.empty = private unnamed_addr constant [1 x i8] c"\00"
@.kor.net.stub = private unnamed_addr constant [45 x i8] c"network is not available on this platform yet"
define i64 @kor_tcp_connect(ptr %host, i64 %port) {
entry:
  ret i64 0
}
define i64 @kor_tcp_send(i64 %handle, ptr %text) {
entry:
  ret i64 -1
}
define ptr @kor_tcp_recv(i64 %handle, i64 %max) {
entry:
  %s = call ptr @kor_str_new(ptr @.kor.net.empty, i64 0)
  ret ptr %s
}
define i64 @kor_tcp_listen(i64 %port) {
entry:
  ret i64 0
}
define i64 @kor_tcp_accept(i64 %listener) {
entry:
  ret i64 0
}
define void @kor_tcp_close(i64 %handle) {
entry:
  ret void
}
define ptr @kor_tcp_error() {
entry:
  %s = call ptr @kor_str_new(ptr @.kor.net.stub, i64 45)
  ret ptr %s
}
"#;

/// Собирает модуль рантайма.
pub fn runtime_module(target: Target) -> String {
    let mut out = String::new();

    out.push_str("; ===== Runtime KOR =====\n");
    out.push_str("%kor_str = type { ptr, i64, i64, i64 }\n");
    out.push_str("%kor_block = type { ptr, i64, i1, i32 }\n");
    out.push_str("@kor_blocks = internal global [1024 x %kor_block] zeroinitializer\n");
    out.push_str("@kor_block_count = internal global i64 0\n");
    out.push_str("@kor_argc = global i32 0\n");
    out.push_str("@kor_argv = global ptr null\n");


    out.push_str(
        "declare i32 @printf(ptr, ...)\n\
         declare i32 @fprintf(ptr, ptr, ...)\n\
         declare i32 @sscanf(ptr, ptr, ...)\n\
         declare i64 @strtoll(ptr, ptr, i32)\n\
         declare double @strtod(ptr, ptr)\n\
         declare i64 @fwrite(ptr, i64, i64, ptr)\n\
         declare ptr @fgets(ptr, i32, ptr)\n\
         declare i32 @snprintf(ptr, i64, ptr, ...)\n\
         declare i32 @strcmp(ptr, ptr)\n\
         declare i64 @strlen(ptr)\n\
         declare ptr @getenv(ptr)\n\
         declare i64 @time(ptr)\n\
         declare i32 @memcmp(ptr, ptr, i64)\n\
         declare ptr @memchr(ptr, i32, i64)\n\
         declare i32 @fputs(ptr, ptr)\n\
         declare i32 @fputc(i32, ptr)\n\
         declare ptr @memset(ptr, i32, i64)\n\
         declare ptr @memcpy(ptr, ptr, i64)\n\
         declare ptr @memmove(ptr, ptr, i64)\n\
         declare ptr @malloc(i64)
         declare ptr @calloc(i64, i64)
         declare ptr @realloc(ptr, i64)\n\
         declare void @free(ptr)\n\
         declare i32 @remove(ptr)\n\
         declare void @qsort(ptr, i64, i64, ptr)\n\
         declare i32 @rename(ptr, ptr)\n\
         declare void @exit(i32)\n         declare i32 @fflush(ptr)\n         declare ptr @fopen(ptr, ptr)\n         declare i64 @fread(ptr, i64, i64, ptr)\n         declare i32 @fclose(ptr)\n\n",
    );

    // Форматные строки.
    out.push_str(&string_constant(".kor.fmt.int", "%lld"));
    out.push_str(&string_constant(".kor.fmt.float1", "%.1f"));
    out.push_str(&string_constant(".kor.fmt.float", "%g"));
    out.push_str(&string_constant(".kor.fmt.bool", "%s"));
    out.push_str(&string_constant(".kor.fmt.true", "true"));
    out.push_str(&string_constant(".kor.fmt.false", "false"));
    out.push_str(&string_constant(".kor.fmt.none", "none"));
    out.push_str(&string_constant(".kor.fmt.ptr", "ptr@%p"));
    out.push_str(&string_constant(".kor.fmt.space", " "));
    out.push_str(&string_constant(".kor.fmt.nl", "\n"));

    // Сообщения об ошибках и предупреждениях.
    out.push_str(&string_constant(
        ".kor.err.eof",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nRuntime error\n\nUnexpected end of input: the program asked for a value, but the input ended.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.int",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nType error\n\nExpected: num\nReceived: %s\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.float",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nType error\n\nExpected: float\nReceived: %s\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.bool",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nType error\n\nExpected: bool\nReceived: %s\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.free",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nMemory error\n\nThis memory has already been freed.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.dangling",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nMemory error\n\nUse of freed memory.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.rangeval",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nType error\n\nValue %lld is out of range %lld..%lld.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.range",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nMemory error\n\nIndex out of the memory block bounds.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.byte",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nType error\n\nExpected: num 0..255\nReceived: out of byte range\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.ptr",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nMemory error\n\nThis pointer is not linked to an allocated block.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.divzero",
        "KOR ERROR\n\nFile: %s\nLine: %d\n\nRuntime error\n\nDivision by zero.\n",
    ));
    out.push_str(&string_constant(
        ".kor.err.oom",
        "KOR ERROR\n\nMemory error\n\nOut of memory.\n",
    ));
    out.push_str(&string_constant(
        ".kor.warn.leak",
        "KOR WARNING\n\nFile: %s\nLine: %d\n\nWarning\n\nMemory block of %lld bytes was not freed.\n\nHint: add free for the pointer that holds this block.\n",
    ));

    out.push_str(FUNCTIONS);
    out.push_str(&platform_streams(target));
    out.push_str(&platform_console(target));
    // Контейнеры идут последними: в сгенерированном файле нет метаданных,
    // но порядок всё равно фиксируем, чтобы не зависеть от этого.
    out.push_str(CONTAINERS);
    match target {
        Target::Windows => {
            out.push_str(NETSOCK_WINDOWS);
            out.push_str(THREADS_WINDOWS);
            out.push_str(SUBPROCESS_WINDOWS);
            out.push_str(CLI_WINDOWS);
        }
        Target::Linux => {
            out.push_str(NETSOCK_LINUX);
            out.push_str(THREADS_LINUX);
            out.push_str(SUBPROCESS_LINUX);
            out.push_str(CLI_LINUX);
        }
    }
    out
}

/// Доступ к стандартным потокам: различается между Windows и Linux.
fn platform_streams(target: Target) -> String {
    match target {
        Target::Windows => {
            "declare ptr @__acrt_iob_func(i32)\n\
             declare i32 @WSAStartup(i16, ptr)\n\
             declare i32 @WSAGetLastError()\n\
             declare i64 @socket(i32, i32, i32)\n\
             declare i32 @connect(i64, ptr, i32)\n\
             declare i64 @send(i64, ptr, i64, i32)\n\
             declare i64 @recv(i64, ptr, i64, i32)\n\
             declare i32 @closesocket(i64)\n\
             declare i16 @htons(i16)\n\
             declare i32 @inet_pton(i32, ptr, ptr)\n\
             declare i32 @getaddrinfo(ptr, ptr, ptr, ptr)\n\
             declare ptr @_popen(ptr, ptr)\n\
             declare i32 @_pclose(ptr)\n\
             declare i32 @system(ptr)\n\
             declare void @freeaddrinfo(ptr)\n\
             declare i32 @setsockopt(i64, i32, i32, ptr, i32)\n\
             declare i32 @htonl(i32)\n\
             declare i32 @bind(i64, ptr, i32)\n\
             declare i32 @listen(i64, i32)\n\
             declare i64 @accept(i64, ptr, ptr)\n\
             declare ptr @CreateThread(ptr, i64, ptr, ptr, i32, ptr)\n\
             declare i32 @WaitForSingleObject(ptr, i32)\n\
             declare i32 @CloseHandle(ptr)\n\
             declare void @Sleep(i32)\n\
             declare i64 @GetTickCount64()\n\
             declare i32 @QueryPerformanceFrequency(ptr)\n\
             declare i32 @QueryPerformanceCounter(ptr)\n\
             declare i32 @MultiByteToWideChar(i32, i32, ptr, i32, ptr, i32)\n\
             declare i32 @WideCharToMultiByte(i32, i32, ptr, i32, ptr, i32, ptr, ptr)\n\
             declare void @InitializeCriticalSection(ptr)\n\
             declare void @EnterCriticalSection(ptr)\n\
             declare void @LeaveCriticalSection(ptr)\n\
             declare i32 @SleepConditionVariableCS(ptr, ptr, i32)\n\
             declare void @WakeConditionVariable(ptr)\n\
             declare void @WakeAllConditionVariable(ptr)\n\
             declare void @InitializeConditionVariable(ptr)\n\
             define ptr @kor_stdin() {\nentry:\n  %p = call ptr @__acrt_iob_func(i32 0)\n  ret ptr %p\n}\n\
             define ptr @kor_stdout() {\nentry:\n  %p = call ptr @__acrt_iob_func(i32 1)\n  ret ptr %p\n}\n\
             define ptr @kor_stderr() {\nentry:\n  %p = call ptr @__acrt_iob_func(i32 2)\n  ret ptr %p\n}\n"
                .to_string()
        }
        Target::Linux => {
            "@kor.stdin = external global ptr\n\
             @kor.stdout = external global ptr\n\
             @kor.stderr = external global ptr\n\
             declare i32 @socket(i32, i32, i32)\n\
             declare i32 @connect(i32, ptr, i32)\n\
             declare i64 @send(i32, ptr, i64, i32)\n\
             declare i64 @recv(i32, ptr, i64, i32)\n\
             declare i32 @bind(i32, ptr, i32)\n\
             declare i32 @listen(i32, i32)\n\
             declare i32 @accept(i32, ptr, ptr)\n\
             declare i32 @close(i32)\n\
             declare i32 @inet_pton(i32, ptr, ptr)\n\
             declare i16 @htons(i16)\n\
             declare i32 @setsockopt(i32, i32, i32, ptr, i32)\n\
             declare ptr @popen(ptr, ptr)\n\
             declare i32 @pclose(ptr)\n\
             declare i32 @system(ptr)\n\
             declare i32 @pthread_create(ptr, ptr, ptr, ptr)\n\
             declare i32 @pthread_join(i64, ptr)\n\
             declare i32 @usleep(i32)\n\
             declare i32 @clock_gettime(i32, ptr)\n\
             declare i32 @pthread_mutex_init(ptr, ptr)\n\
             declare i32 @pthread_mutex_lock(ptr)\n\
             declare i32 @pthread_mutex_unlock(ptr)\n\
             declare i32 @pthread_cond_init(ptr, ptr)\n\
             declare i32 @pthread_cond_wait(ptr, ptr)\n\
             declare i32 @pthread_cond_broadcast(ptr)\n\
             define ptr @kor_stdin() {\nentry:\n  %p = load ptr, ptr @kor.stdin\n  ret ptr %p\n}\n\
             define ptr @kor_stdout() {\nentry:\n  %p = load ptr, ptr @kor.stdout\n  ret ptr %p\n}\n\
             define ptr @kor_stderr() {\nentry:\n  %p = load ptr, ptr @kor.stderr\n  ret ptr %p\n}\n"
                .to_string()
        }
    }
}

/// Кодировка консоли: на Windows переключаем кодовую страницу на UTF-8,
/// чтобы русский текст печатался нормально, и возвращаем прежнюю при выходе.
/// На Linux ничего делать не нужно — терминал сам разбирает UTF-8.
fn platform_console(target: Target) -> String {
    match target {
        Target::Windows => {
            r#"declare i32 @GetConsoleOutputCP()
declare i32 @GetConsoleCP()
declare i32 @SetConsoleOutputCP(i32)
declare i32 @SetConsoleCP(i32)
declare i32 @atexit(ptr)
@kor.saved.out_cp = internal global i32 0
@kor.saved.in_cp = internal global i32 0
define void @kor_console_restore() {
entry:
  %out = load i32, ptr @kor.saved.out_cp
  %out_ok = icmp sgt i32 %out, 0
  %out_untouched = icmp eq i32 %out, 65001
  %out_skip = xor i1 %out_untouched, true
  %out_do = and i1 %out_ok, %out_skip
  br i1 %out_do, label %restore_out, label %next
restore_out:
  call i32 @SetConsoleOutputCP(i32 %out)
  br label %next
next:
  %in = load i32, ptr @kor.saved.in_cp
  %in_ok = icmp sgt i32 %in, 0
  %in_untouched = icmp eq i32 %in, 65001
  %in_skip = xor i1 %in_untouched, true
  %in_do = and i1 %in_ok, %in_skip
  br i1 %in_do, label %restore_in, label %done
restore_in:
  call i32 @SetConsoleCP(i32 %in)
  br label %done
done:
  ret void
}
define void @kor_console_init() {
entry:
  %out = call i32 @GetConsoleOutputCP()
  store i32 %out, ptr @kor.saved.out_cp
  %in = call i32 @GetConsoleCP()
  store i32 %in, ptr @kor.saved.in_cp
  %out_same = icmp eq i32 %out, 65001
  br i1 %out_same, label %out_done, label %set_out
set_out:
  call i32 @SetConsoleOutputCP(i32 65001)
  br label %out_done
out_done:
  %in_same = icmp eq i32 %in, 65001
  br i1 %in_same, label %in_done, label %set_in
set_in:
  call i32 @SetConsoleCP(i32 65001)
  br label %in_done
in_done:
  call i32 @atexit(ptr @kor_console_restore)
  ret void
}
"#
            .to_string()
        }
        Target::Linux => {
            "define void @kor_console_init() {\nentry:\n  ret void\n}\n\
             define void @kor_console_restore() {\nentry:\n  ret void\n}\n"
                .to_string()
        }
    }
}

/// Функции рантайма.
const FUNCTIONS: &str = r#"
; --- создание строки из байтов ---
define ptr @kor_str_new(ptr %data, i64 %len) alwaysinline {
entry:
  %nullp = getelementptr %kor_str, ptr null, i32 1
  %ssize = ptrtoint ptr %nullp to i64
  %total = add i64 %ssize, %len
  %total1 = add i64 %total, 1
  %block = call ptr @kor_pool_alloc(i64 %total1)
  %is_null = icmp eq ptr %block, null
  br i1 %is_null, label %oom, label %copy
copy:
  %buf = getelementptr i8, ptr %block, i64 32
  %cp = call ptr @memcpy(ptr %buf, ptr %data, i64 %len)
  %endp = getelementptr i8, ptr %buf, i64 %len
  store i8 0, ptr %endp
  %f0 = getelementptr %kor_str, ptr %block, i32 0, i32 0
  store ptr %buf, ptr %f0
  %f1 = getelementptr %kor_str, ptr %block, i32 0, i32 1
  store i64 %len, ptr %f1
  %f2 = getelementptr %kor_str, ptr %block, i32 0, i32 2
  store i64 %len, ptr %f2
  %f3 = getelementptr %kor_str, ptr %block, i32 0, i32 3
  store i64 1, ptr %f3
  ret ptr %block
oom:
  %out = call ptr @kor_stdout()
  %r = call i32 @fprintf(ptr %out, ptr @.kor.err.oom)
  call void @exit(i32 1)
  ret ptr null
}

; --- длина строки в байтах ---
define i64 @kor_str_len(ptr %s) alwaysinline nounwind readonly {
entry:
  %lp = getelementptr %kor_str, ptr %s, i32 0, i32 1
  %len = load i64, ptr %lp
  ret i64 %len
}

; Сравнение содержимого двух строк (а не указателей на структуры).
define i1 @kor_str_eq(ptr %a, ptr %b) nounwind readonly {
entry:
  %alen_p = getelementptr %kor_str, ptr %a, i32 0, i32 1
  %alen = load i64, ptr %alen_p
  %blen_p = getelementptr %kor_str, ptr %b, i32 0, i32 1
  %blen = load i64, ptr %blen_p
  %same_len = icmp eq i64 %alen, %blen
  br i1 %same_len, label %check, label %different
check:
  %adata_p = getelementptr %kor_str, ptr %a, i32 0, i32 0
  %adata = load ptr, ptr %adata_p
  %bdata_p = getelementptr %kor_str, ptr %b, i32 0, i32 0
  %bdata = load ptr, ptr %bdata_p
  %cmp = call i32 @memcmp(ptr %adata, ptr %bdata, i64 %alen)
  %equal = icmp eq i32 %cmp, 0
  ret i1 %equal
different:
  ret i1 false
}

; --- счётчик ссылок ---
define void @kor_str_retain(ptr %s) alwaysinline {
entry:
  %is_null = icmp eq ptr %s, null
  br i1 %is_null, label %done, label %work
work:
  %rcp = getelementptr %kor_str, ptr %s, i32 0, i32 3
  %rc = load i64, ptr %rcp
  %is_static = icmp slt i64 %rc, 0
  br i1 %is_static, label %done, label %inc
inc:
  %new = add i64 %rc, 1
  store i64 %new, ptr %rcp
  br label %done
done:
  ret void
}

define ptr @kor_str_clone(ptr %s) {
entry:
  call void @kor_str_retain(ptr %s)
  ret ptr %s
}

define void @kor_str_release(ptr %s) alwaysinline {
entry:
  %is_null = icmp eq ptr %s, null
  br i1 %is_null, label %done, label %work
work:
  %rcp = getelementptr %kor_str, ptr %s, i32 0, i32 3
  %rc = load i64, ptr %rcp
  %is_static = icmp slt i64 %rc, 0
  br i1 %is_static, label %done, label %dec
dec:
  %new = sub i64 %rc, 1
  store i64 %new, ptr %rcp
  %is_zero = icmp eq i64 %new, 0
  br i1 %is_zero, label %free_buf, label %done
free_buf:
  %dp = getelementptr %kor_str, ptr %s, i32 0, i32 0
  %data = load ptr, ptr %dp
  %inline = getelementptr i8, ptr %s, i64 32
  %is_inline = icmp eq ptr %data, %inline
  br i1 %is_inline, label %free_struct, label %free_both
free_both:
  call void @free(ptr %data)
  br label %free_struct
free_struct:
  call void @kor_pool_free(ptr %s)
  br label %done
done:
  ret void
}

; --- конкатенация строк ---
define ptr @kor_str_concat(ptr %a, ptr %b) {
entry:
  %alp = getelementptr %kor_str, ptr %a, i32 0, i32 1
  %alen = load i64, ptr %alp
  %blp = getelementptr %kor_str, ptr %b, i32 0, i32 1
  %blen = load i64, ptr %blp
  %len = add i64 %alen, %blen
  %ap = getelementptr %kor_str, ptr %a, i32 0, i32 0
  %adata = load ptr, ptr %ap
  %bp = getelementptr %kor_str, ptr %b, i32 0, i32 0
  %bdata = load ptr, ptr %bp
  %size1 = add i64 %len, 1
  %buf = call ptr @malloc(i64 %size1)
  %is_null = icmp eq ptr %buf, null
  br i1 %is_null, label %oom, label %copy
copy:
  %cp1 = call ptr @memcpy(ptr %buf, ptr %adata, i64 %alen)
  %off = getelementptr i8, ptr %buf, i64 %alen
  %cp2 = call ptr @memcpy(ptr %off, ptr %bdata, i64 %blen)
  %endp = getelementptr i8, ptr %buf, i64 %len
  store i8 0, ptr %endp
  %nullp = getelementptr %kor_str, ptr null, i32 1
  %ssize = ptrtoint ptr %nullp to i64
  %st = call ptr @malloc(i64 %ssize)
  %is_null2 = icmp eq ptr %st, null
  br i1 %is_null2, label %oom, label %fill
fill:
  %f0 = getelementptr %kor_str, ptr %st, i32 0, i32 0
  store ptr %buf, ptr %f0
  %f1 = getelementptr %kor_str, ptr %st, i32 0, i32 1
  store i64 %len, ptr %f1
  %f2 = getelementptr %kor_str, ptr %st, i32 0, i32 2
  store i64 %len, ptr %f2
  %f3 = getelementptr %kor_str, ptr %st, i32 0, i32 3
  store i64 1, ptr %f3
  ret ptr %st
oom:
  %out = call ptr @kor_stdout()
  %r = call i32 @fprintf(ptr %out, ptr @.kor.err.oom)
  call void @exit(i32 1)
  ret ptr null
}

; --- печать ---
define void @kor_print_int(i64 %v) {
entry:
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.int, i64 %v)
  ret void
}

define void @kor_print_float(double %v) {
entry:
  %big = fcmp ogt double %v, 1.0e15
  %small = fcmp olt double %v, -1.0e15
  %out_of_range = or i1 %big, %small
  br i1 %out_of_range, label %general, label %check_integral
check_integral:
  %trunc = fptosi double %v to i64
  %back = sitofp i64 %trunc to double
  %eq = fcmp oeq double %back, %v
  br i1 %eq, label %integral, label %general
integral:
  %r1 = call i32 (ptr, ...) @printf(ptr @.kor.fmt.float1, double %v)
  ret void
general:
  %r2 = call i32 (ptr, ...) @printf(ptr @.kor.fmt.float, double %v)
  ret void
}

define void @kor_print_bool(i1 %v) {
entry:
  %s = select i1 %v, ptr @.kor.fmt.true, ptr @.kor.fmt.false
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.bool, ptr %s)
  ret void
}

define void @kor_print_none() {
entry:
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.none)
  ret void
}

define void @kor_print_str(ptr %s) {
entry:
  %dp = getelementptr %kor_str, ptr %s, i32 0, i32 0
  %data = load ptr, ptr %dp
  %lp = getelementptr %kor_str, ptr %s, i32 0, i32 1
  %len = load i64, ptr %lp
  %out = call ptr @kor_stdout()
  %r = call i64 @fwrite(ptr %data, i64 1, i64 %len, ptr %out)
  ret void
}

define void @kor_print_ptr(ptr %p) {
entry:
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.ptr, ptr %p)
  ret void
}

define void @kor_print_space() {
entry:
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.space)
  ret void
}

define void @kor_print_newline() {
entry:
  %r = call i32 (ptr, ...) @printf(ptr @.kor.fmt.nl)
  %out = call ptr @kor_stdout()
  %f = call i32 @fflush(ptr %out)
  ret void
}

; --- ввод ---
define i64 @kor_trim_line(ptr %buf) {
entry:
  %len0 = call i64 @strlen(ptr %buf)
  br label %loop
loop:
  %len = phi i64 [ %len0, %entry ], [ %len2, %cut ]
  %is_zero = icmp eq i64 %len, 0
  br i1 %is_zero, label %done, label %check
check:
  %idx = sub i64 %len, 1
  %p = getelementptr i8, ptr %buf, i64 %idx
  %c = load i8, ptr %p
  %is_nl = icmp eq i8 %c, 10
  %is_cr = icmp eq i8 %c, 13
  %is_ws = or i1 %is_nl, %is_cr
  br i1 %is_ws, label %cut, label %done
cut:
  store i8 0, ptr %p
  %len2 = sub i64 %len, 1
  br label %loop
done:
  ret i64 %len
}

define i1 @kor_read_raw(ptr %buf) {
entry:
  %in = call ptr @kor_stdin()
  %r = call ptr @fgets(ptr %buf, i32 512, ptr %in)
  %ok = icmp ne ptr %r, null
  br i1 %ok, label %bom, label %done
bom:
  ; Пропускаем метку порядка байтов (UTF-8 BOM), если она есть в начале строки.
  %b0 = load i8, ptr %buf
  %is_ef = icmp eq i8 %b0, -17
  br i1 %is_ef, label %bom2, label %done
bom2:
  %b1p = getelementptr i8, ptr %buf, i64 1
  %b1 = load i8, ptr %b1p
  %is_bb = icmp eq i8 %b1, -69
  br i1 %is_bb, label %bom3, label %done
bom3:
  %b2p = getelementptr i8, ptr %buf, i64 2
  %b2 = load i8, ptr %b2p
  %is_bf = icmp eq i8 %b2, -65
  br i1 %is_bf, label %strip, label %done
strip:
  ; Убираем ровно три байта метки порядка байтов UTF-8 (EF BB BF).
  %p3 = getelementptr i8, ptr %buf, i64 3
  call void @memmove(ptr %buf, ptr %p3, i64 508)
  br label %done
done:
  ret i1 %ok
}

define i1 @kor_only_space(ptr %p) {
entry:
  br label %loop
loop:
  %cur = phi ptr [ %p, %entry ], [ %next, %cont ]
  %c = load i8, ptr %cur
  %is_space = icmp eq i8 %c, 32
  %is_tab = icmp eq i8 %c, 9
  %is_nl = icmp eq i8 %c, 10
  %is_cr = icmp eq i8 %c, 13
  %s1 = or i1 %is_space, %is_tab
  %s2 = or i1 %s1, %is_nl
  %s3 = or i1 %s2, %is_cr
  br i1 %s3, label %cont, label %done
cont:
  %next = getelementptr i8, ptr %cur, i64 1
  br label %loop
done:
  ret i1 true
}

define i64 @kor_read_int(ptr %file, i32 %line) {
entry:
  %buf = alloca [512 x i8], align 16
  %ok = call i1 @kor_read_raw(ptr %buf)
  br i1 %ok, label %parse, label %eof
parse:
  %len = call i64 @kor_trim_line(ptr %buf)
  %endp = alloca ptr
  %value = call i64 @strtoll(ptr %buf, ptr %endp, i32 10)
  %end = load ptr, ptr %endp
  %parsed = icmp ne ptr %end, %buf
  br i1 %parsed, label %check_tail, label %bad
check_tail:
  %rest = call i1 @kor_only_space(ptr %end)
  br i1 %rest, label %ok2, label %bad
ok2:
  ret i64 %value
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.int, ptr %file, i32 %line, ptr %buf)
  call void @exit(i32 1)
  ret i64 0
eof:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.eof, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret i64 0
}

define double @kor_read_double(ptr %file, i32 %line) {
entry:
  %buf = alloca [512 x i8], align 16
  %ok = call i1 @kor_read_raw(ptr %buf)
  br i1 %ok, label %parse, label %eof
parse:
  %len = call i64 @kor_trim_line(ptr %buf)
  %endp = alloca ptr
  %value = call double @strtod(ptr %buf, ptr %endp)
  %end = load ptr, ptr %endp
  %parsed = icmp ne ptr %end, %buf
  br i1 %parsed, label %check_tail, label %bad
check_tail:
  %rest = call i1 @kor_only_space(ptr %end)
  br i1 %rest, label %ok2, label %bad
ok2:
  ret double %value
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.float, ptr %file, i32 %line, ptr %buf)
  call void @exit(i32 1)
  ret double 0.0
eof:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.eof, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret double 0.0
}

define i1 @kor_read_bool(ptr %file, i32 %line) {
entry:
  %buf = alloca [512 x i8], align 16
  %ok = call i1 @kor_read_raw(ptr %buf)
  br i1 %ok, label %parse, label %eof
parse:
  %len = call i64 @kor_trim_line(ptr %buf)
  %cmp = call i32 @strcmp(ptr %buf, ptr @.kor.fmt.true)
  %is_true = icmp eq i32 %cmp, 0
  br i1 %is_true, label %yes, label %check_false
check_false:
  %cmp2 = call i32 @strcmp(ptr %buf, ptr @.kor.fmt.false)
  %is_false = icmp eq i32 %cmp2, 0
  br i1 %is_false, label %no, label %bad
yes:
  ret i1 true
no:
  ret i1 false
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.bool, ptr %file, i32 %line, ptr %buf)
  call void @exit(i32 1)
  ret i1 false
eof:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.eof, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret i1 false
}

define ptr @kor_read_str(ptr %file, i32 %line) {
entry:
  %buf = alloca [512 x i8], align 16
  %ok = call i1 @kor_read_raw(ptr %buf)
  br i1 %ok, label %trim, label %eof
trim:
  %len = call i64 @kor_trim_line(ptr %buf)
  %s = call ptr @kor_str_new(ptr %buf, i64 %len)
  ret ptr %s
eof:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.eof, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret ptr null
}

; --- ручная память ---
define ptr @kor_alloc(i64 %size, ptr %file, i32 %line) {
entry:
  %neg = icmp slt i64 %size, 0
  br i1 %neg, label %bad, label %check_full
check_full:
  %count = load i64, ptr @kor_block_count
  %full = icmp uge i64 %count, 1024
  br i1 %full, label %full_err, label %alloc
alloc:
  %data = call ptr @calloc(i64 %size, i64 1)
  %is_null = icmp eq ptr %data, null
  br i1 %is_null, label %oom, label %reg
reg:
  %cnt = load i64, ptr @kor_block_count
  br label %scan
scan:
  %i = phi i64 [ 0, %reg ], [ %next, %scan_next ]
  %scan_more = icmp ult i64 %i, %cnt
  br i1 %scan_more, label %check, label %append
check:
  %slot_i = getelementptr %kor_block, ptr @kor_blocks, i64 %i
  %ptr_i = getelementptr %kor_block, ptr %slot_i, i32 0, i32 0
  %old = load ptr, ptr %ptr_i
  %same = icmp eq ptr %old, %data
  br i1 %same, label %maybe, label %scan_next
maybe:
  %freed_p = getelementptr %kor_block, ptr %slot_i, i32 0, i32 2
  %was_freed = load i1, ptr %freed_p
  br i1 %was_freed, label %reuse, label %scan_next
scan_next:
  %next = add i64 %i, 1
  br label %scan
reuse:
  ; malloc вернул адрес ранее освобождённого блока — переиспользуем запись,
  ; иначе повторный free увидит старую запись и решит, что память уже свободна.
  %reuse_size = getelementptr %kor_block, ptr %slot_i, i32 0, i32 1
  store i64 %size, ptr %reuse_size
  %reuse_freed = getelementptr %kor_block, ptr %slot_i, i32 0, i32 2
  store i1 false, ptr %reuse_freed
  %reuse_line = getelementptr %kor_block, ptr %slot_i, i32 0, i32 3
  store i32 %line, ptr %reuse_line
  ret ptr %data
append:
  %slot = getelementptr %kor_block, ptr @kor_blocks, i64 %cnt
  %dp = getelementptr %kor_block, ptr %slot, i32 0, i32 0
  store ptr %data, ptr %dp
  %sp = getelementptr %kor_block, ptr %slot, i32 0, i32 1
  store i64 %size, ptr %sp
  %fp = getelementptr %kor_block, ptr %slot, i32 0, i32 2
  store i1 false, ptr %fp
  %lp = getelementptr %kor_block, ptr %slot, i32 0, i32 3
  store i32 %line, ptr %lp
  %newcount = add i64 %cnt, 1
  store i64 %newcount, ptr @kor_block_count
  ret ptr %data
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.range, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret ptr null
full_err:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.oom, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret ptr null
oom:
  %err3 = call ptr @kor_stderr()
  %r3 = call i32 @fprintf(ptr %err3, ptr @.kor.err.oom, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret ptr null
}

define ptr @kor_find_block(ptr %p, ptr %file, i32 %line) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %inext, %cont ]
  %count = load i64, ptr @kor_block_count
  %inside = icmp ult i64 %i, %count
  br i1 %inside, label %check, label %notfound
check:
  %slot = getelementptr %kor_block, ptr @kor_blocks, i64 %i
  %dp = getelementptr %kor_block, ptr %slot, i32 0, i32 0
  %data = load ptr, ptr %dp
  %eq = icmp eq ptr %data, %p
  br i1 %eq, label %found, label %cont
cont:
  %inext = add i64 %i, 1
  br label %loop
found:
  ret ptr %slot
notfound:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.ptr, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret ptr null
}

define void @kor_free(ptr %p, ptr %file, i32 %line) {
entry:
  %slot = call ptr @kor_find_block(ptr %p, ptr %file, i32 %line)
  %fp = getelementptr %kor_block, ptr %slot, i32 0, i32 2
  %freed = load i1, ptr %fp
  br i1 %freed, label %double, label %mark
double:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.free, ptr %file, i32 %line)
  call void @exit(i32 1)
  br label %done
mark:
  store i1 true, ptr %fp
  %dp = getelementptr %kor_block, ptr %slot, i32 0, i32 0
  %data = load ptr, ptr %dp
  call void @free(ptr %data)
  br label %done
done:
  ret void
}

define i64 @kor_ptr_load(ptr %p, i64 %index, ptr %file, i32 %line) {
entry:
  %slot = call ptr @kor_find_block(ptr %p, ptr %file, i32 %line)
  %fp = getelementptr %kor_block, ptr %slot, i32 0, i32 2
  %freed = load i1, ptr %fp
  br i1 %freed, label %dangling, label %check_range
check_range:
  %sp = getelementptr %kor_block, ptr %slot, i32 0, i32 1
  %size = load i64, ptr %sp
  %neg = icmp slt i64 %index, 0
  %big = icmp sge i64 %index, %size
  %out = or i1 %neg, %big
  br i1 %out, label %range, label %read
read:
  %dp = getelementptr %kor_block, ptr %slot, i32 0, i32 0
  %data = load ptr, ptr %dp
  %bytep = getelementptr i8, ptr %data, i64 %index
  %byte = load i8, ptr %bytep
  %v = zext i8 %byte to i64
  ret i64 %v
dangling:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.dangling, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret i64 0
range:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.range, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret i64 0
}

define void @kor_ptr_store(ptr %p, i64 %index, i64 %value, ptr %file, i32 %line) {
entry:
  %slot = call ptr @kor_find_block(ptr %p, ptr %file, i32 %line)
  %fp = getelementptr %kor_block, ptr %slot, i32 0, i32 2
  %freed = load i1, ptr %fp
  br i1 %freed, label %dangling, label %check_range
check_range:
  %sp = getelementptr %kor_block, ptr %slot, i32 0, i32 1
  %size = load i64, ptr %sp
  %neg = icmp slt i64 %index, 0
  %big = icmp sge i64 %index, %size
  %out = or i1 %neg, %big
  br i1 %out, label %range, label %check_byte
check_byte:
  %toolarge = icmp sgt i64 %value, 255
  %toosmall = icmp slt i64 %value, 0
  %bad = or i1 %toolarge, %toosmall
  br i1 %bad, label %byte, label %write
write:
  %dp = getelementptr %kor_block, ptr %slot, i32 0, i32 0
  %data = load ptr, ptr %dp
  %bytep = getelementptr i8, ptr %data, i64 %index
  %b = trunc i64 %value to i8
  store i8 %b, ptr %bytep
  ret void
dangling:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.dangling, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret void
range:
  %err2 = call ptr @kor_stderr()
  %r2 = call i32 @fprintf(ptr %err2, ptr @.kor.err.range, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret void
byte:
  %err3 = call ptr @kor_stderr()
  %r3 = call i32 @fprintf(ptr %err3, ptr @.kor.err.byte, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret void
}

; --- преобразование значений в строку ---
define ptr @kor_to_str_bool(i1 %v) {
entry:
  %text = select i1 %v, ptr @.kor.fmt.true, ptr @.kor.fmt.false
  %length = select i1 %v, i64 4, i64 5
  %s = call ptr @kor_str_new(ptr %text, i64 %length)
  ret ptr %s
}

define ptr @kor_to_str_none() {
entry:
  %s = call ptr @kor_str_new(ptr @.kor.fmt.none, i64 4)
  ret ptr %s
}

define ptr @kor_to_str_int(i64 %v) {
entry:
  %buf = alloca [64 x i8], align 16
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 64, ptr @.kor.fmt.int, i64 %v)
  %n64 = sext i32 %n to i64
  %s = call ptr @kor_str_new(ptr %buf, i64 %n64)
  ret ptr %s
}

define ptr @kor_to_str_float(double %v) {
entry:
  %buf = alloca [64 x i8], align 16
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 64, ptr @.kor.fmt.float, double %v)
  %n64 = sext i32 %n to i64
  %s = call ptr @kor_str_new(ptr %buf, i64 %n64)
  ret ptr %s
}

define ptr @kor_to_str_ptr(ptr %v) {
entry:
  %buf = alloca [64 x i8], align 16
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 64, ptr @.kor.fmt.ptr, ptr %v)
  %n64 = sext i32 %n to i64
  %s = call ptr @kor_str_new(ptr %buf, i64 %n64)
  ret ptr %s
}

; --- строка в число ---
define i64 @kor_to_num(ptr %s, ptr %file, i32 %line) {
entry:
  %dp = getelementptr %kor_str, ptr %s, i32 0, i32 0
  %data = load ptr, ptr %dp
  %endp = alloca ptr
  %value = call i64 @strtoll(ptr %data, ptr %endp, i32 10)
  %end = load ptr, ptr %endp
  %parsed = icmp ne ptr %end, %data
  %rest = call i1 @kor_only_space(ptr %end)
  %ok = and i1 %parsed, %rest
  br i1 %ok, label %good, label %bad
good:
  ret i64 %value
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.int, ptr %file, i32 %line, ptr %data)
  call void @exit(i32 1)
  ret i64 0
}

define double @kor_to_float(ptr %s, ptr %file, i32 %line) {
entry:
  %dp = getelementptr %kor_str, ptr %s, i32 0, i32 0
  %data = load ptr, ptr %dp
  %endp = alloca ptr
  %value = call double @strtod(ptr %data, ptr %endp)
  %end = load ptr, ptr %endp
  %parsed = icmp ne ptr %end, %data
  %rest = call i1 @kor_only_space(ptr %end)
  %ok = and i1 %parsed, %rest
  br i1 %ok, label %good, label %bad
good:
  ret double %value
bad:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.float, ptr %file, i32 %line, ptr %data)
  call void @exit(i32 1)
  ret double 0.0
}

define void @kor_range_error(ptr %file, i32 %line, i64 %value, i64 %min, i64 %max) {
entry:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.rangeval, ptr %file, i32 %line, i64 %value, i64 %min, i64 %max)
  call void @exit(i32 1)
  ret void
}

define void @kor_div_zero(ptr %file, i32 %line) {
entry:
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.err.divzero, ptr %file, i32 %line)
  call void @exit(i32 1)
  ret void
}

define void @kor_report_leaks(ptr %file) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %inext, %cont ]
  %count = load i64, ptr @kor_block_count
  %inside = icmp ult i64 %i, %count
  br i1 %inside, label %check, label %done
check:
  %slot = getelementptr %kor_block, ptr @kor_blocks, i64 %i
  %fp = getelementptr %kor_block, ptr %slot, i32 0, i32 2
  %freed = load i1, ptr %fp
  br i1 %freed, label %cont, label %report
report:
  %sp = getelementptr %kor_block, ptr %slot, i32 0, i32 1
  %size = load i64, ptr %sp
  %lp = getelementptr %kor_block, ptr %slot, i32 0, i32 3
  %line = load i32, ptr %lp
  %err = call ptr @kor_stderr()
  %r = call i32 @fprintf(ptr %err, ptr @.kor.warn.leak, ptr %file, i32 %line, i64 %size)
  br label %cont
cont:
  %inext = add i64 %i, 1
  br label %loop
done:
  ret void
}
"#;

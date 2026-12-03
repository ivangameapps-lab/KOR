# KOR — шпаргалка по синтаксису (v0.21)

Одна страница, чтобы вспомнить всё. Подробности — в GUIDE.md.

## Комментарии и программа

```
// одна строка

level_mem := auto  // ОБЯЗАТЕЛЬНО: auto — освобождать, manual — не освобождать

add: net            // модуль из lib/net.kor
add: math           // затем math::abs(x) — с именем модуля
add: json
add: threading_cores

set_encoding := utf-8

fc main() -> void {
    // с этого начинается выполнение
}
```

## Переменные и типы

```
num:a = 42                 // целое 64 бита
float:pi = 3.14
str:name = "Иван"
bool:ok = true
const num:limit = 100      // нельзя менять

u8:byte = 255              // 0..255
u16:port = 8080            // 0..65535
i32:delta = -5             // 32-битное со знаком
u64:big = to_u64(1) << 63  // беззнаковое 64 бита
u64:mask = to_u64(-1)      // 2^64-1 (биты знакового -1)
```

Тип всегда перед именем через `:`, значение — через `=`.
Неявных сужений нет: `u8` из `num` — только `to_u8(x)`.
`num` и `u64` не смешиваются в одной операции — приводи явно
`to_u64(x)` / `to_num(x)`; деление, остаток и `<` у `u64` беззнаковые.

## Печать и ввод

```
print("текст", 42, pi)     // можно несколько значений
print(items)               // список/словарь печатается целиком

num:x = in                 // прочитать число
str:s = in                 // прочитать строку
```

## Арифметика и сравнения

```
+ - * / %                  // числа
+                          // строки склеиваются
<< >> >>> & | ^ ~          // биты: сдвиги (>> со знаком, >>> без), И, ИЛИ, искл. ИЛИ, отрицание
== != < <= > >=
and or not
```

## Условия

```
if x > 0 {
    print("плюс")
} elif x == 0 {
    print("ноль")
} else {
    print("минус")
}

num:kind = x > 0 ? 1 : -1       // тернарник: лениво, числа/bool/float

switch x {
    case 1 { print("один") }
    case 2 { print("два") }
    default { print("другое") }
}

enum Color { Red Green Blue }     // свои типы-константы
Color:c = Color.Green
if c == Color.Green { print("зелёный") }
match c {                          // match = switch
    case Color.Red { print("R") }
    default { print("?") }
}
// switch без провалов: ровно один блок; сравнение через == (num/str/bool/…)
```

## Циклы

```
while x < 10 {
    x = x + 1
}

for item in items {        // по списку
    print(item)
}

for i in 0..10 {           // диапазон: 0..9
    print(i)
}

for i in 0..10 step 3 {    // шаг: 0,3,6,9; step -1 — вниз
    print(i)
}

outer: while x < 10 {      // метка цикла
    for i in 0..10 {
        continue outer     // к следующей итерации внешнего
        break outer        // выйти из внешнего
    }
}

for key in data.keys() {   // по ключам словаря
    print(key, data[key])
}

for key in data {          // то же: for по словарю идёт по ключам
    print(key, data[key])
}

do {                       // тело хотя бы один раз
    x = x + 1
} while x < 10

break                      // выйти из цикла
continue                   // к следующей итерации
```

## Функции

```
fc sum(num:a, num:b) -> num {
    return a + b
}

fc hello(str:name) -> void {
    print("привет, " + name)
}

fc main() -> void {
    print(sum(2, 3))
    hello("Иван")
}
```

fc twice(num:x) -> num { return x * 2 }
fn:f = lambda(num:x) -> num { return x * x }  // лямбда без захвата
fn:g = twice        // функция как значение
print(f(5))         // 25
print(g(21))        // 42

## Строки

```
str:s = "hello"
len(s)                     // длина в байтах
s == "hello"               // сравнение содержимого
s + "!"                    // склейка

str_find(s, "ll")          // 2, или -1
str_slice(s, 0, 4)         // "hell"
str_split("a,b", ",")      // list<str> ["a", "b"]
str_lower("ABC")           // "abc"
str_trim("  hi  ")         // "hi"
str_join(parts, ", ")      // собрать список строк в одну
str_repeat("ab", 3)        // "ababab"

str:name = "Иван"
print("Привет, ${name}!")  // интерполяция: ${выражение}
print(format("{} + {} = {}", 2, 3, 5))  // format: {} по порядку

to_str(42)                 // "42"
to_num("42")               // 42
to_float("3.5")            // 3.5
```

## Списки и словари

```
list<num>:a = list<num>()
a.append(10)
a.append(20)
print(a[0])                // 10
print(len(a))              // 2
a[0] = 99
a.pop()                    // убрать последний
sort(a)                    // по возрастанию

list<num>:b = list<num>(100)   // сразу с ёмкостью

dict<str, num>:ages = dict<str, num>()
ages["ivan"] = 30
print(ages["ivan"])
print(ages.has("ivan"))    // true
for key in ages.keys() { }
print(len(ages))
```

## Структуры

```
struct Point { num:x num:y }
Point:p = Point(1, 2)      // конструктор по порядку полей
p.x = 5                    // поле читается и пишется
print(p.x + p.y)

fc norm(Point:p) -> num {  // метод: первый параметр — структура
    return p.x * p.x + p.y * p.y
}
print(p.norm())            // = norm(p)
```

```
struct Point {
    num:x
    num:y
}

Point:p = Point(1, 2)
print(p.x)                 // 1
p.x = 5
print(p.x + p.y)
```

Поля: `num`, `float`, `bool`. Передавать/возвращать структуры пока нельзя.

## Файлы

```
write_file("data.txt", "текст")
append_file("log.txt", "строка\n")
str:text = read_file("data.txt")
print(file_exists("data.txt"))   // bool
print(file_size("data.txt"))     // байты
list<str>:lines = file_lines("data.txt")
remove_file("data.txt")
rename_file("a.txt", "b.txt")
```

## Ошибки

```
try {
    str:text = read_file("нет.txt")
} except {
    print("файла нет")
}

try {
    str:text = read_file("нет.txt")
} except (e) {              // e — текст ошибки
    print("ошибка: " + e)
}
```

Ловятся все ошибки рантайма: файлы, границы списков, ключ словаря, деление на
ноль, разбор `in`/`to_num`, память. Ошибка откатывает стек до ближайшего
`except` — выражение не досчитывается. `try` можно вкладывать и ставить в
цикл; `return`/`break`/`continue` внутри try работают как обычно. Ошибка вне
`try` фатальна (KOR ERROR и код 1).

## Сеть — простой режим

```
str:response = http_get("http://example.com/")
str:response = http_post_json("http://example.com/api", "{\"a\":\"b\"}")

print(http_headers(response))
print(http_body(response))
```

## Сеть — низкий уровень

```
num:sock = tcp_connect("127.0.0.1", 8080)   // 0 при ошибке
tcp_set_timeout(sock, 500)                  // приём/передача, мс
tcp_send(sock, "GET / HTTP/1.0\r\n\r\n")
str:answer = tcp_recv(sock, 4096)           // "" при таймауте/закрытии
tcp_close(sock)

// сервер
num:server = tcp_listen(8080)
num:client = tcp_accept(server)

// быстрый режим, без строк
ptr<u8>:buf = alloc<u8>(65536)
tcp_set_nodelay(sock)
tcp_set_buffer(sock, 65536, 65536)
num:sent = tcp_send_bytes(sock, buf, 1024)
num:got = tcp_recv_bytes(sock, buf, 65536)
```

## Потоки и задачи

```
fc worker(ptr<num>:data) -> void {
    data[0] = data[0] * 2
}

num:handle = thread_start(worker, cell)
thread_join(handle)
thread_sleep(100)

num:task = task_start(worker, cell)
await task                // или task_await(task)
```

Функция потока/задачи: ровно один указатель, возврат `void`.

## Аргументы, окружение, время

```
list<str>:a = args()       // korc run app.kor -- привет 42
str:user = env("USERNAME")
num:ms = clock_ms()        // монотонные миллисекунды
print(now())               // "2026-12-01 18:40:01" (UTC)
sleep_ms(100)
exit(0)
```

## Внешние программы

```
str:out = run_capture("cmd /c echo hi")
num:code = run_status("cmd /c exit 3")
```

## Память

```
ptr<num>:data = alloc<num>(10)   // 10 чисел
data[0] = 42
free data

ptr<u8>:bytes = alloc<u8>(1024)  // байтовый буфер
```

## JSON

```
add: json

dict<str, str>:data = dict<str, str>()
data["url"] = "https://example.com"
str:encoded = json_build(data)          // {"url":"..."}
dict<str, str>:parsed = json_parse(encoded)
print(json_get(parsed, "url"))
```

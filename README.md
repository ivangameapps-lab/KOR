# KOR — компилятор языка KOR
> English documentation: [README.en.md](README.en.md)


KOR — собственный язык программирования: строгая типизация, ручное управление
памятью, UTF-8 строки. Компилятор `korc` написан на Rust и транслирует код KOR
в **LLVM IR**, из которого LLVM собирает нативный исполняемый файл.

```
main.kor
   │  лексер
   ▼
 токены
   │  парсер
   ▼
   AST
   │  проверка типов
   ▼
   LLVM IR  ──►  clang / llc  ──►  main.exe
```

Никаких обёрток над другими языками: KOR — самостоятельный язык, `korc`
генерирует собственный IR, а рантайм (строки, ввод-вывод, ручная память)
встроен в компилятор как LLVM-модуль.

## Self-hosted компилятор подмножества KOR (на самом KOR)

Важное уточнение: это **не компилятор всего языка**, а self-hosted-компилятор
**подмножества** KOR. На KOR написаны лексер, парсер и генератор C (синтаксис
языка не менялся); полного `korc` он пока не заменяет — в подмножестве нет
структур, `enum`, `float`, `try/except`, `for`, `switch`, лямбд и остального.

Зато компилятор **компилирует сам себя**: поколение 1 (собрано настоящим
`korc`) собирает `korc.kor` в поколение 2, и оба поколения дают одинаковый
вывод на всех тестах. Поддержаны `list<num>`, `list<str>`, `dict<str, num>`,
индексы, методы и строковые функции.

Настоящий `korc` собирает `selfhost/korc.kor`, затем этот компилятор переводит
тестовые программы в C, clang — в исполняемый файл, а вывод сравнивается с
выводом `korc`:

```
powershell -ExecutionPolicy Bypass -File selfhost/run.ps1
```

Подробности, подмножество и план до полного self-hosting — `selfhost/README.md`.

## Требования

| Что | Зачем | Как поставить |
| --- | --- | --- |
| Rust 1.70+ | компилятор `korc` | https://rustup.rs |
| LLVM (clang) 15+ | сборка `.ll` → машинный код | `winget install LLVM.LLVM` |

LLVM нужен только для финальной сборки: `korc build` работает и без него.

## Быстрый старт

```bash
cd korc
cargo build --release

# сгенерировать LLVM IR
korc target/release/korc.exe build examples/hello.kor

# собрать исполняемый файл и запустить
korc target/release/korc.exe run examples/hello.kor
```

Программа на KOR:

```
// examples/hello.kor
level_mem := auto

fc main() -> void {
    str:name = "Мир"
    print("Привет, " + name + "!")

    num:age = 15
    if age >= 18 {
        print("Совершеннолетний")
    } elif age >= 14 {
        print("Подросток")
    } else {
        print("Ребёнок")
    }
}
```

```
Привет, Мир!
Подросток
```

## Команды

| Команда | Что делает |
| --- | --- |
| `korc build <файл.kor>` | проверяет типы и пишет `<файл>.ll` |
| `korc compile <файл.kor>` | пишет `<файл>.ll` и собирает `<файл>.exe` |
| `korc run <файл.kor>` | собирает и запускает программу |

Флаг `--target windows` / `--target linux` выбирает платформу IR
(по умолчанию — та, на которой запущен компилятор).

Флаг `--native` добавляет `-march=native`: сборка под процессор этой машины
(AVX2/AVX-512 и прочие наборы команд). Даёт 1–8% на горячих циклах, но
исполняемый файл перестаёт быть переносимым на более старые CPU. Работает с
`compile` и `run`; `korc build` флаг принимает и игнорирует — он не зовёт clang.

```powershell
korc compile bench\bench4.kor --native
korc run   play.kor --native
```

### Запуск из PowerShell

В PowerShell строка, начинающаяся с кавычек, **не считается командой** — там нужен
оператор вызова `&`. Поэтому `korc.cmd` в PowerShell запускается так:

```powershell
& "C:\path\to\korc\korc.cmd" run "C:\path\to\korc\play.kor"
```

Форма, одинаково корректная и в `cmd.exe`, и в PowerShell:

```bat
cmd /c call "C:\path\to\korc\korc.cmd" run "C:\path\to\korc\play.kor"
```

Именно её используют расширение VS Code и задачи — поэтому кнопка **▶** работает
в любом терминале.

## Кодировка консоли

Русский текст печатается в UTF-8. Консоль Windows по умолчанию однобайтовая
(866 или 1251), поэтому и компилятор, и программы KOR на время работы
переключают кодовую страницу на UTF-8 (65001), а при выходе возвращают
исходную — ваш терминал останется как был.

Метка порядка байтов (UTF-8 BOM) во входных данных молча убирается: так
программа корректно читает ввод и из файла, и из конвейера.

Проверить, что всё работает:

```powershell
powershell -ExecutionPolicy Bypass -File tools\check-encoding.ps1
```

## Редактор: VS Code

В проекте лежат настройки VS Code и расширение с подсветкой синтаксиса.

```
korc/
  .vscode/
    tasks.json      задачи: запуск, сборка .ll, .exe, тесты
    settings.json   ассоциация .kor, отступы, перенос строк
  vscode-kor/       исходники расширения (package.json, extension.js, грамматика)
  vsix/             сборочная папка пакета расширения
  build-vsix.ps1    сборка .vsix из vscode-kor + установка в VS Code
```

Пересобрать и установить расширение (после правки `vscode-kor/`):

```powershell
powershell -ExecutionPolicy Bypass -File build-vsix.ps1
```

Скрипт сам синхронизирует `vscode-kor/` → `vsix/extension/`, проверяет, что версия в
`package.json` совпадает с версией в `extension.vsixmanifest`, и ставит пакет в VS Code.

> Важно: версия в `package.json` и в `extension.vsixmanifest` должна совпадать.
> При расхождении VS Code молча отбрасывает расширение: файл `.kor` остаётся серым,
> а кнопка **▶** не появляется.

Установить расширение и открыть проект:

```bat
code --install-extension ..\kor-lang-0.2.2.vsix
code .
```

Горячие клавиши:

| Действие | Как |
| --- | --- |
| Собрать и запустить текущий файл | `Ctrl+Shift+B` или кнопка **▶** в панели редактора |
| То же самое | `Ctrl+Shift+R` |
| Только LLVM IR (`.ll`) | кнопка «📄» или `Ctrl+Shift+I` |
| Другие задачи (`.exe`, тесты) | `Ctrl+Shift+P` → «Tasks: Run Task» |
| Пересобрать сам компилятор | задача «KOR: пересобрать компилятор» |
| Прогнать тесты языка | задача «KOR: прогнать тесты» |

Вывод программы появляется в панели терминала.

Команды расширения: `Ctrl+Shift+P` → «KOR: Запустить файл» / «Собрать LLVM IR»
/ «Собрать исполняемый файл».

## Гайд по синтаксису

Полный справочник — в [GUIDE.md](GUIDE.md): типы, операторы, условия, циклы,
функции, строки, ручная память, формат ошибок и шпаргалка.

## Что умеет язык сейчас

* Типы: `num`, `u8`, `u16`, `i32`, `float`, `str`, `bool`, `none`, `ptr`, `ptr<T>`, `list<T>`, `dict<str, T>`.
* Объявления `тип:имя = значение` и `const тип:имя = значение`, строгая
  проверка типов при присваивании. Целый литерал можно присвоить `float`.
* Арифметика: `+ - * / %`, целочисленное деление `div`, сравнения, `and` / `or` / `not`.
  `/` двух целых — целое, как в C; `div` — то же самое явно.
* Условия `if / elif / else`; циклы `while`, `for item in список` и `for i in 0..n`; `break` и `continue`.
* Функции `fc имя(параметры) -> тип`, рекурсия, точка входа `fc main()`.
* Ввод `in` с проверкой по типу, вывод `print`, длина `len()` для строк и контейнеров.
* Кодировка: необязательная `set_encoding := utf-8` первой строкой.
* Импорт `add: файл` — функции из другого файла программы; стандартная библиотека в `lib/`.
* Файлы: `read_file`, `write_file`, `append_file`, `file_exists`, `file_size`, `file_lines`, `remove_file`, `rename_file`.
* Потоки: `thread_start`, `thread_join`, `thread_sleep`; пул задач `task_start`/`await`; библиотека `threading_cores` (Windows и Linux).
* CLI: `args()`, `env()`, `clock_ms()`, `now()`, `exit()`, `sleep_ms()`; аргументы через `korc run file.kor -- ...`.
* Сеть: TCP-клиент `tcp_connect`, `tcp_send`, `tcp_recv`, `tcp_close`, ошибки через `tcp_error()` (Windows и Linux, DNS-имена работают); TCP-сервер `tcp_listen`/`tcp_accept`, таймауты, быстрый байтовый режим `tcp_send_bytes`/`tcp_recv_bytes`, `tcp_set_nodelay`; HTTP в `lib/net.kor`: простой режим `http_get(url)` / `http_post_json(url, body)`, низкий уровень `http_fetch` + `tcp_*`.
* Контейнеры: `list<num>` и `dict<str, num>` — создание, индексация, методы
  (`append`, `len`, `get`, `set`, `pop`, `keys`, ...), печать целиком и
  встроенная сортировка `sort(items)` на месте.
* Структуры: `struct Point { num:x num:y }`, конструктор по позиции
  `Point(1, 2)`, чтение и запись полей `p.x`; структура — локальное значение
  без кучи и счётчика ссылок.
* Ручная память: байтовый `ptr` с проверками и быстрый `ptr<num>`/`ptr<float>` (`alloc<num>(1024)`), `free`; запас памяти списка — `list<num>(1024)`.
* Строки UTF-8 со счётчиком ссылок, `str_find` и `str_slice`.
* Сообщения об ошибках в формате спецификации §15 и предупреждения об утечках памяти.

Полное описание — в [SPEC.md](SPEC.md).

## Контейнеры

```
fc main() -> void {
    list<num>:numbers = list<num>()
    numbers.append(10)
    numbers.append(20)
    numbers[0] = 5

    num:total = 0
    for item in numbers {
        total = total + item
    }

    dict<str, num>:ages = dict<str, num>()
    ages.set("Аня", 19)
    ages["Борис"] = 22

    print(numbers)        // [5, 20]
    print(ages)           // {Аня: 19, Борис: 22}
    print(ages.get("Аня"))
}
```

Список и словарь — ссылочные значения со счётчиком ссылок: копия переменной
делит те же данные, а память освобождается, когда ссылок не осталось.
Элементы хранятся одним машинным словом, поэтому списки быстрые, а вложенные
контейнеры (`list<list<num>>`) пока запрещены.

## Структуры

```
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1, 2)   // конструктор: аргументы в порядке полей
    print(p.x)              // 1
    print(p.y)              // 2
    p.x = 5                 // запись поля
    print(p.x + p.y)        // 7
}
```

Поля бывают только `num`, `float` и `bool`. Структура — локальное значение:
лежит в стеке, копируется при присваивании, память в куче не выделяется.
Передавать структуры в функции, возвращать их, класть в `list`/`dict`
и сравнивать пока нельзя — компилятор скажет об этом понятной ошибкой.
Пример целиком — `examples/structs.kor`.


## Примеры

В каталоге `examples/`:

| Файл | Что показывает |
| --- | --- |
| `hello.kor` | строки, условия, цикл |
| `calculator.kor` | ввод с клавиатуры, арифметика |
| `age_check.kor` | функция с возвратом, `elif` |
| `check_age.kor` | функция `-> num` с `return`, ввод и условие |
| `collections.kor` | списки, словари, `for`, методы контейнеров |
| `structs.kor` | структуры: объявление, конструктор, чтение и запись полей |
| `sorted_input.kor` | ввод чисел, список и сортировка; модули через `add:` |
| `web_prime.kor` | многопоточный HTTP-сервер: считает простые числа по запросу |
| `byte_buffer.kor` | последовательность чисел вручную: буфер `ptr` и запись по 8 байт |
| `functions.kor` | функции, рекурсия, `to_str` |
| `memory.kor` | `alloc`, индексация, `free`, единицы измерения |

## Тесты

```bash
cargo test --release
```

210 тестов: проверка типов, точные целые, структуры и методы, контейнеры, импорт,
кодировка, циклы, память и `level_mem`, файлы, сеть, HTTP, строки, обработка
ошибок, стандартная библиотека (включая `tensor`, `nn`, `transformer`),
сообщения об ошибках, самокомпиляция `selfhost/korc.kor` и полный цикл
`KOR → IR → машинный код → запуск` (нужен clang).

## Скорость

`bench/run_all.ps1` гоняет 30 базовых задач на KOR, C++ (`bench_cpp.cpp`) и
Rust (`bench_rs.rs`) с одинаковыми размерами и сверкой контрольных сумм.
Текущая таблица и разбор узких мест — в [bench/RESULTS.md](bench/RESULTS.md):
Сравнительные тесты — `bench/compare.ps1` (суммы KOR, C++ и Rust обязаны
совпасть) и `cargo test --release --test compare`; в CI таблица публикуется в
summary workflow `Compare`, образец — [bench/COMPARISON.md](bench/COMPARISON.md).
на 02.12.2026 KOR быстрее C++ в 14 тестах из 24, быстрее или наравне с Rust —
в 16 из 24.

## Структура проекта

```
korc/
  src/
    lexer.rs      лексер: токены, комментарии, строки, числа с единицами
    parser.rs     парсер: рекурсивный спуск, AST
    ast.rs        узлы синтаксического дерева
    types.rs      типовая система
    ir.rs         проверка типов + генерация LLVM IR
    runtime.rs    рантайм KOR (строки, ввод-вывод, память) — встроен в компилятор
    driver.rs     вызов clang для финальной сборки
    main.rs       CLI
  examples/       примеры программ
  tests/          тесты языка
```

## Решения, принятые при проектировании

| Вопрос | Решение |
| --- | --- |
| Во что компилировать | LLVM IR, дальше — LLVM |
| Платформы | Windows x64 и Linux x64 |
| Рантайм | встроен в компилятор |
| `num` и `float` | смешиваются в арифметике, но не при присваивании |
| Функции | все через `fc`, точка входа — `fc main()` |
| Память | отдельный тип `ptr`, `alloc(size)` / `free имя` |
| Строки | UTF-8, структура `ptr + length + capacity`, подсчёт ссылок |
| Структуры | локальные значения в стеке, конструктор по позиции, без кучи и refcount |
| `//` | комментарий, целочисленное деление — `div` |

## Стандартная библиотека

В `lib/` лежат модули на самом KOR — их можно читать и править как обычный код:

| Модуль | Что даёт |
| --- | --- |
| `io` | `read_numbers()` — числа по одному до пустой строки, `read_count()`, `read_number(i)`, `read_text()` |
| `math` | `abs`, `min`, `max`, `clamp`, `gcd`, `pow_int` |
| `sort` | `sort_desc(items)`, `is_sorted(items)` |
| `strings` | `starts_with`, `ends_with`, `contains`, `index_of`, `count_of`, `replace_all`, `trim`, `pad_left`/`pad_right`, `reverse`, `substr`, `is_digit_text`, `is_number`, `char_at`, `lines` |
| `collections` | `sum`, `product`, `min_of`/`max_of`, `average`, `contains_num`, `index_of_num`, `unique_num`, `reverse_nums`, `range_list`, `fill_list`, `contains_str`, `unique_str` |
| `random` | `rng_new(seed)`, `rand_int`, `rand_unit`, `rand_bool`, `shuffle`, `shuffle_strs`, `pick`, `pick_str` — состояние передаётся явно |
| `paths` | `path_join`, `path_base`, `path_dir`, `path_ext`, `path_stem`, `path_is_absolute`, `path_with_ext` |
| `fmt` | `pad_int`, `pad_zero`, `human_bytes`, `duration_ms`, `percent`, `ratio` |
| `transformer` | эмбеддинги, позиции, QKV-проекции, multi-head attention с causal-маской и dropout, LayerNorm, FFN с ReLU; прямой проход — `examples/transformer_forward.kor` |
| `nn` | линейный слой `nn_linear`, `nn_softmax`, кросс-энтропия `nn_cross_entropy`, градиент `nn_softmax_grad`, шаг `nn_sgd`, `nn_accuracy`; обучение — `examples/nn_and.kor` |
| `tensor` | тензоры на `list<float>`: `t_fill`/`t_zeros`, `t_add`/`t_sub`/`t_mul`/`t_scale`, `t_dot`, `t_matmul`/`t_matvec`/`t_vecmat`, `t_outer`, `t_transpose`, `t_softmax`, `t_sigmoid`, `t_mse`/`t_cross_entropy`; обучение — `examples/tensor_demo.kor` |

```
add: math
add: sort
```

Компилятор ищет файл импорта в таком порядке: рядом с программой, в `lib/` рядом
с ней, в `lib/` проекта (рядом с рабочим каталогом). Поэтому короткого `add: math`
достаточно.

Память под список можно выделить сразу, как в `alloc`:

```
list<num>:numbers = list<num>(1024)   // место под 1024 элемента
numbers.append(5)                     // и рост дальше, если понадобится
```

## Что ещё не сделано

- Нет глобальных переменных, обобщённых типов и вложенных контейнеров
  (`list<list<num>>` запрещён).
- Поля структур — только `num`, `float`, `bool`; структуры не содержат ссылок.
- Лямбды без захвата внешних переменных, `fn`-параметры не поддерживаются.
- Компилятор однопоточный, инкрементальной сборки нет.
- Тензоры и трансформеры — прямой проход; autograd-граф (обучение backprop)
  в планах. PyTorch-совместимости нет.
- Открытые вопросы языка — в конце [SPEC.md](SPEC.md), план — в [bench/PLAN.md](bench/PLAN.md).

## Лицензия

MIT — см. [LICENSE](LICENSE).

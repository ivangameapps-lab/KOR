//! Тесты языка KOR.
//!
//! Часть тестов проверяет только компиляцию (быстро, LLVM не нужен),
//! часть — полный цикл: KOR → LLVM IR → машинный код → запуск программы.

use std::fs;
use std::path::PathBuf;

use korc::compile_file;
use korc::compile_to_ir;
use korc::driver;
use korc::runtime::Target;

/// Добавляет обязательный `level_mem`, если его нет в тестовой программе.
/// Пишется в первую строку через `;`, чтобы номера строк не сдвигались.
fn with_mem_level(source: &str) -> String {
    if source.contains("level_mem") {
        source.to_string()
    } else {
        format!("level_mem := auto; {}", source)
    }
}

/// Компилирует исходный код и возвращает текст ошибки.
fn compile_error(source: &str) -> String {
    match compile_to_ir(&with_mem_level(source), "test.kor", Target::host()) {
        Ok(ir) => panic!("Ожидалась ошибка компиляции, но программа собралась:\n{}", ir),
        Err(error) => error.render(),
    }
}

/// Компилирует исходный код, паникуя при ошибке.
fn compile_ok(source: &str) -> String {
    match compile_to_ir(&with_mem_level(source), "test.kor", Target::host()) {
        Ok(ir) => ir,
        Err(error) => panic!("Ожидалась успешная компиляция:\n{}", error.render()),
    }
}

/// Собирает и запускает программу, возвращает вывод и stderr.
fn run(source: &str, input: &str) -> (String, String, i32) {
    if driver::find_toolchain().is_none() {
        panic!("Не найден clang — тесты исполнения невозможны");
    }

    let ir = compile_ok(source);
    static COUNTER: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    let unique = COUNTER.fetch_add(1, std::sync::atomic::Ordering::SeqCst);
    let directory = std::env::temp_dir().join(format!(
        "kor_test_{}_{}",
        std::process::id(),
        unique
    ));
    fs::create_dir_all(&directory).expect("не удалось создать временный каталог");

    let ir_path = directory.join("test.ll");
    let exe_path = directory.join("test.exe");
    fs::write(&ir_path, ir).expect("не удалось записать .ll");
    driver::link_executable(&ir_path, &exe_path, false).expect("не удалось собрать программу");

    let result = driver::run_executable_with_input(&exe_path, input).expect("не удалось запустить");
    let _ = fs::remove_dir_all(&directory);
    let (stdout, stderr, code) = result;
    // Консоль Windows завершает строки CRLF — приводим к LF для сравнения.
    (
        stdout.replace("\r\n", "\n"),
        stderr.replace("\r\n", "\n"),
        code,
    )
}

/// Путь к модулю стандартной библиотеки (`lib/`).
fn stdlib(name: &str) -> String {
    let path = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("lib")
        .join(name);
    fs::read_to_string(path).expect("не удалось прочитать модуль стандартной библиотеки")
}

/// Путь к примерам, которые идут вместе с проектом.
fn example(name: &str) -> String {
    let path: PathBuf = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("examples")
        .join(name);
    fs::read_to_string(path).expect("не удалось прочитать пример")
}

// --- проверки типов и компиляции -----------------------------------------

#[test]
fn принимает_корректную_программу() {
    compile_ok(
        r#"
fc add(num:a, num:b) -> num {
    return a + b
}

fc main() -> void {
    num:x = add(1, 2)
    str:s = "текст"
    bool:flag = true
    float:f = 1.5
    none:n = none
    print(x)
    print(s)
    print(flag)
    print(f)
    print(n)
}
"#,
    );
}

#[test]
fn ошибка_несовпадения_типов() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:age = 15
    age = "Привет"
}
"#,
    );
    assert!(error.contains("Expected: num"), "{}", error);
    assert!(error.contains("Received: str"), "{}", error);
    assert!(error.contains("Variable: age"), "{}", error);
    assert!(error.contains("Line: 4"), "{}", error);
}

#[test]
fn num_и_float_не_смешиваются_при_присваивании() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1.5
}
"#,
    );
    assert!(error.contains("Expected: num"), "{}", error);
    assert!(error.contains("Received: float"), "{}", error);
}

#[test]
fn num_и_float_смешиваются_в_арифметике() {
    // Результат арифметики — float, поэтому в num его положить нельзя.
    let error = compile_error(
        r#"
fc main() -> void {
    num:a = 2
    float:b = 1.5
    num:c = a * b
}
"#,
    );
    assert!(error.contains("Expected: num"), "{}", error);
}

#[test]
fn битовые_операции_и_сдвиги() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:x = 13
    print(x & 7)
    print(x | 8)
    print(x ^ 1)
    print(x << 2)
    print(x >> 2)
    print(-13 >> 2)
    print(x >>> 1)
    print(~x)
}
"#,
        "",
    );
    assert_eq!(stdout, "5\n13\n12\n52\n3\n-4\n6\n-14\n");
}

#[test]
fn беззнаковый_u64() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    u64:a = to_u64(-1)
    print(a)
    print(a / 2)
    print(a % 10)
    print(a > 1)
    u64:sum = 0
    num:i = 0
    while i < 10 {
        sum += to_u64(i)
        i += 1
    }
    print(sum)
    print(to_str(sum))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "18446744073709551615\n9223372036854775807\n5\ntrue\n45\n45\n"
    );
}

#[test]
fn u64_не_смешивается_с_num() {
    let error = compile_error(
        r#"
fc main() -> void {
    u64:a = 1
    num:b = 2
    num:c = b + to_num(a)
    print(c)
    print(a + b)
}
"#,
    );
    assert!(error.contains("num и u64 не смешиваются"), "{}", error);
}

#[test]
fn неизвестная_переменная() {
    let error = compile_error(
        r#"
fc main() -> void {
    print(missing)
}
"#,
    );
    assert!(error.contains("Неизвестная переменная: missing"), "{}", error);
}

#[test]
fn повторное_объявление() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1
    num:x = 2
}
"#,
    );
    assert!(error.contains("уже объявлена"), "{}", error);
}

#[test]
fn неизвестная_функция() {
    let error = compile_error(
        r#"
fc main() -> void {
    print(nope(1))
}
"#,
    );
    assert!(error.contains("Неизвестная функция: nope"), "{}", error);
}

#[test]
fn неверное_число_аргументов() {
    let error = compile_error(
        r#"
fc add(num:a, num:b) -> num {
    return a + b
}

fc main() -> void {
    num:x = add(1)
}
"#,
    );
    assert!(error.contains("ждёт 2 аргументов"), "{}", error);
}

#[test]
fn неверный_тип_аргумента() {
    let error = compile_error(
        r#"
fc add(num:a, num:b) -> num {
    return a + b
}

fc main() -> void {
    num:x = add(1, "два")
}
"#,
    );
    assert!(error.contains("Expected: num"), "{}", error);
}

#[test]
fn нет_точки_входа() {
    let error = compile_error(
        r#"
fc helper() -> void {
    print("нет main")
}
"#,
    );
    assert!(error.contains("нет точки входа"), "{}", error);
}

#[test]
fn main_должна_возвращать_void() {
    let error = compile_error(
        r#"
fc main() -> num {
    return 0
}
"#,
    );
    assert!(error.contains("main должна возвращать void"), "{}", error);
}

#[test]
fn функция_без_возврата_значения() {
    let error = compile_error(
        r#"
fc value() -> num {
    num:x = 1
}

fc main() -> void {
    print(value())
}
"#,
    );
    assert!(error.contains("не возвращает значение"), "{}", error);
}

#[test]
fn неверный_тип_возврата() {
    let error = compile_error(
        r#"
fc value() -> num {
    return "строка"
}

fc main() -> void {
    print(value())
}
"#,
    );
    assert!(error.contains("Expected: num"), "{}", error);
}

#[test]
fn индексация_только_указателя() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1
    num:y = x[0]
}
"#,
    );
    assert!(error.contains("Индексировать можно ptr, list и dict"), "{}", error);
}

#[test]
fn free_только_для_указателя() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1
    free x
}
"#,
    );
    assert!(error.contains("free работает только с указателями"), "{}", error);
}

#[test]
fn in_только_при_объявлении() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = in + 1
}
"#,
    );
    assert!(error.contains("in можно использовать только"), "{}", error);
}

#[test]
fn код_вне_функции_запрещён() {
    let error = compile_error(
        r#"
num:x = 1
fc main() -> void {
    print(x)
}
"#,
    );
    assert!(error.contains("только объявления функций"), "{}", error);
}

#[test]
fn fn_не_используется() {
    let error = compile_error(
        r#"
fn main() {
    print("привет")
}
"#,
    );
    assert!(error.contains("fn в KOR не используется"), "{}", error);
}

// --- исполнение ------------------------------------------------------------

#[test]
fn печатает_значения() {
    let (stdout, _, code) = run(
        r#"
fc main() -> void {
    num:n = 42
    float:f = 2.5
    bool:b = true
    str:s = "строка"
    print(n)
    print(f)
    print(b)
    print(s)
}
"#,
        "",
    );
    assert_eq!(code, 0);
    assert_eq!(stdout, "42\n2.5\ntrue\nстрока\n");
}

#[test]
fn арифметика_и_деление() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:a = 20
    num:b = 5
    print(a + b)
    print(a - b)
    print(a * b)
    print(a / b)
    print(a div b)
    print(a % b)
}
"#,
        "",
    );
    assert_eq!(stdout, "25\n15\n100\n4\n4\n0\n");
}

#[test]
fn строгие_сравнения() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:a = 3
    num:b = 7
    if a < b { print("lt") }
    if a > b { print("gt") }
    if a <= b { print("le") }
    if a >= b { print("ge") }
    num:i = 0
    while i < 3 {
        i = i + 1
    }
    print(i)
}
"#,
        "",
    );
    assert_eq!(stdout, "lt\nle\n3\n");
}

#[test]
fn условия_и_elif() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:score = 85
    if score >= 90 {
        print("отлично")
    } elif score >= 70 {
        print("хорошо")
    } elif score >= 50 {
        print("удовлетворительно")
    } else {
        print("неудовлетворительно")
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "хорошо\n");
}

#[test]
fn цикл_while() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:i = 1
    while i <= 5 {
        print(i)
        i = i + 1
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "1\n2\n3\n4\n5\n");
}

#[test]
fn функции_и_рекурсия() {
    let (stdout, _, _) = run(
        r#"
fc factorial(num:n) -> num {
    if n <= 1 {
        return 1
    }
    return n * factorial(n - 1)
}

fc main() -> void {
    print(factorial(10))
}
"#,
        "",
    );
    assert_eq!(stdout, "3628800\n");
}

#[test]
fn строки_склеиваются() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    str:name = "KOR"
    print("Привет, " + name + "!")
    print("Сумма: " + to_str(20 + 22))
}
"#,
        "",
    );
    assert_eq!(stdout, "Привет, KOR!\nСумма: 42\n");
}

#[test]
fn ввод_с_клавиатуры() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:a = in
    num:b = in
    print(a + b)
}
"#,
        "20\n22\n",
    );
    assert_eq!(stdout, "42\n");
}

#[test]
fn ввод_строки() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    str:name = in
    print("Привет, " + name)
}
"#,
        "Мир\n",
    );
    assert_eq!(stdout, "Привет, Мир\n");
}

#[test]
fn ввод_с_меткой_порядка_байтов() {
    // Ввод может начаться с UTF-8 BOM: его надо молча убрать, иначе число
    // не распарсится. Так пишет, например, PowerShell в поток stdin.
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:a = in
    print(a)
}
"#,
        "\u{feff}42\n",
    );
    assert_eq!(stdout, "42\n");
    assert_eq!(stderr, "");
    assert_eq!(code, 0);
}

#[test]
fn ручная_память() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(16)
    data[0] = 25
    data[1] = 50
    print(data[0])
    print(data[1])
    free data
}
"#,
        "",
    );
    assert_eq!(code, 0);
    assert_eq!(stdout, "25\n50\n");
    assert!(stderr.is_empty(), "{}", stderr);
}

#[test]
fn размер_блока_в_килобайтах() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr:buffer = alloc(4 KB)
    buffer[0] = 7
    print(buffer[0])
    free buffer
}
"#,
        "",
    );
    assert_eq!(stdout, "7\n");
}

#[test]
fn использование_освобождённой_памяти_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(16)
    free data
    num:x = data[0]
    print(x)
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("Use of freed memory"), "{}", stderr);
}

#[test]
fn двойное_освобождение_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(16)
    free data
    free data
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("already been freed"), "{}", stderr);
}

#[test]
fn утечка_памяти_предупреждение() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(128)
    print("готово")
}
"#,
        "",
    );
    assert_eq!(code, 0);
    assert_eq!(stdout, "готово\n");
    assert!(stderr.contains("was not freed"), "{}", stderr);
}

#[test]
fn деление_на_ноль_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    num:a = 10
    num:b = 0
    num:c = a div b
    print(c)
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("Division by zero"), "{}", stderr);
}

#[test]
fn выход_за_границы_блока() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(4)
    num:x = data[10]
    print(x)
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("out of the memory block bounds"), "{}", stderr);
}

#[test]
fn неверный_ввод_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    num:a = in
    print(a)
}
"#,
        "не число\n",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("Expected: num"), "{}", stderr);
}

// --- примеры из репозитория ------------------------------------------------

#[test]
fn примеры_компилируются() {
    for name in [
        "hello.kor",
        "calculator.kor",
        "age_check.kor",
        "functions.kor",
        "memory.kor",
        "structs.kor",
        "syntax.kor",
    ] {
        let source = example(name);
        compile_ok(&source);
    }
}

#[test]
fn пример_трансформера_вперёд() {
    let source = example("transformer_forward.kor");
    let tensor = stdlib("tensor.kor");
    let transformer = stdlib("transformer.kor");
    let random = stdlib("random.kor");
    let fmt = stdlib("fmt.kor");
    let (stdout, stderr, code) = run_project(
        &[
            ("main.kor", source.as_str()),
            ("lib/tensor.kor", tensor.as_str()),
            ("lib/transformer.kor", transformer.as_str()),
            ("lib/random.kor", random.as_str()),
            ("lib/fmt.kor", fmt.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout.matches("true").count(), 8, "{}", stdout);
    assert!(stdout.contains("tokens=4 dim=4 heads=2"), "{}", stdout);
}

#[test]
fn пример_нейросети_учится() {
    let source = example("nn_and.kor");
    let tensor = stdlib("tensor.kor");
    let nn = stdlib("nn.kor");
    let (stdout, stderr, code) = run_project(
        &[
            ("main.kor", source.as_str()),
            ("lib/tensor.kor", tensor.as_str()),
            ("lib/nn.kor", nn.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert!(stdout.contains("accuracy = 1"), "{}", stdout);
    assert!(stdout.contains("true"), "{}", stdout);
}

#[test]
fn пример_тензоров_учится() {
    let source = example("tensor_demo.kor");
    let tensor = stdlib("tensor.kor");
    let fmt = stdlib("fmt.kor");
    let (stdout, stderr, code) = run_project(
        &[
            ("main.kor", source.as_str()),
            ("lib/tensor.kor", tensor.as_str()),
            ("lib/fmt.kor", fmt.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert!(stdout.contains("w = 2"), "{}", stdout);
    assert!(stdout.contains("b = 1"), "{}", stdout);
    assert!(stdout.contains("0.5"), "{}", stdout);
    assert!(stdout.contains("tensor: 6"), "{}", stdout);
}

#[test]
fn пример_калькулятора_считает() {
    let source = example("calculator.kor");
    let (stdout, _, _) = run(&source, "20\n22\n");
    assert!(stdout.contains("42"), "{}", stdout);
    assert!(stdout.contains("-2"), "{}", stdout);
    assert!(stdout.contains("440"), "{}", stdout);
}

// --- структуры ------------------------------------------------------------

#[test]
fn структуры_конструктор_и_чтение_полей() {
    let (stdout, _, _) = run(
        r#"
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1, 2)
    print(p.x)
    print(p.y)
    print(p.x + p.y)
}
"#,
        "",
    );
    assert_eq!(stdout, "1\n2\n3\n");
}

#[test]
fn структуры_запись_поля_и_арифметика() {
    let (stdout, _, _) = run(
        r#"
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1, 2)
    p.x = 5
    p.y = p.y * 10
    print(p.x + p.y)
    p.x = p.x + p.y
    print(p.x)
}
"#,
        "",
    );
    assert_eq!(stdout, "25\n25\n");
}

#[test]
fn структура_неизвестное_поле() {
    let error = compile_error(
        r#"
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1, 2)
    print(p.z)
}
"#,
    );
    assert!(error.contains("У структуры Point нет поля z"), "{}", error);
    assert!(error.contains("Expected: одно из полей: x, y"), "{}", error);
    assert!(error.contains("Received: z"), "{}", error);
    assert!(error.contains("Variable: z"), "{}", error);
    assert!(error.contains("Ошибка типов"), "{}", error);
}

#[test]
fn структура_неверное_число_аргументов() {
    let error = compile_error(
        r#"
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1)
    print(p.x)
}
"#,
    );
    assert!(error.contains("Структура Point ждёт 2 аргументов"), "{}", error);
    assert!(error.contains("Expected: 2 аргументов"), "{}", error);
    assert!(error.contains("Received: 1 аргументов"), "{}", error);
}

#[test]
fn структура_неверный_тип_аргумента() {
    let error = compile_error(
        r#"
struct Point {
    num:x
    num:y
}

fc main() -> void {
    Point:p = Point(1, true)
    print(p.x)
}
"#,
    );
    assert!(error.contains("Поле y структуры Point имеет тип num"), "{}", error);
    assert!(error.contains("Expected: num"), "{}", error);
    assert!(error.contains("Received: bool"), "{}", error);
}

#[test]
fn структура_поле_неподдерживаемого_типа() {
    let error = compile_error(
        r#"
struct User {
    str:name
}

fc main() -> void {
    print(1)
}
"#,
    );
    assert!(error.contains("Поле структуры User не может иметь тип str"), "{}", error);
    assert!(error.contains("Expected: num | float | bool"), "{}", error);
    assert!(error.contains("Ошибка типов"), "{}", error);
}

#[test]
fn структура_неизвестная_структура() {
    let error = compile_error(
        r#"
fc main() -> void {
    Point:p = Point(1, 2)
    print(p.x)
}
"#,
    );
    assert!(error.contains("Неизвестный тип Point"), "{}", error);
    assert!(error.contains("объявленная структура"), "{}", error);
}

#[test]
fn структура_поле_только_у_структуры() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:n = 1
    print(n.x)
}
"#,
    );
    assert!(error.contains("У переменной n тип num, а не структура"), "{}", error);
    assert!(error.contains("Expected: переменная типа структуры"), "{}", error);
}

#[test]
fn структуры_передаются_и_возвращаются_но_не_сравниваются() {
    let (stdout, stderr, code) = run(
        r#"
struct Point {
    num:x
    num:y
}

fc sum(Point:p) -> num {
    return p.x + p.y
}

fc make(num:a, num:b) -> Point {
    return Point(a, b)
}

fc main() -> void {
    Point:p = make(2, 3)
    print(sum(p))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "5\n", "{}", stderr);

    let compared = compile_error(
        r#"
struct Point {
    num:x
}

fc main() -> void {
    Point:p = Point(1)
    Point:q = Point(1)
    print(p == q)
}
"#,
    );
    assert!(compared.contains("Нельзя сравнить Point и Point"), "{}", compared);
    assert!(compared.contains("Структуры не сравниваются"), "{}", compared);

    let in_list = compile_error(
        r#"
struct Point {
    num:x
}

fc main() -> void {
    list<Point>:items = list<Point>()
}
"#,
    );
    assert!(in_list.contains("Элементом list может быть только"), "{}", in_list);

    let in_dict = compile_error(
        r#"
struct Point {
    num:x
}

fc main() -> void {
    dict<str, Point>:items = dict<str, Point>()
}
"#,
    );
    assert!(in_dict.contains("Значением словаря может быть только"), "{}", in_dict);
}

#[test]
fn пример_структур_работает() {
    let source = example("structs.kor");
    let (stdout, _, _) = run(&source, "");
    assert_eq!(stdout, "1\n2\n3\n7\n42\n9.5\ntrue\n43\n");
}

// --- контейнеры: list ----------------------------------------------------

#[test]
fn список_основные_операции() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>()
    items.append(1)
    items.append(2)
    items.append(3)
    print(items)
    print(items.len())
    print(items[1])
    items[1] = 20
    items.insert(0, 0)
    print(items)
    items.remove(1)
    print(items)
    print(items.pop())
    print(items)
}
"#,
        "",
    );
    assert_eq!(stdout, "[1, 2, 3]\n3\n2\n[0, 1, 20, 3]\n[0, 20, 3]\n3\n[0, 20]\n");
}

#[test]
fn список_очистка() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>()
    items.append(1)
    items.append(2)
    items.clear()
    print(items.len())
    print(items)
}
"#,
        "",
    );
    assert_eq!(stdout, "0\n[]\n");
}

#[test]
fn список_строк_и_цикл_for() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<str>:names = list<str>()
    names.append("Аня")
    names.append("Борис")

    for name in names {
        print("Привет, " + name)
    }

    print(names.len())
}
"#,
        "",
    );
    assert_eq!(stdout, "Привет, Аня\nПривет, Борис\n2\n");
}

#[test]
fn список_float() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<float>:values = list<float>()
    values.append(1.5)
    values.append(2)
    print(values)
    num:total = 0
    for value in values {
        total = total + 1
    }
    print(total)
}
"#,
        "",
    );
    assert_eq!(stdout, "[1.5, 2.0]\n2\n");
}

#[test]
fn индекс_за_границей_списка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>()
    items.append(1)
    print(items[5])
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("List index is out of bounds"), "{}", stderr);
}

#[test]
fn список_заполняется_значением_от_счётчика() {
    // `v.append(i % 7)` — на каждой итерации своё значение: заполнять список
    // одним значением нельзя.
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:v = list<num>()
    num:i = 0
    while i < 10 {
        v.append(i % 7)
        i += 1
    }
    num:total = 0
    i = 0
    while i < 10 {
        total += v[i]
        i += 1
    }
    print(total)
}
"#,
        "",
    );
    assert_eq!(stdout, "24\n");
}

#[test]
fn список_меняется_под_другим_именем() {
    // Второе имя того же списка: чтение через одно имя не должно
    // пользоваться устаревшей длиной, пока другое имя дописывает элементы.
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:a = list<num>()
    a.append(10)
    list<num>:b = a
    num:i = 0
    while i < 3 {
        num:seen = a[i]
        b.append(i)
        i += 1
    }
    print(len(a))
    print(a[3])
}
"#,
        "",
    );
    assert_eq!(stdout, "4\n2\n");
}

// --- контейнеры: dict ----------------------------------------------------

#[test]
fn словарь_основные_операции() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    dict<str, num>:ages = dict<str, num>()
    ages.set("Аня", 19)
    ages.set("Борис", 22)
    ages["Вера"] = 25

    print(ages.len())
    print(ages.get("Аня"))
    print(ages["Борис"])
    print(ages.has("Вера"))

    ages.remove("Борис")
    print(ages.len())
    print(ages.has("Борис"))
}
"#,
        "",
    );
    assert_eq!(stdout, "3\n19\n22\ntrue\n2\nfalse\n");
}

#[test]
fn словарь_ключи_в_цикле() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    dict<str, num>:prices = dict<str, num>()
    prices.set("хлеб", 40)
    prices.set("молоко", 70)

    num:sum = 0
    for name in prices.keys() {
        sum = sum + prices.get(name)
    }

    print(sum)
    print(prices.keys().len())
}
"#,
        "",
    );
    assert_eq!(stdout, "110\n2\n");
}

#[test]
fn отсутствующий_ключ_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    dict<str, num>:d = dict<str, num>()
    print(d.get("нет"))
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("Key not found in the dictionary"), "{}", stderr);
}

// --- контейнеры: диагностика --------------------------------------------

#[test]
fn словарь_требует_тип_ключа_и_значения() {
    let error = compile_error(
        r#"
fc main() -> void {
    dict<num>:d = dict<num>()
}
"#,
    );
    assert!(error.contains("Ключом словаря может быть только str"), "{}", error);
}

#[test]
fn конструктор_списка_в_угловых_скобках() {
    let error = compile_error(
        r#"
fc main() -> void {
    list<num>:xs = list(num)
}
"#,
    );
    assert!(error.contains("угловых скобках"), "{}", error);
}

#[test]
fn неизвестный_метод() {
    let error = compile_error(
        r#"
fc main() -> void {
    list<num>:xs = list<num>()
    xs.sum()
}
"#,
    );
    assert!(error.contains("нет метода sum"), "{}", error);
}

#[test]
fn for_только_по_списку() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1
    for i in x {
        print(i)
    }
}
"#,
    );
    assert!(error.contains("for умеет обходить list"), "{}", error);
}

#[test]
fn элемент_списка_проверяется_по_типу() {
    let error = compile_error(
        r#"
fc main() -> void {
    list<num>:xs = list<num>()
    xs.append("текст")
}
"#,
    );
    assert!(error.contains("ждёт num"), "{}", error);
}

// --- const и литералы ----------------------------------------------------

#[test]
fn константу_нельзя_менять() {
    let error = compile_error(
        r#"
fc main() -> void {
    const num:pi = 3
    pi = 4
}
"#,
    );
    assert!(error.contains("объявлена как const"), "{}", error);
}

#[test]
fn const_можно_читать() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    const num:answer = 42
    print(answer + 1)
}
"#,
        "",
    );
    assert_eq!(stdout, "43\n");
}

#[test]
fn целый_литерал_подходит_для_float() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    float:x = 1
    print(x)
    float:y = 2.5
    print(y)
}
"#,
        "",
    );
    assert_eq!(stdout, "1.0\n2.5\n");
}

#[test]
fn float_переменная_в_num_не_присваивается() {
    let error = compile_error(
        r#"
fc main() -> void {
    float:f = 1.5
    num:n = f
}
"#,
    );
    assert!(error.contains("нельзя присвоить"), "{}", error);
}

#[test]
fn деление_целых_даёт_целое() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    print(7 / 2)
    print(7.0 / 2.0)
    print(7 div 2)
}
"#,
        "",
    );
    assert_eq!(stdout, "3\n3.5\n3\n");
}
#[test]
fn длина_строки_и_контейнеров() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    str:text = "Привет"
    print(len(text))

    list<num>:xs = list<num>()
    xs.append(1)
    xs.append(2)
    print(len(xs))

    dict<str, num>:d = dict<str, num>()
    d.set("a", 1)
    print(len(d))
}
"#,
        "",
    );
    assert_eq!(stdout, "12\n2\n1\n");
}
// --- импорт add: ---------------------------------------------------------

/// Создаёт проект из нескольких файлов во временном каталоге.
fn write_project(files: &[(&str, &str)], main: &str) -> std::path::PathBuf {
    static COUNTER: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    let unique = COUNTER.fetch_add(1, std::sync::atomic::Ordering::SeqCst);
    let directory = std::env::temp_dir().join(format!(
        "kor_proj_{}_{}",
        std::process::id(),
        unique
    ));
    fs::create_dir_all(&directory).expect("не удалось создать временный каталог");
    for (name, source) in files {
        let path = directory.join(name);
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent).expect("не удалось создать каталог модуля");
        }
        let text = if *name == main {
            with_mem_level(source)
        } else {
            source.to_string()
        };
        fs::write(&path, text).expect("не удалось записать файл проекта");
    }
    directory
}

/// Собирает и запускает проект с импортами.
fn run_project(files: &[(&str, &str)], main: &str, input: &str) -> (String, String, i32) {
    if driver::find_toolchain().is_none() {
        panic!("Не найден clang — тесты исполнения невозможны");
    }
    let directory = write_project(files, main);
    let main_path = directory.join(main);
    let ir = compile_file(&main_path, Target::host())
        .unwrap_or_else(|error| panic!("Ожидалась успешная компиляция:\n{}", error.render()));
    let ir_path = directory.join("test.ll");
    let exe_path = directory.join("test.exe");
    fs::write(&ir_path, ir).expect("не удалось записать .ll");
    driver::link_executable(&ir_path, &exe_path, false).expect("не удалось собрать программу");
    let result = driver::run_executable_with_input(&exe_path, input).expect("не удалось запустить");
    let _ = fs::remove_dir_all(&directory);
    let (stdout, stderr, code) = result;
    (
        stdout.replace("\r\n", "\n"),
        stderr.replace("\r\n", "\n"),
        code,
    )
}

/// Компилирует проект и возвращает текст ошибки.
fn compile_project_error(files: &[(&str, &str)], main: &str) -> String {
    let directory = write_project(files, main);
    let main_path = directory.join(main);
    let result = compile_file(&main_path, Target::host());
    let _ = fs::remove_dir_all(&directory);
    match result {
        Ok(_) => panic!("Ожидалась ошибка компиляции"),
        Err(error) => error.render(),
    }
}

#[test]
fn импорт_подключает_функции() {
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: \"lib/math.kor\"\n\nfc main() -> void {\n    print(double_it(21))\n}\n",
            ),
            (
                "lib/math.kor",
                "fc double_it(num:x) -> num {\n    return x * 2\n}\n",
            ),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "42\n");
}

#[test]
fn импорт_короткой_формой() {
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: helper\n\nfc main() -> void {\n    print(greet())\n}\n",
            ),
            (
                "helper.kor",
                "fc greet() -> str {\n    return \"привет\"\n}\n",
            ),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "привет\n");
}

#[test]
fn импорт_цепочкой() {
    let (stdout, _, _) = run_project(
        &[
            ("main.kor", "add: a\n\nfc main() -> void {\n    print(three())\n}\n"),
            ("a.kor", "add: b\n\nfc two() -> num {\n    return 2\n}\n"),
            (
                "b.kor",
                "fc one() -> num {\n    return 1\n}\n\nfc three() -> num {\n    return 2 + 1\n}\n",
            ),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "3\n");
}

#[test]
fn импорт_повторная_функция_ошибка() {
    let error = compile_project_error(
        &[
            ("main.kor", "add: lib.kor\n\nfc main() -> void {\n    print(x())\n}\n"),
            ("lib.kor", "fc x() -> num {\n    return 1\n}\n\nfc x() -> num {\n    return 2\n}\n"),
        ],
        "main.kor",
    );
    assert!(error.contains("уже объявлена"), "{}", error);
}

#[test]
fn импорт_цикл_ошибка() {
    let error = compile_project_error(
        &[
            ("main.kor", "add: a.kor\n\nfc main() -> void {\n    print(1)\n}\n"),
            ("a.kor", "add: b.kor\n\nfc a() -> num {\n    return 1\n}\n"),
            ("b.kor", "add: a.kor\n\nfc b() -> num {\n    return 2\n}\n"),
        ],
        "main.kor",
    );
    assert!(error.contains("Циклический импорт"), "{}", error);
}

#[test]
fn импорт_нет_файла() {
    let error = compile_project_error(
        &[
            ("main.kor", "add: \"lib/none.kor\"\n\nfc main() -> void {\n    print(1)\n}\n"),
        ],
        "main.kor",
    );
    assert!(error.contains("Не найден файл импорта"), "{}", error);
}

#[test]
fn ввод_отрицательных_чисел() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    num:x = in\n    num:y = in\n    print(x + y)\n}\n",
        "-3\n-4\n",
    );
    assert_eq!(stdout, "-7\n");
}

#[test]
fn пример_сортировки_работает() {
    let main = example("sorted_input.kor");
    let io = stdlib("io.kor");
    let (stdout, _, _) = run_project(
        &[("main.kor", main.as_str()), ("lib/io.kor", io.as_str())],
        "main.kor",
        "9\n2\n5\n\n",
    );
    assert!(stdout.contains("Введено:\n[9, 2, 5]\n"), "{}", stdout);
    assert!(stdout.contains("По возрастанию:\n[2, 5, 9]\n"), "{}", stdout);
    assert!(stdout.contains("Минимум: 2"), "{}", stdout);
    assert!(stdout.contains("Максимум: 9"), "{}", stdout);
}

// --- встроенная сортировка ----------------------------------------------

#[test]
fn встроенная_сортировка_чисел() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>()
    items.append(5)
    items.append(-2)
    items.append(10)
    items.append(0)
    items.append(-7)

    sort(items)
    print(items)
}
"#,
        "",
    );
    assert_eq!(stdout, "[-7, -2, 0, 5, 10]\n");
}

#[test]
fn сортировка_float_и_строк() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<float>:values = list<float>()
    values.append(2.5)
    values.append(-1.5)
    values.append(0)

    sort(values)
    print(values)

    list<str>:names = list<str>()
    names.append("б")
    names.append("а")
    names.append("в")

    sort(names)
    print(names)
}
"#,
        "",
    );
    assert_eq!(stdout, "[-1.5, 0.0, 2.5]\n[а, б, в]\n");
}

#[test]
fn сортировка_пустого_списка() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>()
    sort(items)
    print(items)
    print(items.len())
}
"#,
        "",
    );
    assert_eq!(stdout, "[]\n0\n");
}

#[test]
fn сортировка_не_списка_ошибка() {
    let error = compile_error(
        r#"
fc main() -> void {
    num:x = 1
    sort(x)
}
"#,
    );
    assert!(error.contains("sort сортирует список"), "{}", error);
}

#[test]
fn встроенные_имена_нельзя_занять() {
    let error = compile_error(
        r#"
fc sort(list<num>:items) -> void {
}

fc main() -> void {
    print(1)
}
"#,
    );
    assert!(error.contains("занято встроенной функцией"), "{}", error);
}
// --- стандартная библиотека lib/ -----------------------------------------

#[test]
fn библиотека_math() {
    let math = stdlib("math.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: math\n\nfc main() -> void {\n    print(gcd(48, 18))\n    print(pow_int(2, 10))\n    print(clamp(15, 0, 10))\n    print(abs(-7))\n    print(min(3, 9))\n    print(max(3, 9))\n}\n",
            ),
            ("lib/math.kor", math.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "6\n1024\n10\n7\n3\n9\n");
}

#[test]
fn библиотека_sort() {
    let sort = stdlib("sort.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: sort\n\nfc main() -> void {\n    list<num>:xs = list<num>()\n    xs.append(3)\n    xs.append(10)\n    xs.append(1)\n    sort_desc(xs)\n    print(xs)\n    print(is_sorted(xs))\n    sort(xs)\n    print(is_sorted(xs))\n}\n",
            ),
            ("lib/sort.kor", sort.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "[10, 3, 1]\nfalse\ntrue\n");
}

#[test]
fn строки_склеиваются_в_цикле() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    str:w = ""
    num:i = 0
    while i < 3 {
        w = w + "x" + "y"
        i += 1
    }
    print(w)

    str:r = ""
    str:text = "a-b-c"
    num:at = 0
    num:found = str_find(text, "-")
    while found >= 0 {
        r = r + str_slice(text, at, found) + "+"
        at = found + 1
        found = str_find_from(text, "-", at)
    }
    print(r + str_slice(text, at, len(text)))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "xyxyxy\na+b+c\n", "{}", stderr);
}

#[test]
fn постоянные_выражения_сворачиваются() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:a = 2 + 3 * 4
    print(a)
    print((1 + 2) * (3 + 4))
    print(-5 + 2)
    print(7 / 2)
    if true {
        print("yes")
    } else {
        print("no")
    }
    if false {
        print("bad")
    } elif 1 < 2 {
        print("ok")
    }
    while false {
        print("never")
    }
    42
    print(a == 14 and 3 >= 3)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "14\n21\n-3\n3\nyes\nok\ntrue\n", "{}", stderr);
}

#[test]
fn сравнения_дробных() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    print(1.5 < 2.5)
    print(2.5 <= 2.5)
    print(3.0 > 1.0)
    print(2.0 >= 2.5)
    print(1.5 == 1.5)
    print(1.5 != 2.5)
    print(1 < 2.5)
    print(2.5 > 2)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "true\ntrue\ntrue\nfalse\ntrue\ntrue\ntrue\ntrue\n",
        "{}", stderr
    );
}

#[test]
fn библиотека_strings() {
    let strings = stdlib("strings.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: strings\n\nfc main() -> void {\n    print(starts_with(\"kor\", \"ko\"))\n    print(ends_with(\"kor\", \"or\"))\n    print(contains(\"hello world\", \"lo w\"))\n    print(index_of(\"abcabc\", \"bc\"))\n    print(index_of(\"abc\", \"zz\"))\n    print(count_of(\"abab\", \"ab\"))\n    print(replace_all(\"a-b-c\", \"-\", \"+\"))\n    print(\"[\" + trim(\"  hi \\t\") + \"]\")\n    print(pad_left(\"7\", 3, \"0\"))\n    print(pad_right(\"7\", 3, \".\"))\n    print(reverse(\"abc\"))\n    print(substr(\"abcdef\", 2, 3))\n    print(is_digit_text(\"123\"))\n    print(is_number(\"-42\"))\n    print(\"[\" + char_at(\"abc\", 9) + \"]\")\n    print(lines(\"a\\nb\"))\n}\n",
            ),
            ("lib/strings.kor", strings.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(
        stdout,
        "true\ntrue\ntrue\n1\n-1\n2\na+b+c\n[hi]\n007\n7..\ncba\ncde\ntrue\ntrue\n[]\n[a, b]\n"
    );
}

#[test]
fn библиотека_collections() {
    let collections = stdlib("collections.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: collections\n\nfc main() -> void {\n    list<num>:xs = list<num>()\n    xs.append(3)\n    xs.append(1)\n    xs.append(3)\n    xs.append(7)\n    print(sum(xs))\n    print(product(xs))\n    print(min_of(xs))\n    print(max_of(xs))\n    print(average(xs))\n    print(contains_num(xs, 3))\n    print(index_of_num(xs, 7))\n    print(count_num(xs, 3))\n    print(unique_num(xs))\n    reverse_nums(xs)\n    print(xs)\n    print(range_list(5))\n    print(fill_list(2, 9))\n    print(copy_nums(xs))\n}\n",
            ),
            ("lib/collections.kor", collections.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(
        stdout,
        "14\n63\n1\n7\n3.5\ntrue\n3\n2\n[3, 1, 7]\n[7, 3, 1, 3]\n[0, 1, 2, 3, 4]\n[9, 9]\n[7, 3, 1, 3]\n"
    );
}

#[test]
fn библиотека_random() {
    let random = stdlib("random.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: random\nadd: collections\n\nfc main() -> void {\n    list<num>:rng = rng_new(42)\n    list<num>:rng2 = rng_new(42)\n    print(rand_int(rng, 1, 6) == rand_int(rng2, 1, 6))\n    print(rand_int(rng, 5, 5))\n    num:value = rand_int(rng, 1, 10)\n    print(value >= 1 and value <= 10)\n    list<num>:deck = range_list(10)\n    shuffle(deck, rng)\n    sort(deck)\n    print(deck)\n    print(rand_bool(rng) or true)\n    print(to_float(0) <= rand_unit(rng))\n}\n",
            ),
            ("lib/random.kor", random.as_str()),
            ("lib/collections.kor", stdlib("collections.kor").as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "true\n5\ntrue\n[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]\ntrue\ntrue\n");
}

#[test]
fn библиотека_paths() {
    let paths = stdlib("paths.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: paths\n\nfc main() -> void {\n    print(path_join(\"lib\", \"math.kor\"))\n    print(path_join(\"lib/\", \"math.kor\"))\n    print(path_base(\"C:\\\\tmp\\\\a.txt\"))\n    print(path_dir(\"C:\\\\tmp\\\\a.txt\"))\n    print(path_ext(\"a.tar.gz\"))\n    print(path_stem(\"a.tar.gz\"))\n    print(path_is_absolute(\"/x\"))\n    print(path_is_absolute(\"x/y\"))\n    print(path_with_ext(\"a.txt\", \"md\"))\n}\n",
            ),
            ("lib/paths.kor", paths.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(
        stdout,
        "lib/math.kor\nlib/math.kor\na.txt\nC:\\tmp\ngz\na.tar\ntrue\nfalse\na.md\n"
    );
}

#[test]
fn библиотека_fmt() {
    let fmt = stdlib("fmt.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: fmt\n\nfc main() -> void {\n    print(\"[\" + pad_int(7, 3) + \"]\")\n    print(pad_zero(-7, 4))\n    print(pad_zero(42, 4))\n    print(human_bytes(512))\n    print(human_bytes(1536))\n    print(duration_ms(340))\n    print(duration_ms(1250))\n    print(percent(1, 4))\n    print(ratio(1, 2))\n}\n",
            ),
            ("lib/fmt.kor", fmt.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(
        stdout,
        "[  7]\n-007\n0042\n512 B\n1.5 KB\n340 ms\n1.2 s\n25.0%\n0.5\n"
    );
}

#[test]
fn запас_памяти_списка() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<num>:items = list<num>(2)
    items.append(1)
    items.append(2)
    items.append(3)
    items.append(4)
    print(items)
    print(items.len())

    list<num>:empty = list<num>(0)
    print(empty.len())
}
"#,
        "",
    );
    assert_eq!(stdout, "[1, 2, 3, 4]\n4\n0\n");
}

#[test]
fn запас_памяти_целым_числом() {
    let error = compile_error(
        r#"
fc main() -> void {
    list<num>:items = list<num>("много")
}
"#,
    );
    assert!(error.contains("Запас памяти списка"), "{}", error);
}
// --- ввод в цикле и преобразования --------------------------------------

#[test]
fn in_можно_в_присваивании() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:value = 1
    value = in
    print(value + 1)
}
"#,
        "41\n",
    );
    assert_eq!(stdout, "42\n");
}

#[test]
fn числа_вводятся_по_одному() {
    let io = stdlib("io.kor");
    let (stdout, _, _) = run_project(
        &[
            (
                "main.kor",
                "add: io\n\nfc main() -> void {\n    list<num>:numbers = read_numbers()\n    sort(numbers)\n    print(numbers)\n}\n",
            ),
            ("lib/io.kor", io.as_str()),
        ],
        "main.kor",
        "7\n-2\n15\n0\n3\n\n",
    );
    assert!(stdout.contains("[-2, 0, 3, 7, 15]\n"), "{}", stdout);
}

#[test]
fn преобразование_строки_в_число() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    print(to_num("42") + 1)
    print(to_float("2.5") + 0.5)
}
"#,
        "",
    );
    assert_eq!(stdout, "43\n3.0\n");
}

#[test]
fn плохое_число_ошибка() {
    let (_, stderr, code) = run(
        r#"
fc main() -> void {
    print(to_num("сорок два"))
}
"#,
        "",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("Expected: num"), "{}", stderr);
}
// --- кодировка -----------------------------------------------------------

#[test]
fn директива_кодировки() {
    let (stdout, _, _) = run(
        "set_encoding := utf-8\n\nfc main() -> void {\n    print(\"ok\")\n}\n",
        "",
    );
    assert_eq!(stdout, "ok\n");
}

#[test]
fn кодировка_в_кавычках() {
    let (stdout, _, _) = run(
        "set_encoding := \"utf-8\"\n\nfc main() -> void {\n    print(\"ok\")\n}\n",
        "",
    );
    assert_eq!(stdout, "ok\n");
}

#[test]
fn неподдерживаемая_кодировка_ошибка() {
    let error = compile_error(
        "set_encoding := cp1251\n\nfc main() -> void {\n    print(1)\n}\n",
    );
    assert!(error.contains("не поддерживается"), "{}", error);
}

#[test]
fn файл_не_в_utf8_ошибка() {
    let directory = std::env::temp_dir().join(format!(
        "kor_enc_{}",
        std::process::id()
    ));
    fs::create_dir_all(&directory).expect("не удалось создать каталог");
    let path = directory.join("bad.kor");
    // 0xFF недопустим в UTF-8.
    fs::write(&path, [0x66, 0x63, 0x20, 0xFF, 0x0A]).expect("не удалось записать файл");
    let result = compile_file(&path, Target::host());
    let _ = fs::remove_dir_all(&directory);
    let error = match result {
        Ok(_) => panic!("Ожидалась ошибка кодировки"),
        Err(error) => error.render(),
    };
    assert!(error.contains("не в кодировке UTF-8"), "{}", error);
}
// --- циклы: break, continue, диапазон ------------------------------------

#[test]
fn break_и_continue_в_while() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:i = 0
    while i < 10 {
        i = i + 1
        if i == 3 {
            continue
        }
        if i == 6 {
            break
        }
        print(i)
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "1\n2\n4\n5\n");
}

#[test]
fn break_и_continue_в_списке() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    list<str>:names = list<str>()
    names.append("a")
    names.append("b")
    names.append("c")

    for name in names {
        if name == "b" {
            continue
        }
        if name == "c" {
            break
        }
        print(name)
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "a\n");
}

#[test]
fn диапазон_for() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    for i in 0..3 {
        print(i)
    }

    for i in 5..5 {
        print(i)
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "0\n1\n2\n");
}

#[test]
fn диапазон_с_continue() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    num:sum = 0
    for i in 1..11 {
        if i % 2 == 1 {
            continue
        }
        sum = sum + i
    }
    print(sum)
}
"#,
        "",
    );
    assert_eq!(stdout, "30\n");
}

#[test]
fn вложенные_циклы_break_внутренний() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    for i in 0..2 {
        for j in 0..3 {
            if j == 1 {
                break
            }
            print(to_str(i) + to_str(j))
        }
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "00\n10\n");
}

#[test]
fn break_вне_цикла_ошибка() {
    let error = compile_error(
        r#"
fc main() -> void {
    break
}
"#,
    );
    assert!(error.contains("break вне цикла"), "{}", error);
}

#[test]
fn continue_вне_цикла_ошибка() {
    let error = compile_error(
        r#"
fc main() -> void {
    continue
}
"#,
    );
    assert!(error.contains("continue вне цикла"), "{}", error);
}
// --- типизированная память ptr<T> ---------------------------------------

#[test]
fn указатель_на_числа() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr<num>:numbers = alloc<num>(4)
    numbers[0] = 10
    numbers[1] = 20
    numbers[2] = 30
    numbers[3] = 40

    num:sum = 0
    for i in 0..4 {
        sum = sum + numbers[i]
    }
    print(sum)
    print(numbers[2])
    free numbers
}
"#,
        "",
    );
    assert_eq!(stdout, "100\n30\n");
}

#[test]
fn указатель_на_дробные() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr<float>:weights = alloc<float>(2)
    weights[0] = 1.5
    weights[1] = 2.5
    print(weights[0] + weights[1])
    free weights
}
"#,
        "",
    );
    assert_eq!(stdout, "4.0\n");
}

#[test]
fn указатель_тип_проверяется() {
    let error = compile_error(
        r#"
fc main() -> void {
    ptr<num>:numbers = alloc<num>(2)
    numbers[0] = 1.5
}
"#,
    );
    assert!(error.contains("Массив хранит num"), "{}", error);
}

#[test]
fn байтовый_ptr_по_прежнему_работает() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr:data = alloc(4)
    data[0] = 25
    print(data[0])
    free data
}
"#,
        "",
    );
    assert_eq!(stdout, "25\n");
}

#[test]
fn ptr_только_числовые_типы() {
    let error = compile_error(
        r#"
fc main() -> void {
    ptr<str>:text = alloc<str>(2)
}
"#,
    );
    assert!(error.contains("ptr<T> поддерживает только числовые типы"), "{}", error);
}

#[test]
fn alloc_типизированный_без_единиц() {
    let error = compile_error(
        r#"
fc main() -> void {
    ptr<num>:numbers = alloc<num>(4 KB)
}
"#,
    );
    assert!(error.contains("только для байтового блока"), "{}", error);
}
// --- код вне функции ------------------------------------------------------

#[test]
fn цикл_вне_функции_ошибка() {
    let error = compile_error(
        "while true {\n    print(1)\n}\n",
    );
    assert!(error.contains("Цикл вне функции"), "{}", error);
}

#[test]
fn for_вне_функции_ошибка() {
    let error = compile_error(
        "for i in 0..3 {\n    print(i)\n}\n",
    );
    assert!(error.contains("Цикл вне функции"), "{}", error);
}

#[test]
fn условие_вне_функции_ошибка() {
    let error = compile_error(
        "if true {\n    print(1)\n}\n",
    );
    assert!(error.contains("Условие вне функции"), "{}", error);
}

#[test]
fn оператор_вне_функции_ошибка() {
    let error = compile_error(
        "print(1)\n",
    );
    assert!(error.contains("Код вне функции"), "{}", error);
}
#[test]
fn функция_принимает_указатель_на_числа() {
    let (stdout, _, _) = run(
        r#"
fc fill(ptr<num>:data, num:value) -> void {
    data[0] = value
}

fc main() -> void {
    ptr<num>:numbers = alloc<num>(2)
    fill(numbers, 77)
    print(numbers[0])
    free numbers
}
"#,
        "",
    );
    assert_eq!(stdout, "77\n");
}
// --- файлы ----------------------------------------------------------------

fn temp_file_path(name: &str) -> String {
    let path = std::env::temp_dir().join(format!("kor_{}_{}.txt", name, std::process::id()));
    path.to_string_lossy().replace('\\', "/")
}

#[test]
fn файл_запись_и_чтение() {
    let path = temp_file_path("rw");
    let source = format!(
        "fc main() -> void {{\n    str:path = \"{}\"\n    write_file(path, \"привет\")\n    str:text = read_file(path)\n    print(text)\n    print(len(text))\n}}\n",
        path
    );
    let (stdout, _, _) = run(&source, "");
    assert_eq!(stdout, "привет\n12\n");
    let _ = std::fs::remove_file(&path);
}

#[test]
fn файл_дописывание() {
    let path = temp_file_path("append");
    let source = format!(
        "fc main() -> void {{\n    str:path = \"{}\"\n    write_file(path, \"a\")\n    append_file(path, \"b\")\n    print(read_file(path))\n}}\n",
        path
    );
    let (stdout, _, _) = run(&source, "");
    assert_eq!(stdout, "ab\n");
    let _ = std::fs::remove_file(&path);
}

#[test]
fn файл_существование() {
    let path = temp_file_path("exists");
    let source = format!(
        "fc main() -> void {{\n    str:path = \"{}\"\n    print(file_exists(path))\n    write_file(path, \"x\")\n    print(file_exists(path))\n}}\n",
        path
    );
    let (stdout, _, _) = run(&source, "");
    assert_eq!(stdout, "false\ntrue\n");
    let _ = std::fs::remove_file(&path);
}

#[test]
fn чтение_отсутствующего_файла_ошибка() {
    let path = temp_file_path("missing");
    let source = format!(
        "fc main() -> void {{\n    print(read_file(\"{}\"))\n}}\n",
        path
    );
    let (_, stderr, code) = run(&source, "");
    assert_ne!(code, 0);
    assert!(stderr.contains("Cannot open file for reading"), "{}", stderr);
}
// --- точные целые типы u8/u16/i32 ----------------------------------------

#[test]
fn u8_переполняется_по_восьми_битам() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    u8:a = 250
    u8:b = 10
    u8:sum = a + b
    print(sum)
    print(a + 1)
}
"#,
        "",
    );
    assert_eq!(stdout, "4\n251\n");
}

#[test]
fn i32_знаковый() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    i32:x = -7
    print(x)
    print(x * 1000000)
    print(to_i32(4294967295))
}
"#,
        "",
    );
    assert_eq!(stdout, "-7\n-7000000\n-1\n");
}

#[test]
fn литерал_вне_диапазона_ошибка() {
    let error = compile_error(
        r#"
fc main() -> void {
    u8:x = 300
}
"#,
    );
    assert!(error.contains("не влезает в u8"), "{}", error);
}

#[test]
fn ввод_u8_и_проверка_диапазона() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    u8:x = in\n    print(x)\n}\n",
        "200\n",
    );
    assert_eq!(stdout, "200\n");

    let (_, stderr, code) = run(
        "fc main() -> void {\n    u8:x = in\n    print(x)\n}\n",
        "300\n",
    );
    assert_ne!(code, 0);
    assert!(stderr.contains("out of range"), "{}", stderr);
}

#[test]
fn массив_байтов() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr<u8>:bytes = alloc<u8>(4)
    bytes[0] = 65
    bytes[1] = 66
    bytes[2] = 200
    bytes[3] = 255

    num:sum = 0
    for i in 0..4 {
        sum = sum + to_num(bytes[i])
    }
    print(sum)
    print(bytes[0])
    print(bytes[3])
    free bytes
}
"#,
        "",
    );
    assert_eq!(stdout, "586\n65\n255\n");
}

#[test]
fn массив_u16_и_i32() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    ptr<u16>:ports = alloc<u16>(2)
    ports[0] = 8080
    ports[1] = 65535
    print(ports[0])
    print(ports[1])

    ptr<i32>:numbers = alloc<i32>(2)
    numbers[0] = -5
    numbers[1] = 100
    print(numbers[0] + numbers[1])
    free ports
    free numbers
}
"#,
        "",
    );
    assert_eq!(stdout, "8080\n65535\n95\n");
}
// --- сеть ----------------------------------------------------------------

#[test]
fn tcp_клиент_и_эхо_сервер() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("не удалось открыть порт");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let (mut stream, _) = listener.accept().expect("нет соединения");
        let mut buffer = [0u8; 4];
        stream.read_exact(&mut buffer).expect("сервер не прочитал");
        stream.write_all(&buffer).expect("сервер не ответил");
        buffer
    });

    let source = format!(
        "fc main() -> void {{\n    num:sock = tcp_connect(\"127.0.0.1\", {})\n    if sock == 0 {{\n        print(\"нет соединения\")\n        return\n    }}\n    print(tcp_send(sock, \"ping\"))\n    str:answer = tcp_recv(sock, 16)\n    print(answer)\n    tcp_close(sock)\n}}\n",
        port
    );
    let (stdout, _, _) = run(&source, "");
    let received = server.join().expect("сервер упал");
    assert_eq!(&received, b"ping");
    assert!(stdout.contains("4\n"), "{}", stdout);
    assert!(stdout.contains("ping"), "{}", stdout);
}

#[test]
fn tcp_ошибка_соединения() {
    let source = "fc main() -> void {\n    num:sock = tcp_connect(\"127.0.0.1\", 1)\n    if sock == 0 {\n        print(\"fail: \" + tcp_error())\n    }\n}\n";
    let (stdout, _, _) = run(source, "");
    assert!(stdout.contains("fail:"), "{}", stdout);
    assert!(stdout.contains("connect() failed"), "{}", stdout);
}
// --- строки: поиск и срез ------------------------------------------------

#[test]
fn поиск_и_срез_строк() {
    let (stdout, _, _) = run(
        r#"
fc main() -> void {
    str:text = "hello world"
    print(str_find(text, "world"))
    print(str_find(text, "zzz"))
    print(str_slice(text, 0, 5))
    print(str_slice(text, 6, 11))
    print(str_slice(text, 20, 30))
}
"#,
        "",
    );
    assert_eq!(stdout, "6\n-1\nhello\nworld\n\n");
}

#[test]
fn http_клиент_разбирает_ответ() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("не удалось открыть порт");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let (mut stream, _) = listener.accept().expect("нет соединения");
        let mut buffer = [0u8; 1024];
        let _ = stream.read(&mut buffer);
        let body = "hello from http";
        let response = format!(
            "HTTP/1.1 200 OK\r\nContent-Length: {}\r\n\r\n{}",
            body.len(),
            body
        );
        stream.write_all(response.as_bytes()).expect("не ответил");
        response
    });

    let net = stdlib("net.kor");
    let main = format!(
        "add: net\n\nfc main() -> void {{\n    str:response = http_fetch(\"127.0.0.1\", {}, \"/\")\n    print(http_headers(response))\n    print(http_body(response))\n}}\n",
        port
    );
    let (stdout, _, _) = run_project(
        &[("main.kor", main.as_str()), ("lib/net.kor", net.as_str())],
        "main.kor",
        "",
    );
    let _response = server.join().expect("сервер упал");
    assert!(stdout.contains("HTTP/1.1 200 OK"), "{}", stdout);
    assert!(stdout.contains("hello from http"), "{}", stdout);
}
// --- потоки ---------------------------------------------------------------

#[test]
fn потоки_считают_параллельно() {
    let cores = stdlib("threading_cores.kor");
    let main = r#"add: threading_cores

fc main() -> void {
    ptr<num>:left = alloc<num>(3)
    left[0] = 2
    left[1] = 5
    left[2] = 6

    ptr<num>:right = alloc<num>(3)
    right[0] = 2
    right[1] = 7
    right[2] = 8

    print(parallel_sum2(left, right))
    free left
    free right
}
"#;
    let (stdout, _, _) = run_project(
        &[
            ("main.kor", main),
            ("lib/threading_cores.kor", cores.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(stdout, "26\n");
}

#[test]
fn поток_спит_и_работает() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    thread_sleep(5)\n    print(\"ok\")\n}\n",
        "",
    );
    assert_eq!(stdout, "ok\n");
}

#[test]
fn поток_требует_имя_функции() {
    let error = compile_error(
        r#"
fc main() -> void {
    ptr:data = alloc(8)
    num:handle = thread_start(5, data)
}
"#,
    );
    assert!(error.contains("имя функции"), "{}", error);
}

#[test]
fn функция_потока_с_неверной_сигнатурой() {
    let error = compile_error(
        r#"
fc worker(num:value) -> void {
    print(value)
}

fc main() -> void {
    ptr:data = alloc(8)
    num:handle = thread_start(worker, data)
}
"#,
    );
    assert!(error.contains("должен быть указателем"), "{}", error);
}
#[test]
fn tcp_сервер_отвечает_http() {
    use std::io::{Read, Write};
    use std::net::TcpStream;
    use std::time::Duration;

    let port = 8093;
    let source = format!(
        r#"add: net

fc main() -> void {{
    num:server = tcp_listen({})
    if server == 0 {{
        print("listen failed")
        return
    }}

    num:client = tcp_accept(server)
    if client == 0 {{
        return
    }}

    str:request = tcp_recv(client, 2048)
    http_reply(client, "<h1>KOR</h1>")
    tcp_close(client)
    tcp_close(server)
}}
"#,
        port
    );

    let directory = write_project(&[("main.kor", source.as_str())], "main.kor");
    fs::create_dir_all(directory.join("lib")).expect("не удалось создать lib");
    fs::write(directory.join("lib").join("net.kor"), stdlib("net.kor"))
        .expect("не удалось положить net.kor");
    let ir = compile_file(&directory.join("main.kor"), Target::host())
        .unwrap_or_else(|error| panic!("сервер не собрался:\n{}", error.render()));
    let ir_path = directory.join("srv.ll");
    let exe_path = directory.join("srv.exe");
    fs::write(&ir_path, ir).expect("не удалось записать .ll");
    driver::link_executable(&ir_path, &exe_path, false).expect("не удалось собрать сервер");

    let mut child = std::process::Command::new(&exe_path)
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::null())
        .spawn()
        .expect("не удалось запустить сервер");

    let mut connected = None;
    for _ in 0..60 {
        if let Ok(stream) = TcpStream::connect(("127.0.0.1", port)) {
            connected = Some(stream);
            break;
        }
        std::thread::sleep(Duration::from_millis(100));
    }
    let mut stream = connected.expect("сервер не поднялся");

    stream
        .write_all(b"GET / HTTP/1.1\r\nHost: test\r\n\r\n")
        .expect("не отправил запрос");
    let mut response = String::new();
    stream.read_to_string(&mut response).expect("не прочитал ответ");

    let _ = child.kill();
    let _ = child.wait();
    let _ = fs::remove_dir_all(&directory);

    assert!(response.contains("HTTP/1.1 200 OK"), "{}", response);
    assert!(response.contains("<h1>KOR</h1>"), "{}", response);
}
#[test]
fn tcp_по_имени_хоста() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("не удалось открыть порт");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let (mut stream, _) = listener.accept().expect("нет соединения");
        let mut buffer = [0u8; 3];
        stream.read_exact(&mut buffer).expect("сервер не прочитал");
        stream.write_all(&buffer).expect("сервер не ответил");
        buffer
    });

    let source = format!(
        "fc main() -> void {{\n    num:sock = tcp_connect(\"localhost\", {})\n    if sock == 0 {{\n        print(\"нет соединения\")\n        return\n    }}\n    tcp_send(sock, \"dns\")\n    print(tcp_recv(sock, 16))\n    tcp_close(sock)\n}}\n",
        port
    );
    let (stdout, _, _) = run(&source, "");
    let received = server.join().expect("сервер упал");
    assert_eq!(&received, b"dns");
    assert!(stdout.contains("dns"), "{}", stdout);
}

#[test]
fn tcp_ошибка_dns() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    num:sock = tcp_connect(\"no-such-host.invalid\", 80)\n    if sock == 0 {\n        print(\"fail: \" + tcp_error())\n    }\n}\n",
        "",
    );
    assert!(stdout.contains("fail:"), "{}", stdout);
    assert!(stdout.contains("DNS lookup failed"), "{}", stdout);
}
#[test]
fn пример_веб_сервера_собирается() {
    let main = example("web_prime.kor");
    let net = stdlib("net.kor");
    let directory = write_project(
        &[
            ("main.kor", main.as_str()),
            ("lib/net.kor", net.as_str()),
        ],
        "main.kor",
    );
    let result = compile_file(&directory.join("main.kor"), Target::host());
    let _ = fs::remove_dir_all(&directory);
    match result {
        Ok(_) => {}
        Err(error) => panic!("веб-сервер не собрался:\n{}", error.render()),
    }
}
#[test]
fn linux_ir_собирается_в_объект() {
    let toolchain = match driver::find_toolchain() {
        Some(toolchain) => toolchain,
        None => return,
    };

    let source = with_mem_level("fc main() -> void {\n    print(\"linux\")\n}\n");
    let ir = compile_to_ir(&source, "test.kor", Target::Linux)
        .expect("Linux IR должен собираться");

    assert!(ir.contains("kor_tcp_listen"), "в Linux IR нет сети");
    assert!(ir.contains("kor_thread_start"), "в Linux IR нет потоков");
    assert!(ir.contains("pthread_create"), "в Linux IR нет pthread_create");

    let directory = std::env::temp_dir().join(format!("kor_linux_{}", std::process::id()));
    fs::create_dir_all(&directory).expect("не удалось создать каталог");
    let ll_path = directory.join("test.ll");
    let obj_path = directory.join("test.o");
    fs::write(&ll_path, ir).expect("не удалось записать .ll");

    let status = std::process::Command::new(&toolchain.clang)
        .arg("-c")
        .arg("--target=x86_64-unknown-linux-gnu")
        .arg(&ll_path)
        .arg("-o")
        .arg(&obj_path)
        .status()
        .expect("не удалось запустить clang");

    let size = fs::metadata(&obj_path).map(|meta| meta.len()).unwrap_or(0);
    let _ = fs::remove_dir_all(&directory);

    assert!(status.success(), "clang не собрал Linux-объект");
    assert!(size > 0, "Linux-объект пустой");
}
// --- файлы: размер, строки, переименование -------------------------------

#[test]
fn файлы_размер_строки_переименование() {
    let path = temp_file_path("flex");
    let renamed = format!("{}.renamed", path);
    let source = format!(
        "fc main() -> void {{\n    str:path = \"{}\"\n    str:renamed = \"{}\"\n\n    write_file(path, \"a\\nb\\nc\\n\")\n    print(file_size(path))\n\n    list<str>:lines = file_lines(path)\n    print(len(lines))\n    for line in lines {{\n        print(\"[\" + line + \"]\")\n    }}\n\n    print(rename_file(path, renamed))\n    print(file_exists(path))\n    print(remove_file(renamed))\n    print(file_exists(renamed))\n}}\n",
        path, renamed
    );
    let (stdout, _, _) = run(&source, "");
    assert_eq!(
        stdout,
        "6\n3\n[a]\n[b]\n[c]\ntrue\nfalse\ntrue\nfalse\n"
    );
    let _ = std::fs::remove_file(&path);
    let _ = std::fs::remove_file(&renamed);
}

// --- subprocess ----------------------------------------------------------

#[test]
fn subprocess_захват_и_код() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    str:out = run_capture(\"cmd /c echo hi\")\n    print(str_slice(out, 0, 2))\n    print(run_status(\"cmd /c exit 3\"))\n}\n",
        "",
    );
    assert_eq!(stdout, "hi\n3\n");
}

// --- пул задач и await ---------------------------------------------------

#[test]
fn пул_задач_и_await() {
    let (stdout, _, _) = run(
        r#"
fc sum_worker(ptr<num>:data) -> void {
    num:count = data[0]
    num:sum = 0
    num:index = 1
    while index <= count {
        sum = sum + data[index]
        index = index + 1
    }
    data[0] = sum
}

fc main() -> void {
    num:worker = 0
    while worker < 4 {
        ptr<num>:cell = alloc<num>(2)
        cell[0] = 1
        cell[1] = (worker + 1) * 10

        num:handle = task_start(sum_worker, cell)
        await handle

        print(cell[0])
        free cell
        worker = worker + 1
    }
}
"#,
        "",
    );
    assert_eq!(stdout, "10\n20\n30\n40\n");
}

#[test]
fn задача_требует_указатель() {
    let error = compile_error(
        r#"
fc worker(num:value) -> void {
    print(value)
}

fc main() -> void {
    ptr:data = alloc(8)
    num:handle = task_start(worker, data)
}
"#,
    );
    assert!(error.contains("указателем"), "{}", error);
}
#[test]
fn read_lines_алиас() {
    let path = temp_file_path("alias");
    let source = format!(
        "fc main() -> void {{\n    str:path = \"{}\"\n    write_file(path, \"x\\ny\\n\")\n    list<str>:lines = read_lines(path)\n    print(len(lines))\n    print(lines[0] + lines[1])\n    remove_file(path)\n}}\n",
        path
    );
    let (stdout, _, _) = run(&source, "");
    assert_eq!(stdout, "2\nxy\n");
    let _ = std::fs::remove_file(&path);
}
#[test]
fn to_str_для_bool_и_none() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    print(\"x=\" + to_str(true))\n    print(\"y=\" + to_str(false))\n    print(\"z=\" + to_str(none))\n}\n",
        "",
    );
    assert_eq!(stdout, "x=true\ny=false\nz=none\n");
}
#[test]
fn повторный_alloc_после_free() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:round = 0
    while round < 100 {
        ptr<num>:cell = alloc<num>(2)
        cell[0] = round
        cell[1] = round * 2
        if cell[1] != round * 2 {
            print("bad")
        }
        free cell
        round = round + 1
    }
    print("ok")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "ok\n");
}
// --- CLI: аргументы, окружение, время, выход -----------------------------

fn build_and_run(source: &str, args: &[&str]) -> (String, String, i32) {
    let directory = write_project(&[("main.kor", source)], "main.kor");
    let ir = compile_file(&directory.join("main.kor"), Target::host())
        .unwrap_or_else(|error| panic!("не собралось:\n{}", error.render()));
    let ir_path = directory.join("p.ll");
    let exe_path = directory.join("p.exe");
    fs::write(&ir_path, ir).expect("не записал .ll");
    driver::link_executable(&ir_path, &exe_path, false).expect("не слинковал");

    let output = std::process::Command::new(&exe_path)
        .args(args)
        .output()
        .expect("не запустил");
    let _ = fs::remove_dir_all(&directory);

    (
        String::from_utf8_lossy(&output.stdout).replace("\r\n", "\n"),
        String::from_utf8_lossy(&output.stderr).to_string(),
        output.status.code().unwrap_or(-1),
    )
}

#[test]
fn аргументы_командной_строки() {
    let (stdout, stderr, code) = build_and_run(
        "fc main() -> void {\n    list<str>:values = args()\n    print(len(values))\n    for value in values {\n        print(value)\n    }\n}\n",
        &["one", "два", "--flag"],
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "3\none\nдва\n--flag\n");
}

#[test]
fn окружение_и_время() {
    let (stdout, stderr, code) = build_and_run(
        "fc main() -> void {\n    print(len(env(\"PATH\")) > 0)\n    print(\"[\" + env(\"KOR_NO_SUCH_VARIABLE\") + \"]\")\n    print(len(now()))\n    num:start = clock_ms()\n    sleep_ms(30)\n    print(clock_ms() - start >= 20)\n}\n",
        &[],
    );
    assert_eq!(code, 0, "{}", stderr);
    let lines: Vec<&str> = stdout.lines().collect();
    assert_eq!(lines[0], "true", "{}", stdout);
    assert_eq!(lines[1], "[]", "{}", stdout);
    assert_eq!(lines[2], "19", "{}", stdout);
    assert_eq!(lines[3], "true", "{}", stdout);
}

#[test]
fn exit_возвращает_код() {
    let (stdout, _, code) = build_and_run(
        "fc main() -> void {\n    print(\"до выхода\")\n    exit(7)\n    print(\"после выхода\")\n}\n",
        &[],
    );
    assert_eq!(stdout, "до выхода\n");
    assert_eq!(code, 7);
}
#[test]
fn таймаут_сокета() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("нет порта");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let (mut stream, _) = listener.accept().expect("нет клиента");
        let mut buffer = [0u8; 16];
        let _ = stream.read(&mut buffer);
        std::thread::sleep(std::time::Duration::from_millis(600));
        let _ = stream.write_all(b"late");
    });

    let source = format!(
        "fc main() -> void {{\n    num:sock = tcp_connect(\"127.0.0.1\", {})\n    if sock == 0 {{\n        print(\"нет соединения\")\n        return\n    }}\n    print(tcp_set_timeout(sock, 100))\n    num:start = clock_ms()\n    str:answer = tcp_recv(sock, 16)\n    num:elapsed = clock_ms() - start\n    print(len(answer))\n    print(elapsed < 500)\n    print(len(tcp_error()) > 0)\n    tcp_close(sock)\n}}\n",
        port
    );

    let (stdout, stderr, _) = run(&source, "");
    let _ = server.join();

    let lines: Vec<&str> = stdout.lines().collect();
    assert_eq!(lines[0], "true", "{} / {}", stdout, stderr);
    assert_eq!(lines[1], "0", "{} / {}", stdout, stderr);
    assert_eq!(lines[2], "true", "{} / {}", stdout, stderr);
    assert_eq!(lines[3], "true", "{} / {}", stdout, stderr);
}
// --- uwtable: без него longjmp падает на Windows ---------------------------

#[test]
fn uwtable_у_всех_функций_ir() {
    let ir = compile_ok("fc main() -> void {\n    print(1)\n}\n");
    for line in ir.lines() {
        if line.starts_with("define ") {
            assert!(
                line.contains("uwtable"),
                "функция без uwtable (longjmp упадёт): {}",
                line
            );
        }
    }
}

#[test]
fn uwtable_во_всех_встроенных_ll() {
    // Регрессия: новый встроенный .ll без uwtable роняет try/except в момент
    // ошибки, если кадр из него окажется в цепочке.
    let directory = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("src");
    let mut checked = 0;
    for entry in fs::read_dir(&directory).expect("нет каталога src") {
        let path = entry.expect("read_dir").path();
        if path.extension().and_then(|e| e.to_str()) != Some("ll") {
            continue;
        }
        let text = fs::read_to_string(&path).expect("не прочитался .ll");
        for line in text.lines() {
            if line.starts_with("define ") {
                assert!(
                    line.contains("uwtable"),
                    "{}: функция без uwtable: {}",
                    path.display(),
                    line
                );
                checked += 1;
            }
        }
    }
    assert!(checked > 0, "не найдено ни одной функции в src/*.ll");
}
// --- утечки при пойманной ошибке ------------------------------------------

#[cfg(windows)]
#[repr(C)]
struct ProcessMemoryCounters {
    cb: u32,
    page_fault_count: u32,
    peak_working_set_size: usize,
    working_set_size: usize,
    quota_peak_paged_pool_usage: usize,
    quota_paged_pool_usage: usize,
    quota_peak_non_paged_pool_usage: usize,
    quota_non_paged_pool_usage: usize,
    pagefile_usage: usize,
    peak_pagefile_usage: usize,
}

#[cfg(windows)]
#[link(name = "kernel32")]
extern "system" {
    fn OpenProcess(access: u32, inherit: i32, pid: u32) -> *mut std::ffi::c_void;
    fn CloseHandle(handle: *mut std::ffi::c_void) -> i32;
}

#[cfg(windows)]
#[link(name = "psapi")]
extern "system" {
    fn GetProcessMemoryInfo(
        handle: *mut std::ffi::c_void,
        counters: *mut ProcessMemoryCounters,
        size: u32,
    ) -> i32;
}

/// Пик рабочей памяти процесса: `except` обязан освобождать всё, что успело
/// создаться в теле `try`, иначе каждая пойманная ошибка течёт.
#[cfg(windows)]
fn peak_working_set(source: &str) -> u64 {
    use std::process::Stdio;

    if driver::find_toolchain().is_none() {
        panic!("Не найден clang");
    }
    let ir = compile_ok(source);
    static COUNTER: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    let unique = COUNTER.fetch_add(1, std::sync::atomic::Ordering::SeqCst);
    let directory = std::env::temp_dir().join(format!(
        "kor_leak_{}_{}",
        std::process::id(),
        unique
    ));
    fs::create_dir_all(&directory).expect("не создался каталог");
    let ir_path = directory.join("test.ll");
    let exe_path = directory.join("test.exe");
    fs::write(&ir_path, ir).expect("не записался .ll");
    driver::link_executable(&ir_path, &exe_path, false).expect("не собралось");

    let mut child = std::process::Command::new(&exe_path)
        .stdout(Stdio::null())
        .spawn()
        .expect("не запустилось");
    let handle = unsafe { OpenProcess(0x0400 | 0x0010, 0, child.id()) };
    assert!(!handle.is_null(), "OpenProcess не открыл дочерний процесс");
    let mut peak = 0u64;
    loop {
        if child.try_wait().expect("try_wait").is_some() {
            break;
        }
        let mut counters = ProcessMemoryCounters {
            cb: std::mem::size_of::<ProcessMemoryCounters>() as u32,
            page_fault_count: 0,
            peak_working_set_size: 0,
            working_set_size: 0,
            quota_peak_paged_pool_usage: 0,
            quota_paged_pool_usage: 0,
            quota_peak_non_paged_pool_usage: 0,
            quota_non_paged_pool_usage: 0,
            pagefile_usage: 0,
            peak_pagefile_usage: 0,
        };
        let ok = unsafe {
            GetProcessMemoryInfo(
                handle,
                &mut counters,
                std::mem::size_of::<ProcessMemoryCounters>() as u32,
            )
        };
        if ok != 0 {
            peak = peak.max(counters.peak_working_set_size as u64);
        }
        std::thread::sleep(std::time::Duration::from_millis(5));
    }
    unsafe { CloseHandle(handle) };
    let _ = fs::remove_dir_all(&directory);
    peak
}

#[cfg(windows)]
#[test]
fn пойманная_ошибка_не_течёт() {
    // 20 000 итераций; без освобождения в except это ~18 МБ и выше.
    let peak = peak_working_set(
        r#"
level_mem := auto

fc main() -> void {
    num:i = 0
    while i < 20000 {
        try {
            list<num>:v = list<num>()
            num:j = 0
            while j < 100 {
                v.append(j)
                j += 1
            }
            str:t = read_file("нет_такого_файла_12345.txt")
            print(t)
        } except {
        }
        i += 1
    }
    print("done")
}
"#,
    );
    assert!(
        peak < 64 * 1024 * 1024,
        "пик памяти {} байт — похоже, try/except течёт",
        peak
    );
}

#[test]
fn except_освобождает_переменные_тела_try() {
    let ir = compile_ok(
        r#"
fc main() -> void {
    try {
        list<num>:v = list<num>()
        v.append(1)
        str:s = read_file("нет_такого_файла_12345.txt")
        print(s)
    } except {
    }
}
"#,
    );
    let position = ir.find("\n  try.except.").expect("нет метки except");
    let after_except: String = ir[position..].chars().take(1200).collect();
    assert!(
        after_except.contains("call void @kor_list_release"),
        "в except нет освобождения списка:\n{}",
        after_except
    );
    assert!(
        after_except.contains("call void @kor_str_release"),
        "в except нет освобождения строки:\n{}",
        after_except
    );
    assert!(
        after_except.contains("load volatile ptr"),
        "cleanup не читает ячейку из памяти (SROA унёс бы её в регистр):\n{}",
        after_except
    );
}
#[test]
fn except_с_переменной_ошибки() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    try {
        str:s = read_file("нет_такого_файла_12345.txt")
        print(s)
    } except (e) {
        print(e)
    }
    try {
        num:z = 0
        num:q = 1 / z
    } except (e) {
        print(str_find(e, "Division by zero") >= 0)
    }
    try {
        print("ok")
    } except (e) {
        print("не должно")
    }
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout, "Cannot open file for reading.\ntrue\nok\n",
        "{}", stderr
    );
}
#[test]
fn интерполяция_строк() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    str:name = "Иван"
    num:age = 42
    print("Привет, ${name}! Тебе ${age} лет.")
    print("Сумма: ${age + 1}, флаг: ${age > 40}")
    print("JSON: {\"k\": 1}")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "Привет, Иван! Тебе 42 лет.\nСумма: 43, флаг: true\nJSON: {\"k\": 1}\n",
        "{}",
        stderr
    );
}

#[test]
fn интерполяция_без_скобки_ошибка() {
    let error = compile_error("fc main() -> void {\n    print(\"${name\")\n}\n");
    assert!(error.contains("Не закрыта интерполяция"), "{}", error);
}

#[test]
fn пустая_интерполяция_ошибка() {
    let error = compile_error("fc main() -> void {\n    print(\"${}\")\n}\n");
    assert!(error.contains("Пустая интерполяция"), "{}", error);
}
#[test]
fn for_с_шагом() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    for i in 0..10 step 3 {
        print(i)
    }
    print("---")
    for i in 10..0 step -3 {
        print(i)
    }
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "0\n3\n6\n9\n---\n10\n7\n4\n1\n", "{}", stderr);
}

#[test]
fn break_continue_с_метками() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:i = 0
    outer: while i < 3 {
        i += 1
        for j in 0..3 {
            if j == 1 {
                continue outer
            }
            print("w " + to_str(i) + " " + to_str(j))
        }
    }
    print(i)

    outer2: for a in 0..5 {
        for b in 0..5 {
            if b == 2 {
                break outer2
            }
            print("b " + to_str(a) + " " + to_str(b))
        }
    }
    print("done")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "w 1 0\nw 2 0\nw 3 0\n3\nb 0 0\nb 0 1\ndone\n",
        "{}",
        stderr
    );
}

#[test]
fn break_по_неизвестной_метке_ошибка() {
    let error = compile_error(
        "fc main() -> void {\n    while true {\n        break nope\n    }\n}\n",
    );
    assert!(error.contains("Нет цикла с меткой"), "{}", error);
}
#[test]
fn перечисления_и_match() {
    let (stdout, stderr, code) = run(
        r#"
enum Color {
    Red
    Green
    Blue
}

fc name(Color:c) -> str {
    switch c {
        case Color.Red { return "red" }
        case Color.Green { return "green" }
        default { return "other" }
    }
}

fc main() -> void {
    Color:c = Color.Green
    print(c)
    print(c == Color.Green)
    print(name(c))
    match c {
        case Color.Red { print("R") }
        case Color.Green { print("G") }
    }
    print(to_str(c))
    print(c != Color.Blue)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout, "Green\ntrue\ngreen\nG\nGreen\ntrue\n",
        "{}", stderr
    );
}

#[test]
fn неизвестный_вариант_перечисления_ошибка() {
    let error = compile_error(
        "enum Color {\n    Red\n}\n\nfc main() -> void {\n    Color:c = Color.Nope\n    print(c)\n}\n",
    );
    assert!(error.contains("нет варианта"), "{}", error);
}

#[test]
fn перечисления_разных_типов_не_сравниваются() {
    let error = compile_error(
        "enum A {\n    X\n}\n\nenum B {\n    Y\n}\n\nfc main() -> void {\n    print(A.X == B.Y)\n}\n",
    );
    assert!(error.contains("Нельзя сравнить"), "{}", error);
}
#[test]
fn узкие_целые_типы() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    i8:small = to_i8(200)
    print(small)
    u32:big = to_u32(-1)
    print(big)
    print(big / 2)
    usize:n = to_usize(10)
    print(n - 3)
    print(to_str(to_i8(200)))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "-56\n4294967295\n2147483647\n7\n-56\n", "{}", stderr);
}

#[test]
fn u32_литерал_вне_диапазона_ошибка() {
    let error = compile_error("fc main() -> void {\n    u32:x = 4294967296\n    print(x)\n}\n");
    assert!(error.contains("не влезает"), "{}", error);
}
#[test]
fn format_подставляет_значения() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    print(format("{} + {} = {}", 2, 3, 2 + 3))
    print(format("привет, {}!", "мир"))
    print(format("без подстановок"))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout, "2 + 3 = 5\nпривет, мир!\nбез подстановок\n",
        "{}", stderr
    );
}

#[test]
fn format_число_подстановок_ошибка() {
    let error = compile_error("fc main() -> void {\n    print(format(\"{} {}\", 1))\n}\n");
    assert!(error.contains("мест {}"), "{}", error);
}
#[test]
fn методы_структур() {
    let (stdout, stderr, code) = run(
        r#"
struct Point {
    num:x
    num:y
}

fc norm(Point:p) -> num {
    return p.x * p.x + p.y * p.y
}

fc dist(Point:a, Point:b) -> num {
    num:dx = a.x - b.x
    num:dy = a.y - b.y
    return dx * dx + dy * dy
}

fc shifted(Point:p, num:dx, num:dy) -> Point {
    return Point(p.x + dx, p.y + dy)
}

fc main() -> void {
    Point:p = Point(3, 4)
    print(p.norm())
    print(p.dist(Point(0, 0)))
    Point:q = p.shifted(1, 1)
    print(q.x)
    print(q.dist(Point(3, 4)))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "25\n25\n4\n2\n", "{}", stderr);
}

#[test]
fn неизвестный_метод_структуры_ошибка() {
    let error = compile_error(
        "struct Point {\n    num:x\n}\n\nfc main() -> void {\n    Point:p = Point(1)\n    print(p.nope())\n}\n",
    );
    assert!(error.contains("нет метода nope"), "{}", error);
}
#[test]
fn вызов_функции_модуля_по_имени() {
    let main = "level_mem := auto\n\nadd: math\n\nfc main() -> void {\n    print(math::abs(-5))\n    print(math::gcd(12, 18))\n}\n";
    let math = stdlib("math.kor");
    let (stdout, stderr, code) = run_project(
        &[("main.kor", main), ("lib/math.kor", math.as_str())],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "5\n6\n", "{}", stderr);
}

#[test]
fn модуль_не_подключён_ошибка() {
    let error = compile_error("fc main() -> void {\n    print(nope::f(1))\n}\n");
    assert!(error.contains("Модуль nope не подключён"), "{}", error);
}
#[test]
fn лямбды_и_функции_как_значения() {
    let (stdout, stderr, code) = run(
        r#"
fc twice(num:x) -> num {
    return x * 2
}

fc main() -> void {
    fn:sq = lambda(num:x) -> num { return x * x }
    print(sq(5))

    fn:g = twice
    print(g(21))

    fn:h = sq
    print(h(3))

    fn:add = lambda(num:a, num:b) -> num { return a + b }
    print(add(2, 3))

    fn:make = lambda(num:x) -> str { return "v" + to_str(x) }
    print(make(3))

    fn:say = lambda(str:s) -> void { print("hi " + s) }
    say("kor")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "25\n42\n9\n5\nv3\nhi kor\n", "{}", stderr);
}

#[test]
fn лямбда_не_захватывает_переменные() {
    let error = compile_error(
        "fc main() -> void {\n    num:outer = 5\n    fn:bad = lambda(num:x) -> num { return x + outer }\n    print(bad(1))\n}\n",
    );
    assert!(error.contains("не захватывает"), "{}", error);
}

#[test]
fn несовпадение_сигнатуры_лямбды_ошибка() {
    let error = compile_error(
        "fc main() -> void {\n    fn:f = lambda(num:x) -> num { return x }\n    f = lambda(num:a, num:b) -> num { return a + b }\n}\n",
    );
    assert!(error.contains("Тип функции не совпадает"), "{}", error);
}

#[test]
fn fn_параметр_не_поддерживается() {
    let error = compile_error(
        "fc apply(fn:f, num:x) -> num {\n    return 1\n}\n\nfc main() -> void {\n    print(apply(1, 2))\n}\n",
    );
    assert!(error.contains("Параметры-функции пока не поддерживаются"), "{}", error);
}
#[test]
fn строки_сравниваются_по_порядку() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    print("7" <= "9")
    print("7" >= "0")
    print("a" < "b")
    print("abc" <= "abd")
    print("_" >= "A")
    str:a = "7"
    str:b = "9"
    print(a <= b)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "true\ntrue\ntrue\ntrue\ntrue\ntrue\n", "{}", stderr);
}
#[test]
fn selfhost_компилятор_на_kor_собирает_программу() {
    let toolchain = driver::find_toolchain().expect("нужен clang");
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR"));
    let directory = std::env::temp_dir().join(format!("kor_selfhost_{}", std::process::id()));
    let _ = fs::remove_dir_all(&directory);
    fs::create_dir_all(&directory).expect("не создал каталог");

    // 1. Собрать компилятор, написанный на KOR.
    let compiler_source = root.join("selfhost").join("korc.kor");
    let ir = compile_file(&compiler_source, Target::host())
        .unwrap_or_else(|error| panic!("korc.kor не собрался:\n{}", error.render()));
    let ir_path = directory.join("korc_selfhost.ll");
    let compiler_exe = directory.join("korc_selfhost.exe");
    fs::write(&ir_path, ir).expect("не записал .ll");
    driver::link_executable(&ir_path, &compiler_exe, false).expect("не слинковал компилятор");

    // 2. KOR -> C нашим компилятором.
    let test_source = root.join("selfhost").join("tests").join("program.kor");
    let c_path = directory.join("program.c");
    let status = std::process::Command::new(&compiler_exe)
        .arg(&test_source)
        .arg(&c_path)
        .status()
        .expect("не запустил selfhost-компилятор");
    assert!(status.success(), "selfhost-компилятор упал");

    // 3. C -> exe и запуск.
    let exe_path = directory.join("program_selfhost.exe");
    let built = std::process::Command::new(&toolchain.clang)
        .arg("-Wno-parentheses-equality")
        .arg(&c_path)
        .arg("-o")
        .arg(&exe_path)
        .output()
        .expect("не запустил clang");
    assert!(
        built.status.success(),
        "clang: {}",
        String::from_utf8_lossy(&built.stderr)
    );
    let ours = std::process::Command::new(&exe_path)
        .output()
        .expect("не запустил программу");

    // 4. Эталон: та же программа настоящим korc.
    let source = fs::read_to_string(&test_source).expect("нет program.kor");
    let (reference, stderr, code) = build_and_run(&source, &[]);
    assert_eq!(code, 0, "{}", stderr);
    // printf на Windows может писать CRLF, korc — LF: сравниваем без \r.
    let ours_text = String::from_utf8_lossy(&ours.stdout).replace("\r\n", "\n");
    let reference_text = reference.replace("\r\n", "\n");
    assert_eq!(
        ours_text, reference_text,
        "вывод selfhost-компилятора отличается от korc"
    );

    // 5. Компилятор компилирует сам себя: поколение 2.
    let self_c = directory.join("korc_self.c");
    let self_exe = directory.join("korc_self.exe");
    let status = std::process::Command::new(&compiler_exe)
        .arg(&compiler_source)
        .arg(&self_c)
        .status()
        .expect("не запустил self-компиляцию");
    assert!(status.success(), "поколение 1 не скомпилировало korc.kor");
    let built = std::process::Command::new(&toolchain.clang)
        .arg("-O3")
        .arg("-Wno-parentheses-equality")
        .arg(&self_c)
        .arg("-o")
        .arg(&self_exe)
        .output()
        .expect("не запустил clang");
    assert!(
        built.status.success(),
        "clang (поколение 2): {}",
        String::from_utf8_lossy(&built.stderr)
    );

    // 6. Поколение 2 должно дать тот же вывод на той же программе.
    let gen2_c = directory.join("program_gen2.c");
    let gen2_exe = directory.join("program_gen2.exe");
    let status = std::process::Command::new(&self_exe)
        .arg(&test_source)
        .arg(&gen2_c)
        .status()
        .expect("не запустил поколение 2");
    assert!(status.success(), "поколение 2 не скомпилировало program.kor");
    let built = std::process::Command::new(&toolchain.clang)
        .arg("-O3")
        .arg("-Wno-parentheses-equality")
        .arg(&gen2_c)
        .arg("-o")
        .arg(&gen2_exe)
        .output()
        .expect("не запустил clang");
    assert!(
        built.status.success(),
        "clang (программа поколения 2): {}",
        String::from_utf8_lossy(&built.stderr)
    );
    let gen2 = std::process::Command::new(&gen2_exe)
        .output()
        .expect("не запустил программу поколения 2");
    let gen2_text = String::from_utf8_lossy(&gen2.stdout).replace("\r\n", "\n");
    assert_eq!(
        gen2_text, reference_text,
        "вывод программы, собранной поколением 2, отличается от korc"
    );
}
// --- новый базовый синтаксис: тернарник, do/while, switch, for по словарю ---

#[test]
fn тернарник_и_числа() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:x = 3
    print(x > 2 ? 10 : 20)
    print(x < 0 ? 1 : 0)
    u64:big = x > 1 ? to_u64(x) : 0
    print(big)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "10\n0\n3\n", "{}", stderr);
}

#[test]
fn тернарник_не_умеет_строки() {
    let error = compile_error(
        "fc main() -> void {\n    str:s = true ? \"a\" : \"b\"\n    print(s)\n}\n",
    );
    assert!(error.contains("Тернарник не умеет str"), "{}", error);
}

#[test]
fn do_while_выполняется_хотя_бы_раз() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:i = 10
    do {
        i += 1
    } while i < 10
    print(i)

    num:total = 0
    num:k = 0
    do {
        k += 1
        if k == 2 {
            continue
        }
        if k == 4 {
            break
        }
        total += k
    } while k < 10
    print(total)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "11\n4\n", "{}", stderr);
}

#[test]
fn switch_выбирает_один_блок() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    num:x = 2
    switch x {
        case 1 { print("one") }
        case 2 { print("two") }
        default { print("other") }
    }
    switch "hi" {
        case "hello" { print("hello") }
        case "hi" { print("hi") }
    }
    num:y = 9
    switch y {
        case 1 { print("no") }
    }
    print("after")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "two\nhi\nafter\n", "{}", stderr);
}

#[test]
fn for_по_словарю_обходит_ключи() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    dict<str, num>:d = dict<str, num>()
    d.set("a", 1)
    d.set("b", 2)
    d.set("c", 3)
    num:sum = 0
    num:count = 0
    for key in d {
        sum += d.get(key)
        count += 1
    }
    print(count)
    print(sum)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "3\n6\n", "{}", stderr);
}
// --- level_mem ------------------------------------------------------------

#[test]
fn без_level_mem_ошибка() {
    let result = compile_to_ir("fc main() -> void {\n    print(1)\n}\n", "test.kor", Target::host());
    let error = match result {
        Ok(_) => panic!("ожидалась ошибка про level_mem"),
        Err(error) => error.render(),
    };
    assert!(error.contains("level_mem"), "{}", error);
}

#[test]
fn неверный_level_mem_ошибка() {
    let error = compile_error("level_mem := fast\n\nfc main() -> void {\n    print(1)\n}\n");
    assert!(error.contains("Неизвестный уровень памяти"), "{}", error);
}

#[test]
fn level_mem_manual_работает() {
    let (stdout, stderr, code) = run(
        r#"
level_mem := manual

fc main() -> void {
    list<str>:items = list<str>()
    num:i = 0
    while i < 3 {
        items.append("v" + to_str(i))
        i += 1
    }
    print(len(items))
    print(str_join(items, ","))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "3\nv0,v1,v2\n", "{}", stderr);
}
// --- try / except --------------------------------------------------------

#[test]
fn try_ловит_ошибку_файла() {
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    try {
        str:text = read_file("нет_такого_файла_12345.txt")
        print("не должно: " + text)
    } except {
        print("поймал")
    }

    try {
        print("норма")
    } except {
        print("не должно")
    }

    print("после")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "поймал\nнорма\nпосле\n");
}

#[test]
fn ошибка_вне_try_по_прежнему_фатальна() {
    let (stdout, stderr, code) = run(
        "fc main() -> void {\n    str:text = read_file(\"нет_такого_файла_12345.txt\")\n    print(text)\n}\n",
        "",
    );
    assert_ne!(code, 0);
    assert!(stdout.is_empty(), "{}", stdout);
    assert!(stderr.contains("KOR ERROR"), "{}", stderr);
    assert!(stderr.contains("Cannot open file"), "{}", stderr);
}

#[test]
fn try_ловит_все_ошибки_рантайма() {
    // Откат стека, а не флаг: после ошибки выражение не продолжает считаться.
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    try {
        list<num>:v = list<num>()
        v.append(1)
        print(v[5])
        print("не должно")
    } except {
        print("граница")
    }

    try {
        num:a = 10
        num:b = to_num("0")
        print(a / b)
    } except {
        print("деление")
    }

    try {
        dict<str, num>:d = dict<str, num>()
        d.set("a", 1)
        print(d.get("nope"))
    } except {
        print("ключ")
    }

    try {
        num:x = to_num("не число")
        print(x)
    } except {
        print("разбор")
    }

    print("после")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "граница\nделение\nключ\nразбор\nпосле\n", "{}", stderr);
}

#[test]
fn try_ловит_ошибку_из_вызванной_функции() {
    // Рекурсивная функция не инлайнится: ошибка должна долететь через её кадр.
    let (stdout, stderr, code) = run(
        r#"
fc deep(num:n) -> str {
    if n <= 0 {
        return read_file("нет_такого_файла_12345.txt")
    }
    return deep(n - 1)
}

fc main() -> void {
    try {
        str:s = deep(3)
        print(s)
    } except {
        print("поймал")
    }
    print("после")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "поймал\nпосле\n", "{}", stderr);
}

#[test]
fn try_вложенный_и_ошибка_в_except() {
    // Ошибка внутри except уходит во внешний обработчик.
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    try {
        try {
            list<num>:v = list<num>()
            print(v[9])
        } except {
            print("внутренний")
            num:z = 0
            num:q = 1 / z
        }
    } except {
        print("внешний")
    }
    print("после")
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "внутренний\nвнешний\nпосле\n", "{}", stderr);
}

#[test]
fn try_с_return_break_continue() {
    let (stdout, stderr, code) = run(
        r#"
fc early(num:x) -> num {
    try {
        if x > 0 {
            return 1
        }
        return 2
    } except {
        return -1
    }
}

fc main() -> void {
    print(early(5))
    print(early(-5))
    num:total = 0
    num:i = 0
    while i < 6 {
        i += 1
        try {
            if i == 2 {
                continue
            }
            if i == 5 {
                break
            }
            total += i
        } except {
            print("не должно")
        }
    }
    print(total)
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "1\n2\n8\n", "{}", stderr);
}
// --- строки, логика, JSON, HTTP -----------------------------------------

#[test]
fn строки_сравниваются_по_содержимому() {
    let (stdout, stderr, _) = run(
        "fc main() -> void {\n    print(str_slice(\"abc\", 0, 1) == \"a\")\n    print(str_slice(\"abc\", 0, 1) != \"a\")\n    print(\"a\" == \"b\")\n    str:x = \"hello\"\n    str:y = str_trim(\"  hello  \")\n    print(x == y)\n}\n",
        "",
    );
    assert_eq!(stdout, "true\nfalse\nfalse\ntrue\n", "{}", stderr);
}

#[test]
fn логические_операторы() {
    let (stdout, _, _) = run(
        "fc main() -> void {\n    print(true and true)\n    print(true and false)\n    print(false and true)\n    print(false or true)\n    print(true or false)\n    print(false or false)\n}\n",
        "",
    );
    assert_eq!(stdout, "true\nfalse\nfalse\ntrue\ntrue\nfalse\n");
}

#[test]
fn json_сборка_и_разбор() {
    let source = r#"add: json

fc main() -> void {
    dict<str, str>:data = dict<str, str>()
    data["url"] = "https://example.com/a?b=1"
    data["code"] = "abc123"

    str:encoded = json_build(data)
    dict<str, str>:parsed = json_parse(encoded)

    print(json_get(parsed, "url"))
    print(json_get(parsed, "code"))
    print("[" + json_get(parsed, "nope") + "]")
}
"#;
    let json = stdlib("json.kor");
    let (stdout, stderr, code) = run_project(
        &[("main.kor", source), ("lib/json.kor", json.as_str())],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "https://example.com/a?b=1\nabc123\n[]\n", "{}", stderr);
}

#[test]
fn http_запрос_разбирается() {
    let source = r#"add: json
add: net

fc main() -> void {
    str:request = "POST /shorten HTTP/1.1\r\nHost: localhost\r\nContent-Type: application/json\r\n\r\n{\"url\": \"https://example.com/a?b=1\"}"
    dict<str, str>:info = http_parse_request(request)

    print(info["method"])
    print(info["path"])
    print(info["content-type"])

    dict<str, str>:body = json_parse(info["body"])
    print(json_get(body, "url"))
}
"#;
    let net = stdlib("net.kor");
    let json = stdlib("json.kor");
    let (stdout, stderr, code) = run_project(
        &[
            ("main.kor", source),
            ("lib/net.kor", net.as_str()),
            ("lib/json.kor", json.as_str()),
        ],
        "main.kor",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "POST\n/shorten\napplication/json\nhttps://example.com/a?b=1\n",
        "{}",
        stderr
    );
}
#[test]
fn простой_режим_сети() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("нет порта");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let mut lines = Vec::new();
        for index in 0..2 {
            let (mut stream, _) = listener.accept().expect("нет клиента");
            let mut buffer = [0u8; 4096];
            let read = stream.read(&mut buffer).expect("не прочитал");
            let request = String::from_utf8_lossy(&buffer[..read]).to_string();
            lines.push(request.lines().next().unwrap_or("").to_string());

            let body = format!("ok-{}", index);
            let response = format!(
                "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{}",
                body.len(),
                body
            );
            stream.write_all(response.as_bytes()).expect("не ответил");
        }
        lines
    });

    let net = stdlib("net.kor");
    let main = format!(
        "add: net\n\nfc main() -> void {{\n    str:first = http_get(\"http://127.0.0.1:{}/hello?x=1\")\n    print(http_body(first))\n\n    str:second = http_post_json(\"http://127.0.0.1:{}/api\", \"{{\\\"a\\\":\\\"b\\\"}}\")\n    print(http_body(second))\n}}\n",
        port, port
    );
    let (stdout, stderr, code) = run_project(
        &[("main.kor", main.as_str()), ("lib/net.kor", net.as_str())],
        "main.kor",
        "",
    );
    let requests = server.join().expect("сервер упал");

    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "ok-0\nok-1\n", "{}", stderr);
    assert!(requests[0].starts_with("GET /hello?x=1"), "{}", requests[0]);
    assert!(requests[1].starts_with("POST /api"), "{}", requests[1]);
}
#[test]
fn байтовый_api_сокетов() {
    use std::io::{Read, Write};
    use std::net::TcpListener;

    let listener = TcpListener::bind("127.0.0.1:0").expect("нет порта");
    let port = listener.local_addr().expect("нет адреса").port();

    let server = std::thread::spawn(move || {
        let (mut stream, _) = listener.accept().expect("нет клиента");
        let mut buffer = [0u8; 8];
        let read = stream.read(&mut buffer).expect("не прочитал");
        stream.write_all(&buffer[..read]).expect("не ответил");
        read
    });

    let source = format!(
        "fc main() -> void {{\n    ptr<u8>:buf = alloc<u8>(8)\n    buf[0] = to_u8(80)\n    buf[1] = to_u8(73)\n\n    num:sock = tcp_connect(\"127.0.0.1\", {})\n    if sock == 0 {{\n        print(\"нет соединения\")\n        return\n    }}\n\n    print(tcp_set_nodelay(sock))\n    print(tcp_set_buffer(sock, 65536, 65536))\n\n    num:sent = tcp_send_bytes(sock, buf, 2)\n    num:got = tcp_recv_bytes(sock, buf, 8)\n    print(to_str(sent) + \"/\" + to_str(got) + \"/\" + to_str(buf[0]))\n\n    tcp_close(sock)\n    free buf\n}}\n",
        port
    );

    let (stdout, stderr, code) = run(&source, "");
    let read = server.join().expect("сервер упал");
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(read, 2);
    assert_eq!(stdout, "true\ntrue\n2/2/80\n", "{}", stderr);
}
#[test]
fn строки_join_и_repeat() {
    let (stdout, stderr, code) = run(
        "fc main() -> void {\n    list<str>:parts = list<str>()\n    parts.append(\"a\")\n    parts.append(\"b\")\n    parts.append(\"c\")\n    print(str_join(parts, \", \"))\n    print(str_repeat(\"ab\", 3))\n\n    list<str>:html = list<str>()\n    html.append(\"<ul>\")\n    for item in str_split(\"one,two\", \",\") {\n        html.append(\"<li>\" + item + \"</li>\")\n    }\n    html.append(\"</ul>\")\n    print(str_join(html, \"\"))\n}\n",
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(
        stdout,
        "a, b, c\nababab\n<ul><li>one</li><li>two</li></ul>\n",
        "{}",
        stderr
    );
}

#[test]
fn байтовые_вставки_в_строку() {
    // s += str_char(t, k) и s += "x" дописывают ровно один байт; символ за
    // границей строки не дописывает ничего.
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    str:text = "abc"
    str:out = ""
    num:k = 0
    while k < len(text) {
        if str_char(text, k) == "b" {
            out += "[B]"
        } else {
            out += str_char(text, k)
        }
        k += 1
    }
    out += str_char(text, 10)
    print(out)
    print(len(out))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "a[B]c\n5\n");
}

#[test]
fn join_строк_по_четыре_символа() {
    // Быстрый путь join для элементов ровно из 4 байт писал элемент и
    // разделитель в обратном порядке — строка выходила испорченной.
    let (stdout, stderr, code) = run(
        r#"
fc main() -> void {
    list<str>:parts = list<str>()
    parts.append("1000")
    parts.append("2000")
    parts.append("3000")
    print(str_join(parts, " "))
    print(str_join(parts, ""))
}
"#,
        "",
    );
    assert_eq!(code, 0, "{}", stderr);
    assert_eq!(stdout, "1000 2000 3000\n100020003000\n");
}
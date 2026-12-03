//! Кодогенерация KOR → LLVM IR.
//!
//! Проход один: генератор одновременно вычисляет тип выражения и выдаёт IR,
//! поэтому проверка типов всегда точная, а лишнего обхода AST не требуется.
//!
//! Значения:
//! - `num` → `i64`, `float` → `double`, `bool` → `i1`;
//! - `str` → указатель на `%kor_str` (UTF-8, длина, ёмкость, счётчик ссылок);
//! - `ptr` → указатель на байты блока памяти;
//! - `none` → `null`.

use std::collections::HashMap;
use std::collections::HashSet;
use std::fmt::Write as _;

use crate::ast::{BinOp, Block, Expr, FuncDecl, Param, Program, Stmt, UnOp};
use crate::errors::{ErrorKind, KorError};
use crate::lexer::UNITS;
use crate::runtime::{runtime_module, Target};
use crate::types::Type;

/// Литерал double для LLVM IR: там нужна точка в мантиссе (`1.0e-6`, а не `1e-6`).
fn float_literal(value: f64) -> String {
    let mut text = format!("{:?}", value);
    match text.find('e') {
        Some(position) => {
            if !text[..position].contains('.') {
                text.insert_str(position, ".0");
            }
        }
        None => {
            if !text.contains('.') {
                text.push_str(".0");
            }
        }
    }
    text
}

/// Постоянное логическое значение выражения, если оно известно на компиляции.
fn const_bool(expr: &Expr) -> Option<bool> {
    match expr {
        Expr::Bool { value, .. } => Some(*value),
        Expr::Unary {
            op: UnOp::Not,
            operand,
            ..
        } => const_bool(operand).map(|value| !value),
        Expr::Binary {
            op, left, right, ..
        } => match op {
            BinOp::And => match (const_bool(left), const_bool(right)) {
                (Some(a), Some(b)) => Some(a && b),
                _ => None,
            },
            BinOp::Or => match (const_bool(left), const_bool(right)) {
                (Some(a), Some(b)) => Some(a || b),
                _ => None,
            },
            BinOp::Eq | BinOp::Ne | BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge => {
                match (literal_int(left), literal_int(right)) {
                    (Some(a), Some(b)) => Some(match op {
                        BinOp::Eq => a == b,
                        BinOp::Ne => a != b,
                        BinOp::Lt => a < b,
                        BinOp::Le => a <= b,
                        BinOp::Gt => a > b,
                        _ => a >= b,
                    }),
                    _ => None,
                }
            }
            _ => None,
        },
        _ => None,
    }
}

/// Свёртка арифметики и сравнений над целыми литералами: меньше IR для clang.
fn fold_numeric(op: BinOp, left: &Expr, right: &Expr) -> Option<Value> {
    let a = literal_int(left)?;
    let b = literal_int(right)?;
    let value = match op {
        BinOp::Add => a.wrapping_add(b),
        BinOp::Sub => a.wrapping_sub(b),
        BinOp::Mul => a.wrapping_mul(b),
        BinOp::Shl => a.wrapping_shl(b as u32),
        BinOp::Shr => a.wrapping_shr(b as u32),
        BinOp::BitAnd => a & b,
        BinOp::BitOr => a | b,
        BinOp::BitXor => a ^ b,
        BinOp::Eq | BinOp::Ne | BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge => {
            let flag = match op {
                BinOp::Eq => a == b,
                BinOp::Ne => a != b,
                BinOp::Lt => a < b,
                BinOp::Le => a <= b,
                BinOp::Gt => a > b,
                _ => a >= b,
            };
            return Some(Value {
                ty: Type::Bool,
                code: if flag { "true".to_string() } else { "false".to_string() },
                owned: false,
            });
        }
        // Деление и остаток не сворачиваем: деление на ноль обязан ловить рантайм.
        _ => return None,
    };
    Some(Value {
        ty: Type::Num,
        code: value.to_string(),
        owned: false,
    })
}

/// Целочисленный литерал в выражении, если это он: `42`, `-7`.
fn literal_int(expr: &Expr) -> Option<i64> {
    match expr {
        Expr::Num { value, unit: None, .. } => Some(*value),
        Expr::Unary {
            op: UnOp::Neg,
            operand,
            ..
        } => match &**operand {
            Expr::Num { value, unit: None, .. } => Some(-*value),
            _ => None,
        },
        _ => None,
    }
}

/// Тип значения в IR.
fn ir_type(ty: &Type) -> String {
    match ty {
        Type::Num | Type::U64 | Type::U8 | Type::I8 | Type::U16 | Type::U32 | Type::I32 | Type::Usize => "i64".to_string(),
        Type::Float => "double".to_string(),
        Type::Bool => "i1".to_string(),
        Type::Str | Type::Ptr | Type::PtrOf(_) | Type::None => "ptr".to_string(),
        // Список и словарь — указатели на структуру в куче.
        Type::List(_) | Type::Dict(_) => "ptr".to_string(),
        // Пользовательская структура — именованный тип LLVM, лежит локально.
        Type::Struct(name) => format!("%struct.{}", name),
        Type::Enum(_) => "i64".to_string(),
        Type::Func(_, _) | Type::FuncAny => "ptr".to_string(),
        Type::Void => "void".to_string(),
    }
}

/// Вид элемента контейнера — то, что рантайм знает о содержимом.
fn element_kind(ty: &Type) -> i64 {
    match ty {
        Type::Num => 0,
        Type::Float => 1,
        Type::Str => 2,
        Type::Bool => 3,
        Type::None => 4,
        _ => 0,
    }
}

/// Локальная переменная.
#[derive(Debug, Clone)]
struct Local {
    slot: String,
    ty: Type,
    /// `const` — присваивание запрещено.
    constant: bool,
}

/// Область видимости.
struct Scope {
    vars: HashMap<String, Local>,
    /// Слоты переменных, которые владеют памятью (строки, списки, словари):
    /// их нужно освободить при выходе из области.
    ref_locals: Vec<(String, Type)>,
}

/// Значение выражения.
struct Value {
    ty: Type,
    code: String,
    /// Значение владеет памятью строки (её нужно освободить в конце утверждения).
    owned: bool,
}

/// Сигнатура функции.
#[derive(Clone)]
struct Signature {
    params: Vec<(String, Type)>,
    return_type: Type,
}

/// Контекст цикла — куда прыгать по break и continue.
#[derive(Clone)]
struct LoopInfo {
    break_label: String,
    continue_label: String,
    /// Сколько областей видимости оставить при выходе из цикла.
    scope_depth: usize,
    /// Сколько try-обработчиков было активно на входе в цикл: при break и
    /// continue обработчики, поставленные внутри тела, нужно снять.
    handler_depth: usize,
    /// Метка цикла: `outer: while ...` — для `break outer`.
    label: Option<String>,
}

/// Поднятые в регистры поля списка: на входе в цикл загружаются один раз.
#[derive(Clone)]
struct ListHoist {
    items: String,
    len: String,
}

/// Генератор LLVM IR.
pub struct Emitter<'a> {
    file: &'a str,
    globals: String,
    global_counter: usize,
    functions: String,
    /// Типы структур: имя → поля в порядке объявления.
    structs: HashMap<String, Vec<(String, Type)>>,
    signatures: HashMap<String, Signature>,

    // Состояние текущей функции.
    body: String,
    indent: usize,
    allocas: Vec<String>,
    scopes: Vec<Scope>,
    slot_counter: usize,
    reg_counter: usize,
    label_counter: usize,
    func_index: usize,
    temps: Vec<(String, Type)>,
    loops: Vec<LoopInfo>,
    terminated: bool,
    current_function: String,
    /// Программа запускает потоки — пул строк обязан брать глобальную блокировку.
    uses_threads: bool,
    /// Кодоген сослался на !0 (маловероятная ветка) — метаданные нужны модулю.
    needs_prof: bool,
    /// Списки, чьи items/len подняты в регистры на входе в цикл.
    hoists: Vec<HashMap<String, ListHoist>>,
    /// Списки, которые могут измениться под другим именем (переприсваивание,
    /// передача в вызов, возврат): для них поднимать items/len нельзя.
    escaped: HashSet<String>,
    /// Перечисления: имя → варианты в порядке объявления.
    enums: HashMap<String, Vec<String>>,
    /// Счётчик лямбд: уникальные имена функций.
    lambda_counter: usize,
    /// Сейчас генерируется тело лямбды: внешние переменные не видны.
    in_lambda: bool,
    /// Целевая платформа: на Windows у `_setjmp` второй аргумент — адрес кадра.
    target: Target,
    /// Сколько try-обработчиков активно на текущем пути исполнения.
    handler_depth: usize,
    /// `level_mem := manual`: автоматическое освобождение выключено.
    manual: bool,
    /// Ссылочные ячейки, объявленные в текущей функции: по этому списку
    /// `except` освобождает то, что успело создаться внутри `try`.
    declared_refs: Vec<(String, Type)>,
}

/// Генерирует модуль LLVM IR для программы.
pub fn generate(program: &Program, file: &str, target: Target) -> Result<String, KorError> {
    let mut emitter = Emitter {
        file,
        globals: String::new(),
        global_counter: 0,
        functions: String::new(),
        structs: HashMap::new(),
        signatures: HashMap::new(),
        body: String::new(),
        indent: 1,
        allocas: Vec::new(),
        scopes: Vec::new(),
        slot_counter: 0,
        reg_counter: 0,
        label_counter: 0,
        func_index: 0,
        temps: Vec::new(),
        loops: Vec::new(),
        terminated: false,
        current_function: String::new(),
        uses_threads: false,
        needs_prof: false,
        hoists: Vec::new(),
        escaped: HashSet::new(),
        target,
        enums: program
            .enums
            .iter()
            .map(|declaration| (declaration.name.clone(), declaration.variants.clone()))
            .collect(),
        handler_depth: 0,
        lambda_counter: 0,
        in_lambda: false,
        manual: program.mem_level.as_deref() == Some("manual"),
        declared_refs: Vec::new(),
    };

    for declaration in &program.functions {
        emitter.signatures.insert(
            declaration.name.clone(),
            Signature {
                params: declaration
                    .params
                    .iter()
                    .map(|p| (p.name.clone(), p.ty.clone()))
                    .collect(),
                return_type: declaration.return_type.clone(),
            },
        );
    }

    if !emitter.signatures.contains_key("main") {
        return Err(KorError::compile("В программе нет точки входа")
            .in_file(file)
            .hint("Добавь функцию fc main() -> void { ... } — с неё начинается выполнение."));
    }

    // Структуры: карта имя → поля. Имя структуры не должно совпадать
    // с именем функции: иначе `Point(...)` невозможно однозначно разобрать.
    for declaration in &program.structs {
        if emitter.structs.contains_key(&declaration.name) {
            return Err(KorError::compile(format!(
                "Структура {} уже объявлена",
                declaration.name
            ))
            .at(declaration.line)
            .in_file(file)
            .hint("Имя структуры должно быть уникальным в программе."));
        }
        if emitter.signatures.contains_key(&declaration.name) {
            return Err(KorError::compile(format!(
                "Имя структуры {} совпадает с именем функции",
                declaration.name
            ))
            .at(declaration.line)
            .in_file(file)
            .hint("Переименуй структуру или функцию: конструктор и вызов функции пишутся одинаково."));
        }
        emitter
            .structs
            .insert(declaration.name.clone(), declaration.fields.clone());
    }

    // Объявления типов структур — до функций, которые их используют.
    let mut struct_types = String::new();
    for declaration in &program.structs {
        let fields: Vec<String> = declaration
            .fields
            .iter()
            .map(|(_, ty)| ir_type(ty))
            .collect();
        let _ = writeln!(
            struct_types,
            "%struct.{} = type {{ {} }}",
            declaration.name,
            fields.join(", ")
        );
    }
    if !struct_types.is_empty() {
        struct_types.push('\n');
    }

    // Имя исходного файла — рантайм показывает его в сообщениях об ошибках.
    let mut file_bytes = file.as_bytes().to_vec();
    file_bytes.push(0);
    let file_size = file_bytes.len();
    let file_escaped: String = file_bytes.iter().map(|b| format!("\\{:02X}", b)).collect();
    let mut globals = format!(
        "@.kor.file = private unnamed_addr constant [{} x i8] c\"{}\"\n",
        file_size, file_escaped
    );
    globals.push_str(&emitter.globals);
    emitter.globals = globals;

    for declaration in &program.functions {
        emitter.emit_function(declaration)?;
    }

    let mut out = String::new();
    let _ = writeln!(out, "; Сгенерировано korc — компилятор языка KOR 0.22");
    let _ = writeln!(out, "source_filename = \"{}\"", file);
    let _ = writeln!(out, "target triple = \"{}\"", target.triple());
    let _ = writeln!(out);
    // setjmp/longjmp — основа try/except: ошибка рантайма не «возвращает
    // флаг», а откатывает стек до except. На Windows у _setjmp есть второй
    // аргумент (адрес кадра), поэтому объявления платформенные.
    match target {
        Target::Windows => {
            out.push_str("declare i32 @_setjmp(ptr, ptr) returns_twice\n");
            out.push_str("declare ptr @llvm.frameaddress.p0(i32)\n");
        }
        Target::Linux => {
            out.push_str("declare i32 @_setjmp(ptr) returns_twice\n");
        }
    }
    let _ = writeln!(out);
    out.push_str(&runtime_module(target));
    out.push_str(&emitter.globals);
    out.push_str(&struct_types);
    out.push_str(&emitter.functions);
    // Флаг для пула строк: однопоточная программа не платит за атомарные
    // операции. Определение обязано быть здесь, в сгенерированном модуле:
    // в containers.ll для него остаётся только вызов, а clang не может
    // свернуть его в константу раньше времени.
    let threaded = if emitter.uses_threads { 1 } else { 0 };
    let _ = writeln!(
        out,
        "define i32 @kor_runtime_threaded() alwaysinline {{\nentry:\n  ret i32 {}\n}}",
        threaded
    );
    // Режим памяти: 1 — manual (счётчик ссылок не освобождает), 0 — auto.
    let manual = if emitter.manual { 1 } else { 0 };
    let _ = writeln!(
        out,
        "define i32 @kor_memory_manual() alwaysinline {{\nentry:\n  ret i32 {}\n}}",
        manual
    );
    // Проверки границ ветвятся в холодный путь: без весов LLVM считает обе
    // ветки равными и держит вызов с сообщением об ошибке прямо в цикле.
    if emitter.needs_prof {
        let _ = writeln!(out, "!0 = !{{!\"branch_weights\", i32 1000000, i32 1}}");
    }
    // На Windows longjmp из try/except разматывает стек через RtlUnwindEx,
    // которому нужен .pdata у каждого кадра: у функции без uwtable его нет,
    // и программа падает ровно в момент ошибки. Проставляем атрибут всему
    // модулю разом, чтобы дыра не вернулась с новым встроенным .ll.
    let fixed = ensure_uwtable(out);
    if let Some(line) = fixed
        .lines()
        .find(|line| line.starts_with("define ") && !line.contains("uwtable"))
    {
        return Err(KorError::compile(format!(
            "Внутренняя ошибка: функция без uwtable в модуле: {}",
            line
        )));
    }
    Ok(fixed)
}

/// Добавляет `uwtable` каждой функции модуля, у которой его нет.
fn ensure_uwtable(module: String) -> String {
    let mut fixed = String::with_capacity(module.len() + 128);
    for line in module.split_inclusive('\n') {
        let trimmed = line.trim_end();
        if line.starts_with("define ") && trimmed.ends_with('{') && !line.contains("uwtable") {
            if let Some(position) = line.rfind(" {") {
                fixed.push_str(&line[..position]);
                fixed.push_str(" uwtable");
                fixed.push_str(&line[position..]);
                continue;
            }
        }
        fixed.push_str(line);
    }
    fixed
}

impl<'a> Emitter<'a> {
    // --- служебное -------------------------------------------------------

    fn error(&self, kind: ErrorKind, message: impl Into<String>, line: usize) -> KorError {
        KorError::new(kind, message).at(line).in_file(self.file)
    }

    fn line(&mut self, text: &str) {
        for _ in 0..self.indent {
            self.body.push_str("  ");
        }
        self.body.push_str(text);
        self.body.push('\n');
    }

    fn label(&mut self, hint: &str) -> String {
        self.label_counter += 1;
        format!("{}.{}", hint, self.label_counter)
    }

    fn reg(&mut self) -> String {
        self.reg_counter += 1;
        format!("%r{}", self.reg_counter)
    }

    /// Новый слот (alloca) — для переменных и значений, живущих между блоками.
    fn slot(&mut self, ty: Type) -> String {
        self.slot_counter += 1;
        let name = format!("v{}_{}", self.func_index, self.slot_counter);
        let ir = ir_type(&ty);
        self.allocas.push(format!("  %{} = alloca {}\n", name, ir));
        // Ссылочные ячейки начинаются с null: если ошибка в try оборвёт
        // объявление на середине, при выходе из функции release(null) — no-op,
        // а не освобождение мусора из незаполненной ячейки.
        if ty.is_reference() {
            self.allocas
                .push(format!("  store ptr null, ptr %{}\n", name));
        }
        name
    }

    fn lookup(&self, name: &str, line: usize) -> Result<Local, KorError> {
        for scope in self.scopes.iter().rev() {
            if let Some(local) = scope.vars.get(name) {
                return Ok(local.clone());
            }
        }
        Err(self
            .error(
                ErrorKind::Compile,
                format!("Неизвестная переменная: {}", name),
                line,
            )
            .hint("Переменная должна быть объявлена раньше, в текущей или внешней области видимости."))
    }

    /// Поля структуры по имени; неизвестная структура — понятная ошибка.
    fn struct_fields(&self, name: &str, line: usize) -> Result<Vec<(String, Type)>, KorError> {
        match self.structs.get(name) {
            Some(fields) => Ok(fields.clone()),
            None => Err(self
                .error(
                    ErrorKind::Type,
                    format!("Неизвестная структура: {}", name),
                    line,
                )
                .expected("объявленная структура")
                .received(name)
                .hint("Структура объявляется на верхнем уровне: struct Point { num:x num:y }.")),
        }
    }

    /// Индекс и тип поля структуры; неизвестное поле — понятная ошибка.
    fn struct_field(
        &self,
        struct_name: &str,
        field: &str,
        line: usize,
    ) -> Result<(usize, Type), KorError> {
        let fields = self.struct_fields(struct_name, line)?;
        match fields.iter().position(|(known, _)| known == field) {
            Some(index) => Ok((index, fields[index].1.clone())),
            None => {
                let available: Vec<String> =
                    fields.iter().map(|(name, _)| name.clone()).collect();
                let expected = if available.is_empty() {
                    "у структуры нет полей".to_string()
                } else {
                    format!("одно из полей: {}", available.join(", "))
                };
                Err(self
                    .error(
                        ErrorKind::Type,
                        format!("У структуры {} нет поля {}", struct_name, field),
                        line,
                    )
                    .expected(expected)
                    .received(field)
                    .variable(field)
                    .hint("Поле должно быть объявлено в структуре: struct Point { num:x num:y }."))
            }
        }
    }

    fn declare(
        &mut self,
        name: &str,
        ty: Type,
        constant: bool,
        line: usize,
    ) -> Result<String, KorError> {
        if self.scopes.last().expect("область видимости").vars.contains_key(name) {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!("Переменная {} уже объявлена в этой области видимости", name),
                    line,
                )
                .variable(name)
                .hint("Переименуй переменную или убери повторное объявление."));
        }
        let slot = self.slot(ty.clone());
        let scope = self.scopes.last_mut().expect("область видимости");
        if ty.is_reference() {
            scope.ref_locals.push((slot.clone(), ty.clone()));
            self.declared_refs.push((slot.clone(), ty.clone()));
        }
        scope.vars.insert(
            name.to_string(),
            Local {
                slot: slot.clone(),
                ty,
                constant,
            },
        );
        Ok(slot)
    }

    /// Строковая константа в глобальных переменных модуля.
    fn string_global(&mut self, text: &str) -> String {
        self.global_counter += 1;
        let data_name = format!(".kor.str.data.{}", self.global_counter);
        let value_name = format!(".kor.str.{}", self.global_counter);
        let bytes = text.as_bytes();
        let mut raw = bytes.to_vec();
        raw.push(0);
        let size = raw.len();
        let escaped: String = raw.iter().map(|b| format!("\\{:02X}", b)).collect();
        let _ = writeln!(
            self.globals,
            "@{} = private unnamed_addr constant [{} x i8] c\"{}\"",
            data_name, size, escaped
        );
        let _ = writeln!(
            self.globals,
            "@{} = private unnamed_addr constant %kor_str {{ ptr @{}, i64 {}, i64 {}, i64 -1 }}",
            value_name,
            data_name,
            bytes.len(),
            bytes.len()
        );
        format!("@{}", value_name)
    }

    // --- функции ----------------------------------------------------------

    fn emit_function(&mut self, declaration: &FuncDecl) -> Result<(), KorError> {
        // try-обработчики не переживают границу функции: setjmp ставится в
        // теле той же функции, что и except.
        self.handler_depth = 0;
        if matches!(
            declaration.name.as_str(),
            "len" | "sort" | "to_str" | "to_num" | "to_float" | "to_u64" | "to_u8" | "to_i8" | "to_u16" | "to_u32" | "to_i32" | "to_usize" | "read_file" | "write_file" | "append_file" | "file_exists" | "file_size" | "file_lines" | "read_lines" | "remove_file" | "rename_file" | "tcp_connect" | "tcp_send" | "tcp_recv" | "tcp_close" | "tcp_error" | "str_find" | "str_slice" | "str_char" | "str_split" | "str_lower" | "str_trim" | "str_find_from" | "json_quote" | "json_parse_native" | "json_build_native" | "str_join" | "str_repeat" | "thread_start" | "thread_join" | "thread_sleep" | "tcp_listen" | "tcp_accept" | "tcp_set_timeout" | "tcp_send_bytes" | "tcp_recv_bytes" | "tcp_set_nodelay" | "tcp_set_buffer" | "run_capture" | "run_status" | "task_start" | "task_await" | "args" | "env" | "clock_ms" | "clock_us" | "now" | "exit" | "sleep_ms"
        ) {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!("Имя {} занято встроенной функцией", declaration.name),
                    declaration.line,
                )
                .hint("Переименуй функцию: len, sort, to_str, to_num, to_float и файловые функции встроены в язык."));
        }

        // Структура передаётся и возвращается как агрегатное значение LLVM
        // (все поля — машинные слова, ссылок внутри нет).
        if declaration.return_type != Type::Void && !block_returns_value(&declaration.body) {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!(
                        "Функция {} не возвращает значение на всех путях",
                        declaration.name
                    ),
                    declaration.line,
                )
                .expected(declaration.return_type.name())
                .hint("Добавь return в конце функции и во всех ветках, где нужен результат."));
        }

        for parameter in &declaration.params {
            if parameter.ty == Type::FuncAny {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!(
                            "Параметр {} — функция без сигнатуры (fn)",
                            parameter.name
                        ),
                        parameter.line,
                    )
                    .expected("num | float | str | bool | none | ptr | list | dict")
                    .received("fn")
                    .hint("Параметры-функции пока не поддерживаются: вызови лямбду напрямую."));
            }
        }
        let is_main = declaration.name == "main";
        if is_main && !declaration.params.is_empty() {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    "Функция main не принимает аргументов",
                    declaration.line,
                )
                .hint("Точка входа: fc main() -> void { ... }"));
        }

        // Точка входа ничего не возвращает: её результат — код возврата
        // процесса, а не значение для вызывающего.
        if is_main && declaration.return_type != Type::Void {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    "Функция main должна возвращать void",
                    declaration.line,
                )
                .hint("Точка входа: fc main() -> void { ... }"));
        }

        self.body.clear();
        self.allocas.clear();
        self.scopes.clear();
        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });
        self.slot_counter = 0;
        self.reg_counter = 0;
        self.terminated = false;
        self.temps.clear();
        self.current_function = declaration.name.clone();
        self.func_index += 1;
        self.hoists.clear();
        // Списки, которые могут измениться под другим именем: параметры
        // (вызывающий вправе передать один список дважды), переприсваиваемые
        // и передаваемые наружу. Для них items/len в цикле не поднимаются.
        self.escaped = escaped_lists(&declaration.body);
        for parameter in &declaration.params {
            if parameter.ty.is_reference() {
                self.escaped.insert(parameter.name.clone());
            }
        }

        // Программа переключает консоль на UTF-8, чтобы русский текст печатался
        // читаемо в однобайтовой консоли Windows.
        if is_main {
            self.line("call void @kor_console_init()");
        }

        // Параметры занимают первые слоты: значение копируется в ячейку памяти.
        let mut param_slots: Vec<String> = Vec::new();
        for parameter in &declaration.params {
            let ty = parameter.ty.clone();
            let slot = self.slot(ty.clone());
            param_slots.push(slot.clone());
            self.scopes[0].vars.insert(
                parameter.name.clone(),
                Local {
                    slot: slot.clone(),
                    ty: ty.clone(),
                    constant: false,
                },
            );
            if ty.is_reference() {
                // Параметр — заимствованная ссылка: callee берёт своё владение.
                // Если параметр нигде не переприсваивается, владение не нужно:
                // аргумент живёт у вызывающего весь вызов. Это снимает
                // retain/release с каждого вызова и, что важнее, не мешает
                // оптимизатору сворачивать линейную рекурсию в цикл.
                if block_rebinds(&declaration.body, &parameter.name) {
                    self.scopes[0].ref_locals.push((slot.clone(), ty.clone()));
                    let reg = self.reg();
                    self.line(&format!("{} = load ptr, ptr %{}", reg, slot));
                    self.emit_retain(&ty, &reg);
                }
            }
        }

        // Тело функции.
        let terminated = self.emit_block(&declaration.body)?;

        // Если тело уже завершилось return, эпилог недостижим: дописывать
        // освобождения после ret нельзя — LLVM такое не пропустит.
        if !terminated {
            // Освобождение строковых параметров при нормальном выходе.
            self.emit_scope_releases();

            if is_main {
                self.line("call void @kor_report_leaks(ptr @.kor.file)");
                self.line("call void @kor_console_restore()");
                self.line("ret i32 0");
            } else if declaration.return_type == Type::Void {
                self.line("ret void");
            } else {
                let zero = match declaration.return_type {
                    Type::Num => "0".to_string(),
                    Type::Float => "0.0".to_string(),
                    Type::Bool => "false".to_string(),
                    _ => "null".to_string(),
                };
                self.line(&format!("ret {} {}", ir_type(&declaration.return_type), zero));
            }
        }

        let mut params: Vec<String> = declaration
            .params
            .iter()
            .enumerate()
            .map(|(index, p)| format!("{} %arg{}", ir_type(&p.ty), index))
            .collect();
        if is_main {
            params = vec!["i32 %argc".to_string(), "ptr %argv".to_string()];
        }

        // Копируем аргументы в ячейки памяти.
        for (index, parameter) in declaration.params.iter().enumerate() {
            self.allocas.push(format!(
                "  store {} %arg{}, ptr %{}\n",
                ir_type(&parameter.ty),
                index,
                param_slots[index]
            ));
        }

        let body = std::mem::take(&mut self.body);
        let allocas = std::mem::take(&mut self.allocas);

        let name = if is_main {
            "main".to_string()
        } else {
            format!("kor_{}", declaration.name)
        };
        let return_type = if is_main {
            "i32".to_string()
        } else {
            ir_type(&declaration.return_type).to_string()
        };

        let mut text = if is_main {
            format!("define {} @{}({}) uwtable {{\n", return_type, name, params.join(", "))
        } else if block_calls(&declaration.body, &declaration.name) {
            // Рекурсивную функцию не заставляем инлайнить: инлайн-копия мешает
            // LLVM свернуть линейную рекурсию в цикл, и вызов уходит в глубину
            // стека вместо одного прохода.
            format!("define {} @{}({}) noinline uwtable {{\n", return_type, name, params.join(", "))
        } else {
            format!("define {} @{}({}) alwaysinline uwtable {{\n", return_type, name, params.join(", "))
        };
        text.push_str("entry:\n");
        if is_main {
            text.push_str("  store i32 %argc, ptr @kor_argc\n");
            text.push_str("  store ptr %argv, ptr @kor_argv\n");
        }
        for alloca in &allocas {
            text.push_str(alloca);
        }
        text.push_str("  br label %bb0\n");
        text.push_str("bb0:\n");
        text.push_str(&body);
        text.push_str("}\n\n");
        self.functions.push_str(&text);
        Ok(())
    }

    // --- блоки и утверждения ---------------------------------------------

    /// Генерирует блок. Возвращает true, если блок завершился оператором return.
    fn emit_block(&mut self, block: &Block) -> Result<bool, KorError> {
        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });
        let mut terminated = false;
        for statement in &block.statements {
            if terminated {
                break;
            }
            terminated = self.emit_statement(statement)?;
        }
        if !terminated {
            self.emit_scope_releases();
        }
        self.scopes.pop();
        Ok(terminated)
    }

    /// Освобождает строки и контейнеры текущей области видимости.
    fn emit_scope_releases(&mut self) {
        let slots = match self.scopes.last() {
            Some(scope) => scope.ref_locals.clone(),
            None => return,
        };
        for (slot, ty) in slots.iter().rev() {
            self.emit_slot_release(slot, ty);
        }
    }

    /// Освобождает ячейку и обнуляет её. Обнуление обязательно: после
    /// `longjmp` в `except` освобождать приходится и то, что уже освободил
    /// обычный выход из вложенной области, — null делает release безопасным.
    fn emit_slot_release(&mut self, slot: &str, ty: &Type) {
        self.emit_slot_release_volatile(slot, ty, false);
    }

    /// `volatile` нужен только cleanup-у в `except`: значение обязано лежать
    /// в памяти. Иначе SROA уносит ячейку в SSA-регистр, а после longjmp
    /// регистр содержит мусор — освободили бы не тот указатель. Одного
    /// volatile-чтения хватает, чтобы LLVM оставила ячейку в памяти целиком,
    /// поэтому остальные переменные по-прежнему живут в регистрах.
    fn emit_slot_release_volatile(&mut self, slot: &str, ty: &Type, volatile: bool) {
        let reg = self.reg();
        let qualifier = if volatile { "volatile " } else { "" };
        self.line(&format!(
            "{} = load {}ptr, ptr %{}",
            reg, qualifier, slot
        ));
        self.emit_release(ty, &reg);
        self.line(&format!(
            "store {}ptr null, ptr %{}",
            qualifier, slot
        ));
    }

    /// Освобождает переменные всех областей, начиная с глубины depth.
    /// Нужно при break/continue: выходим из вложенных блоков досрочно.
    fn emit_releases_above(&mut self, depth: usize) {
        let scopes: Vec<Vec<(String, Type)>> = self
            .scopes
            .iter()
            .skip(depth)
            .map(|scope| scope.ref_locals.clone())
            .collect();
        for slots in scopes.iter().rev() {
            for (slot, ty) in slots.iter().rev() {
                self.emit_slot_release(slot, ty);
            }
        }
    }

    /// Цикл-цель для break/continue: с меткой — по имени, без метки — ближайший.
    fn loop_target(
        &self,
        label: Option<&str>,
        what: &str,
        line: usize,
    ) -> Result<LoopInfo, KorError> {
        match label {
            Some(name) => self
                .loops
                .iter()
                .rev()
                .find(|info| info.label.as_deref() == Some(name))
                .cloned()
                .ok_or_else(|| {
                    self.error(
                        ErrorKind::Compile,
                        format!("Нет цикла с меткой {}", name),
                        line,
                    )
                    .expected(format!("{} метка_цикла", what))
                    .received(name)
                    .hint("Метка ставится перед циклом: outer: while ... { break outer }")
                }),
            None => self.loops.last().cloned().ok_or_else(|| {
                self.error(ErrorKind::Compile, format!("{} вне цикла", what), line)
                    .hint(format!("{} работает только внутри while или for.", what))
            }),
        }
    }

    /// Снимает try-обработчики, в которые управление уже не вернётся:
    /// `keep` — сколько остаётся (обработчики циклов снаружи).
    fn pop_handlers(&mut self, keep: usize) {
        while self.handler_depth > keep {
            self.line("call void @kor_try_pop()");
            self.handler_depth -= 1;
        }
    }

    /// Освобождает строки и контейнеры всех областей видимости (выход из функции).
    fn emit_all_scope_releases(&mut self) {
        let scopes: Vec<Vec<(String, Type)>> = self
            .scopes
            .iter()
            .map(|scope| scope.ref_locals.clone())
            .collect();
        for slots in scopes.iter().rev() {
            for (slot, ty) in slots.iter().rev() {
                self.emit_slot_release(slot, ty);
            }
        }
    }

    /// Увеличивает счётчик ссылок значения ссылочного типа.
    fn emit_retain(&mut self, ty: &Type, code: &str) {
        if self.manual {
            return;
        }
        match ty {
            Type::Str => self.line(&format!("call void @kor_str_retain(ptr {})", code)),
            Type::List(_) => self.line(&format!("call void @kor_list_retain(ptr {})", code)),
            Type::Dict(_) => self.line(&format!("call void @kor_dict_retain(ptr {})", code)),
            _ => {}
        }
    }

    /// Уменьшает счётчик ссылок значения ссылочного типа.
    fn emit_release(&mut self, ty: &Type, code: &str) {
        if self.manual {
            return;
        }
        match ty {
            Type::Str => self.line(&format!("call void @kor_str_release(ptr {})", code)),
            Type::List(_) => self.line(&format!("call void @kor_list_release(ptr {})", code)),
            Type::Dict(_) => self.line(&format!("call void @kor_dict_release(ptr {})", code)),
            _ => {}
        }
    }

    /// Освобождает временные значения (строки, контейнеры) текущего утверждения.
    fn release_temps(&mut self) {
        let temps = std::mem::take(&mut self.temps);
        for (code, ty) in temps {
            self.emit_release(&ty, &code);
        }
    }

    fn emit_statement(&mut self, statement: &Stmt) -> Result<bool, KorError> {
        match statement {
            Stmt::VarDecl {
                ty,
                name,
                value,
                constant,
                line,
            } => {
                // `fn:f = lambda(...)` — сигнатура выводится из значения.
                let ty = if *ty == Type::FuncAny {
                    match value {
                        Expr::Lambda {
                            params,
                            return_type,
                            ..
                        } => Type::Func(
                            params
                                .iter()
                                .map(|parameter| parameter.ty.clone())
                                .collect(),
                            Box::new(return_type.clone()),
                        ),
                        Expr::Var { name: function, .. } => {
                            if let Ok(existing) = self.lookup(function, *line) {
                                match existing.ty {
                                    Type::Func(params, ret) => Type::Func(params, ret),
                                    other => {
                                        return Err(self
                                            .error(
                                                ErrorKind::Type,
                                                format!(
                                                    "{} — не функция, а {}",
                                                    function,
                                                    other.name()
                                                ),
                                                *line,
                                            )
                                            .expected("функция")
                                            .received(other.name()))
                                    }
                                }
                            } else {
                                match self.signatures.get(function) {
                                    Some(signature) => Type::Func(
                                        signature
                                            .params
                                            .iter()
                                            .map(|(_, ty)| ty.clone())
                                            .collect(),
                                        Box::new(signature.return_type.clone()),
                                    ),
                                    None => {
                                        return Err(self
                                            .error(
                                                ErrorKind::Compile,
                                                format!(
                                                    "fn требует лямбду или имя функции, а не {}",
                                                    function
                                                ),
                                                *line,
                                            )
                                            .expected("lambda(...) или имя функции")
                                            .received(function.clone())
                                            .hint("Пример: fn:twice = lambda(num:x) -> num { return x * 2 }"))
                                    }
                                }
                            }
                        }
                        other => {
                            return Err(self
                                .error(
                                    ErrorKind::Compile,
                                    "fn принимает только лямбду или имя функции",
                                    other.line(),
                                )
                                .expected("lambda(...) или имя функции")
                                .received("выражение"));
                        }
                    }
                } else {
                    ty.clone()
                };
                // Структура должна быть объявлена: иначе alloca ссылалась бы
                // на несуществующий тип LLVM.
                if let Type::Struct(struct_name) = &ty {
                    self.struct_fields(struct_name, *line)?;
                }
                let slot = self.declare(name, ty.clone(), *constant, *line)?;
                let value = if let Expr::Input { .. } = value {
                    self.emit_input(ty.clone(), *line)?
                } else {
                    let value = self.emit_expr_as(value, &ty)?;
                    if value.ty != ty {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!(
                                    "Значение типа {} нельзя присвоить переменной типа {}",
                                    value.ty.name(),
                                    ty.name()
                                ),
                                *line,
                            )
                            .expected(ty.name())
                            .received(value.ty.name())
                            .variable(name)
                            .hint("В KOR типы не приводятся автоматически: num и float — разные типы."));
                    }
                    value
                };

                if value.ty.is_reference() {
                    self.emit_retain(&value.ty, &value.code);
                    if value.owned {
                        self.temps.push((value.code.clone(), value.ty.clone()));
                    }
                }
                self.line(&format!(
                    "store {} {}, ptr %{}",
                    ir_type(&value.ty),
                    value.code,
                    slot
                ));
                self.release_temps();
                Ok(false)
            }

            Stmt::Assign {
                name,
                value,
                line,
            } => {
                let local = self.lookup(name, *line)?;
                if local.constant {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            format!("Переменная {} объявлена как const", name),
                            *line,
                        )
                        .variable(name)
                        .hint("Убери const при объявлении, если значение должно меняться."));
                }
                if matches!(local.ty, Type::Func(_, _)) {
                    let expected = local.ty.clone();
                    let value = self.emit_function_value(value, &expected, *line)?;
                    self.line(&format!("store ptr {}, ptr %{}", value.code, local.slot));
                    return Ok(false);
                }
                // `text = text + ...` — дописываем на месте, без retain левого.
                if local.ty == Type::Str {
                    if let Expr::Binary { op: BinOp::Add, left: left_expr, right, .. } = value {
                        if let Expr::Var { name: left_name, .. } = left_expr.as_ref() {
                            if left_name == name {
                                // `s += a + b + c` дописываем по кускам: иначе
                                // сначала строится временная строка a+b+c, а
                                // потом копируется в s (лишняя аллокация на
                                // каждый кусок). Конкатенация ассоциативна.
                                let mut pieces = Vec::new();
                                flatten_string_add(right, &mut pieces);
                                let mut current = self.reg();
                                self.line(&format!("{} = load ptr, ptr %{}", current, local.slot));
                                for piece in pieces {
                                    if let Some(result) =
                                        self.try_emit_char_append(piece, &current, *line)?
                                    {
                                        self.line(&format!(
                                            "store ptr {}, ptr %{}",
                                            result, local.slot
                                        ));
                                        current = result;
                                        continue;
                                    }
                                    let part = self.emit_expr(piece)?;
                                    if part.ty != Type::Str {
                                        return Err(self
                                            .error(ErrorKind::Type, "К строке можно прибавить только строку", *line)
                                            .expected("str")
                                            .received(part.ty.name()));
                                    }
                                    let result = self.reg();
                                    self.line(&format!(
                                        "{} = call ptr @kor_str_concat_fast(ptr {}, ptr {})",
                                        result, current, part.code
                                    ));
                                    self.line(&format!("store ptr {}, ptr %{}", result, local.slot));
                                    if part.owned {
                                        // Кусок уже скопирован: освобождаем сразу
                                        // в этом же блоке (иначе внутри ветки if
                                        // release уедет в блок после ветки).
                                        self.emit_release(&part.ty, &part.code);
                                    }
                                    current = result;
                                }
                                return Ok(false);
                            }
                        }
                    }
                }

                // `x = in` — читаем значение того же типа, что у переменной:
                // так удобно набирать данные в цикле.
                let value = if let Expr::Input { .. } = value {
                    self.emit_input(local.ty.clone(), *line)?
                } else {
                    self.emit_expr_as(value, &local.ty)?
                };
                if value.ty != local.ty {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Значение типа {} нельзя присвоить переменной типа {}",
                                value.ty.name(),
                                local.ty.name()
                            ),
                            *line,
                        )
                        .expected(local.ty.name())
                        .received(value.ty.name())
                        .variable(name)
                        .hint("В KOR типы не приводятся автоматически: num и float — разные типы."));
                }
                if local.ty.is_reference() {
                    let old = self.reg();
                    self.line(&format!("{} = load ptr, ptr %{}", old, local.slot));
                    self.emit_release(&local.ty, &old);
                    self.emit_retain(&value.ty, &value.code);
                    if value.owned {
                        self.temps.push((value.code.clone(), value.ty.clone()));
                    }
                }
                self.line(&format!(
                    "store {} {}, ptr %{}",
                    ir_type(&local.ty),
                    value.code,
                    local.slot
                ));
                self.release_temps();
                Ok(false)
            }

            Stmt::IndexAssign {
                name,
                index,
                value,
                line,
            } => {
                let local = self.lookup(name, *line)?;
                let handle = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", handle, local.slot));
                match local.ty.clone() {
                    Type::Ptr => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс блока памяти должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }

                        let value = self.emit_expr(value)?;
                        if value.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "В блок памяти можно записать только целое число",
                                    *line,
                                )
                                .expected("num")
                                .received(value.ty.name())
                                .variable(name));
                        }

                        self.line(&format!(
                            "call void @kor_ptr_store(ptr {}, i64 {}, i64 {}, ptr @.kor.file, i32 {})",
                            handle, index.code, value.code, line
                        ));
                    }
                    Type::PtrOf(element) => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс массива должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }
                        let value = self.emit_expr_as(value, &element)?;
                        if value.ty != *element {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "Массив хранит {}, а присвоено {}",
                                        element.name(),
                                        value.ty.name()
                                    ),
                                    *line,
                                )
                                .expected(element.name())
                                .received(value.ty.name())
                                .variable(name));
                        }
                        let offset = self.reg();
                        self.line(&format!(
                            "{} = mul i64 {}, {}",
                            offset,
                            index.code,
                            element.element_size()
                        ));
                        let address = self.reg();
                        self.line(&format!(
                            "{} = getelementptr i8, ptr {}, i64 {}",
                            address, handle, offset
                        ));
                        match &*element {
                            Type::U8 => {
                                let narrow = self.reg();
                                self.line(&format!("{} = trunc i64 {} to i8", narrow, value.code));
                                self.line(&format!("store i8 {}, ptr {}", narrow, address));
                            }
                            Type::U16 => {
                                let narrow = self.reg();
                                self.line(&format!("{} = trunc i64 {} to i16", narrow, value.code));
                                self.line(&format!("store i16 {}, ptr {}", narrow, address));
                            }
                            Type::I32 => {
                                let narrow = self.reg();
                                self.line(&format!("{} = trunc i64 {} to i32", narrow, value.code));
                                self.line(&format!("store i32 {}, ptr {}", narrow, address));
                            }
                            _ => {
                                self.line(&format!(
                                    "store {} {}, ptr {}",
                                    ir_type(&element),
                                    value.code,
                                    address
                                ));
                            }
                        }
                    }
                    Type::List(element) => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num && index.ty != Type::U64 {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс списка должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }
                        let value = self.emit_expr(value)?;
                        if value.ty != *element {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "Список {} хранит значения типа {}, а присвоено {}",
                                        name,
                                        element.name(),
                                        value.ty.name()
                                    ),
                                    *line,
                                )
                                .expected(element.name())
                                .received(value.ty.name())
                                .variable(name));
                        }
                        let word = self.value_to_word(&value);
                        if *element == Type::Num {
                            self.emit_list_num_set(Some(name), &handle, &index.code, &word, *line);
                        } else {
                            self.line(&format!(
                                "call void @kor_list_set(ptr {}, i64 {}, i64 {}, ptr @.kor.file, i32 {})",
                                handle, index.code, word, line
                            ));
                        }
                    }
                    Type::Dict(element) => {
                        let key = self.emit_expr(index)?;
                        if key.ty != Type::Str {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Ключ словаря должен быть строкой",
                                    *line,
                                )
                                .expected("str")
                                .received(key.ty.name())
                                .variable(name));
                        }
                        let value = self.emit_expr(value)?;
                        if value.ty != *element {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "Словарь {} хранит значения типа {}, а присвоено {}",
                                        name,
                                        element.name(),
                                        value.ty.name()
                                    ),
                                    *line,
                                )
                                .expected(element.name())
                                .received(value.ty.name())
                                .variable(name));
                        }
                        let word = self.value_to_word(&value);
                        self.line(&format!(
                            "call void @kor_dict_set(ptr {}, ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                            handle, key.code, word, line
                        ));
                    }
                    other => {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!(
                                    "Индексировать можно ptr, list и dict, а {} — {}",
                                    name,
                                    other.name()
                                ),
                                *line,
                            )
                            .expected("ptr | list | dict")
                            .received(other.name())
                            .variable(name)
                            .hint("Указатель создаётся так: ptr:data = alloc(128)"));
                    }
                }
                self.release_temps();
                Ok(false)
            }

            Stmt::FieldAssign {
                name,
                field,
                value,
                line,
            } => {
                let local = self.lookup(name, *line)?;
                if local.constant {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            format!("Переменная {} объявлена как const", name),
                            *line,
                        )
                        .variable(name)
                        .hint("Убери const при объявлении, если поле должно меняться."));
                }
                let struct_name = match &local.ty {
                    Type::Struct(struct_name) => struct_name.clone(),
                    other => {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!(
                                    "У переменной {} тип {}, а не структура",
                                    name,
                                    other.name()
                                ),
                                *line,
                            )
                            .expected("переменная типа структуры")
                            .received(other.name())
                            .variable(name)
                            .hint("Поле можно записать только у переменной-структуры: Point:p = Point(1, 2), p.x = 5."));
                    }
                };
                let (index, field_type) = self.struct_field(&struct_name, field, *line)?;
                let value = self.emit_expr_as(value, &field_type)?;
                if value.ty != field_type {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Поле {}.{} имеет тип {}, а присвоено {}",
                                struct_name,
                                field,
                                field_type.name(),
                                value.ty.name()
                            ),
                            *line,
                        )
                        .expected(field_type.name())
                        .received(value.ty.name())
                        .variable(field)
                        .hint("Типы полей проверяются так же строго, как типы переменных."));
                }
                let address = self.reg();
                self.line(&format!(
                    "{} = getelementptr {}, ptr %{}, i32 0, i32 {}",
                    address,
                    ir_type(&local.ty),
                    local.slot,
                    index
                ));
                self.line(&format!(
                    "store {} {}, ptr {}",
                    ir_type(&field_type),
                    value.code,
                    address
                ));
                self.release_temps();
                Ok(false)
            }

            Stmt::If {
                branches,
                else_block,
                line,
            } => {
                // Цепочка с постоянными условиями: кодируем только выбранную ветку.
                let mut choice: Option<usize> = None;
                let mut all_false = true;
                for (index, (condition, _)) in branches.iter().enumerate() {
                    match const_bool(condition) {
                        Some(true) => {
                            if all_false {
                                choice = Some(index);
                            }
                            break;
                        }
                        Some(false) => {}
                        None => all_false = false,
                    }
                }
                if let Some(index) = choice {
                    return self.emit_block(&branches[index].1);
                }
                if all_false {
                    if let Some(block) = else_block {
                        return self.emit_block(block);
                    }
                    return Ok(false);
                }
                let end_label = self.label("if.end");
                let mut pending: Option<String> = None;

                for (condition, body) in branches {
                    if let Some(label) = pending.take() {
                        self.line(&format!("{}:", label));
                    }
                    let condition = self.emit_expr(condition)?;
                    if condition.ty != Type::Bool {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                "Условие должно быть логическим выражением",
                                *line,
                            )
                            .expected("bool")
                            .received(condition.ty.name()));
                    }
                    let body_label = self.label("if.body");
                    let next_label = self.label("if.next");
                    self.line(&format!(
                        "br i1 {}, label %{}, label %{}",
                        condition.code, body_label, next_label
                    ));
                    self.line(&format!("{}:", body_label));
                    let terminated = self.emit_block(body)?;
                    if !terminated {
                        self.line(&format!("br label %{}", end_label));
                    }
                    pending = Some(next_label);
                }

                if let Some(label) = pending {
                    self.line(&format!("{}:", label));
                    match else_block {
                        Some(else_body) => {
                            let terminated = self.emit_block(else_body)?;
                            if !terminated {
                                self.line(&format!("br label %{}", end_label));
                            }
                        }
                        None => self.line(&format!("br label %{}", end_label)),
                    }
                }
                self.line(&format!("{}:", end_label));
                // После if текущий блок продолжается: ветка с return не завершает его.
                self.terminated = false;
                Ok(false)
            }

            Stmt::While {
                condition,
                body,
                label,
                line,
            } => {
                if const_bool(condition) == Some(false) {
                    return Ok(false);
                }
                let cond_label = self.label("while.cond");
                let body_label = self.label("while.body");
                let end_label = self.label("while.end");

                // `while i < N { v.append(i); i += 1 }` — заполнение подряд
                // идущими числами: один проход вместо N вызовов append.
                if let Some((counter, bound, list_var, constant)) = fill_range_loop(condition, body) {
                    let counter_local = self.lookup(&counter, *line).ok();
                    let list_local = self.lookup(&list_var, *line).ok();
                    if let (Some(counter_local), Some(list_local)) = (counter_local, list_local) {
                        if counter_local.ty == Type::Num {
                            if matches!(&list_local.ty, Type::List(element) if **element == Type::Num)
                            {
                                let current = self.reg();
                                self.line(&format!(
                                    "{} = load i64, ptr %{}",
                                    current, counter_local.slot
                                ));
                                let limit = self.emit_expr_as(&bound, &Type::Num)?;
                                let count = self.reg();
                                self.line(&format!(
                                    "{} = sub i64 {}, {}",
                                    count, limit.code, current
                                ));
                                let handle = self.reg();
                                self.line(&format!(
                                    "{} = load ptr, ptr %{}",
                                    handle, list_local.slot
                                ));
                                match constant {
                                    Some(value_expr) => {
                                        let value = self.emit_expr_as(&value_expr, &Type::Num)?;
                                        self.line(&format!(
                                            "call void @kor_list_fill_const(ptr {}, i64 {}, i64 {})",
                                            handle, value.code, count
                                        ));
                                    }
                                    None => {
                                        self.line(&format!(
                                            "call void @kor_list_fill_num(ptr {}, i64 {}, i64 {})",
                                            handle, current, count
                                        ));
                                    }
                                }
                                let ran = self.reg();
                                self.line(&format!("{} = icmp sgt i64 {}, 0", ran, count));
                                let final_value = self.reg();
                                self.line(&format!(
                                    "{} = select i1 {}, i64 {}, i64 {}",
                                    final_value, ran, limit.code, current
                                ));
                                self.line(&format!(
                                    "store i64 {}, ptr %{}",
                                    final_value, counter_local.slot
                                ));
                                return Ok(false);
                            }
                        }
                    }
                }

                // `while i < N { s += "x"; i += 1 }` — это N одинаковых байтов:
                // один разлив вместо N итераций с проверками ссылок.
                if let Some((counter, bound, text_var, byte)) = repeat_append_loop(condition, body) {
                    let counter_local = self.lookup(&counter, *line).ok();
                    let text_local = self.lookup(&text_var, *line).ok();
                    if let (Some(counter_local), Some(text_local)) = (counter_local, text_local) {
                        if counter_local.ty == Type::Num && text_local.ty == Type::Str {
                            let current = self.reg();
                            self.line(&format!(
                                "{} = load i64, ptr %{}",
                                current, counter_local.slot
                            ));
                            let limit = self.emit_expr_as(&bound, &Type::Num)?;
                            let count = self.reg();
                            self.line(&format!("{} = sub i64 {}, {}", count, limit.code, current));
                            let text = self.reg();
                            self.line(&format!("{} = load ptr, ptr %{}", text, text_local.slot));
                            let result = self.reg();
                            self.line(&format!(
                                "{} = call ptr @kor_str_append_repeated(ptr {}, i64 {}, i64 {})",
                                result, text, byte as i64, count
                            ));
                            self.line(&format!("store ptr {}, ptr %{}", result, text_local.slot));
                            let ran = self.reg();
                            self.line(&format!("{} = icmp sgt i64 {}, 0", ran, count));
                            let final_value = self.reg();
                            self.line(&format!(
                                "{} = select i1 {}, i64 {}, i64 {}",
                                final_value, ran, limit.code, current
                            ));
                            self.line(&format!(
                                "store i64 {}, ptr %{}",
                                final_value, counter_local.slot
                            ));
                            return Ok(false);
                        }
                    }
                }

                // Список, который наполняется в цикле `while i < N { v.append(x); i += 1 }`,
                // получает ёмкость N сразу: иначе он растёт удвоением и копирует
                // примерно 2n элементов (так делают и C++ vector, и Rust Vec, но
                // у них в этих тестах есть collect с точным reserve).
                if let Some((list_name, bound)) = append_loop_hint(condition, body) {
                    if let Ok(local) = self.lookup(&list_name, *line) {
                        if matches!(local.ty, Type::List(_)) {
                            let count = self.emit_expr_as(&bound, &Type::Num)?;
                            let handle = self.reg();
                            self.line(&format!("{} = load ptr, ptr %{}", handle, local.slot));
                            self.line(&format!(
                                "call void @kor_list_reserve(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                                handle, count.code, line
                            ));
                        }
                    }
                }

                let hoisted = self.hoist_list_accesses(body, *line);
                self.line(&format!("br label %{}", cond_label));
                self.line(&format!("{}:", cond_label));
                let condition = self.emit_expr(condition)?;
                if condition.ty != Type::Bool {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            "Условие цикла должно быть логическим выражением",
                            *line,
                        )
                        .expected("bool")
                        .received(condition.ty.name()));
                }
                self.line(&format!(
                    "br i1 {}, label %{}, label %{}",
                    condition.code, body_label, end_label
                ));
                self.line(&format!("{}:", body_label));
                self.loops.push(LoopInfo {
                    break_label: end_label.clone(),
                    continue_label: cond_label.clone(),
                    scope_depth: self.scopes.len(),
                    handler_depth: self.handler_depth,
                    label: label.clone(),
                });
                let terminated = self.emit_block(body)?;
                self.loops.pop();
                if hoisted {
                    self.hoists.pop();
                }
                if !terminated {
                    self.line(&format!("br label %{}", cond_label));
                }
                self.line(&format!("{}:", end_label));
                self.terminated = false;
                Ok(false)
            }

            Stmt::For {
                var,
                iterable,
                body,
                label,
                line,
            } => self.emit_for(var, iterable, body, label.as_deref(), *line),

            Stmt::ForRange {
                var,
                start,
                end,
                step,
                body,
                label,
                line,
            } => self.emit_for_range(var, start, end, step.as_deref(), body, label.as_deref(), *line),

            Stmt::DoWhile {
                body,
                condition,
                label,
                line,
            } => self.emit_do_while(body, condition, label.as_deref(), *line),

            Stmt::Switch {
                value,
                cases,
                default,
                line,
            } => self.emit_switch(value, cases, default.as_ref(), *line),

            Stmt::Break { label, line } => {
                let info = self.loop_target(label.as_deref(), "break", *line)?;
                self.emit_releases_above(info.scope_depth);
                self.pop_handlers(info.handler_depth);
                self.line(&format!("br label %{}", info.break_label));
                self.terminated = true;
                Ok(true)
            }

            Stmt::Continue { label, line } => {
                let info = self.loop_target(label.as_deref(), "continue", *line)?;
                self.emit_releases_above(info.scope_depth);
                self.pop_handlers(info.handler_depth);
                self.line(&format!("br label %{}", info.continue_label));
                self.terminated = true;
                Ok(true)
            }

            Stmt::Return { value, line } => {
                let return_type = self
                    .signatures
                    .get(&self.current_function)
                    .map(|s| s.return_type.clone())
                    .unwrap_or(Type::Void);

                match value {
                    Some(expression) => {
                        let value = self.emit_expr_as(expression, &return_type)?;
                        if return_type == Type::Void {
                            return Err(self
                                .error(ErrorKind::Type, "Функция не возвращает значение", *line)
                                .hint("Либо убери значение в return, либо укажи тип возвращаемого значения."));
                        }
                        if value.ty != return_type {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "Функция возвращает {}, а объявлена как {}",
                                        value.ty.name(),
                                        return_type.name()
                                    ),
                                    *line,
                                )
                                .expected(return_type.name())
                                .received(value.ty.name()));
                        }
                        if return_type.is_reference() {
                            if value.owned {
                                // Владение переходит вызывающему — времена не освобождаем.
                                self.temps.retain(|(code, _)| code != &value.code);
                            } else {
                                self.emit_retain(&return_type, &value.code);
                            }
                        }
                        self.release_temps();
                        self.emit_all_scope_releases();
                        self.pop_handlers(0);
                        self.line(&format!("ret {} {}", ir_type(&return_type), value.code));
                        self.terminated = true;
                        Ok(true)
                    }
                    None => {
                        if return_type != Type::Void {
                            return Err(self
                                .error(ErrorKind::Compile, "Функция должна вернуть значение", *line)
                                .expected(return_type.name())
                                .hint("Добавь return со значением."));
                        }
                        self.release_temps();
                        self.emit_all_scope_releases();
                        self.pop_handlers(0);
                        if self.current_function == "main" {
                            // Точка входа возвращает код процесса, а не void.
                            self.line("call void @kor_report_leaks(ptr @.kor.file)");
                            self.line("call void @kor_console_restore()");
                            self.line("ret i32 0");
                        } else {
                            self.line("ret void");
                        }
                        self.terminated = true;
                        Ok(true)
                    }
                }
            }

            Stmt::Print { args, .. } => {
                for (index, argument) in args.iter().enumerate() {
                    let value = self.emit_expr(argument)?;
                    if value.ty.is_reference() && value.owned {
                        self.temps.push((value.code.clone(), value.ty.clone()));
                    }
                    match value.ty {
                        Type::U64 => {
                            self.line(&format!("call void @kor_print_uint(i64 {})", value.code))
                        }
                        Type::Num | Type::U8 | Type::I8 | Type::U16 | Type::I32 => {
                            self.line(&format!("call void @kor_print_int(i64 {})", value.code))
                        }
                        Type::U32 | Type::Usize => {
                            self.line(&format!("call void @kor_print_uint(i64 {})", value.code))
                        }
                        Type::Float => {
                            self.line(&format!("call void @kor_print_float(double {})", value.code))
                        }
                        Type::Bool => {
                            self.line(&format!("call void @kor_print_bool(i1 {})", value.code))
                        }
                        Type::Enum(name) => {
                            let label = self.enum_label(&name, &value.code);
                            self.line(&format!("call void @kor_print_str(ptr {})", label));
                        }
                        Type::Func(_, _) | Type::FuncAny => {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Функцию нельзя напечатать",
                                    argument.line(),
                                )
                                .hint("Вызови её: f(x)."));
                        }
                        Type::Str => {
                            self.line(&format!("call void @kor_print_str(ptr {})", value.code))
                        }
                        Type::None => self.line("call void @kor_print_none()"),
                        Type::Ptr | Type::PtrOf(_) => {
                            self.line(&format!("call void @kor_print_ptr(ptr {})", value.code))
                        }
                        Type::List(_) => {
                            self.line(&format!("call void @kor_list_print(ptr {})", value.code))
                        }
                        Type::Dict(_) => {
                            self.line(&format!("call void @kor_dict_print(ptr {})", value.code))
                        }
                        Type::Struct(name) => {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!("Структуру {} нельзя напечатать целиком", name),
                                    argument.line(),
                                )
                                .expected("num | float | str | bool | none | ptr | list | dict")
                                .received(name)
                                .hint("Напечатай поля структуры по отдельности: print(p.x)."));
                        }
                        Type::Void => {}
                    }
                    if index + 1 < args.len() {
                        self.line("call void @kor_print_space()");
                    }
                }
                self.line("call void @kor_print_newline()");
                self.release_temps();
                Ok(false)
            }

            Stmt::Try {
                body,
                except_body,
                except_name,
                line,
            } => self.emit_try(body, except_body, except_name.as_deref(), *line),

            Stmt::Free { name, line } => {
                let local = self.lookup(name, *line)?;
                if !local.ty.is_pointer() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "free работает только с указателями, а {} — {}",
                                name,
                                local.ty.name()
                            ),
                            *line,
                        )
                        .expected("ptr")
                        .received(local.ty.name())
                        .variable(name));
                }
                let pointer = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", pointer, local.slot));
                self.line(&format!(
                    "call void @kor_free(ptr {}, ptr @.kor.file, i32 {})",
                    pointer, line
                ));
                Ok(false)
            }

            Stmt::ExprStmt { expr, .. } => {
                // Голый литерал — мёртвый код: ничего не эмитим.
                if matches!(
                    expr,
                    Expr::Num { .. } | Expr::Float { .. } | Expr::Str { .. } | Expr::Bool { .. }
                ) {
                    return Ok(false);
                }
                let value = self.emit_expr(expr)?;
                if value.ty.is_reference() && value.owned {
                    self.temps.push((value.code.clone(), value.ty.clone()));
                }
                self.release_temps();
                Ok(false)
            }
        }
    }

    /// Чтение значения с клавиатуры: тип определяется объявлением переменной.
    fn emit_input(&mut self, ty: Type, line: usize) -> Result<Value, KorError> {
        // Для u8/u16/i32 читаем num и проверяем диапазон.
        if matches!(ty, Type::U8 | Type::U16 | Type::I32) {
            let (min, max) = match ty {
                Type::U8 => (0i64, 255i64),
                Type::U16 => (0, 65535),
                _ => (i32::MIN as i64, i32::MAX as i64),
            };
            let raw = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_read_int(ptr @.kor.file, i32 {})",
                raw, line
            ));
            let low = self.reg();
            self.line(&format!("{} = icmp slt i64 {}, {}", low, raw, min));
            let high = self.reg();
            self.line(&format!("{} = icmp sgt i64 {}, {}", high, raw, max));
            let bad = self.reg();
            self.line(&format!("{} = or i1 {}, {}", bad, low, high));
            let bad_label = self.label("range.bad");
            let ok_label = self.label("range.ok");
            self.line(&format!(
                "br i1 {}, label %{}, label %{}",
                bad, bad_label, ok_label
            ));
            self.line(&format!("{}:", bad_label));
            self.line(&format!(
                "call void @kor_range_error(ptr @.kor.file, i32 {}, i64 {}, i64 {}, i64 {})",
                line, raw, min, max
            ));
            self.line("unreachable");
            self.line(&format!("{}:", ok_label));
            return Ok(Value {
                ty,
                code: raw,
                owned: false,
            });
        }

        let reg = self.reg();
        let owned = ty == Type::Str;
        match ty {
            Type::Num => {
                self.line(&format!(
                    "{} = call i64 @kor_read_int(ptr @.kor.file, i32 {})",
                    reg, line
                ));
            }
            Type::Float => {
                self.line(&format!(
                    "{} = call double @kor_read_double(ptr @.kor.file, i32 {})",
                    reg, line
                ));
            }
            Type::Str => {
                self.line(&format!(
                    "{} = call ptr @kor_read_str(ptr @.kor.file, i32 {})",
                    reg, line
                ));
            }
            Type::Bool => {
                self.line(&format!(
                    "{} = call i1 @kor_read_bool(ptr @.kor.file, i32 {})",
                    reg, line
                ));
            }
            other => {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("Ввод для типа {} не поддерживается", other.name()),
                        line,
                    )
                    .expected("num | float | str | bool")
                    .received(other.name()))
            }
        }
        Ok(Value {
            ty,
            code: reg,
            owned,
        })
    }

    // --- контейнеры -------------------------------------------------------

    /// Значение типа void (результат методов, которые ничего не возвращают).
    fn void_value() -> Value {
        Value {
            ty: Type::Void,
            code: String::new(),
            owned: false,
        }
    }

    /// Сужает i64 до ширины типа u8/u16/i32 (арифметика и приведение).
    fn truncate_to(&mut self, ty: &Type, code: String) -> String {
        match ty {
            Type::U8 => {
                let reg = self.reg();
                self.line(&format!("{} = and i64 {}, 255", reg, code));
                reg
            }
            Type::I8 => {
                let narrow = self.reg();
                self.line(&format!("{} = trunc i64 {} to i8", narrow, code));
                let reg = self.reg();
                self.line(&format!("{} = sext i8 {} to i64", reg, narrow));
                reg
            }
            Type::U32 => {
                let reg = self.reg();
                self.line(&format!("{} = and i64 {}, 4294967295", reg, code));
                reg
            }
            Type::U16 => {
                let reg = self.reg();
                self.line(&format!("{} = and i64 {}, 65535", reg, code));
                reg
            }
            Type::I32 => {
                let narrow = self.reg();
                self.line(&format!("{} = trunc i64 {} to i32", narrow, code));
                let reg = self.reg();
                self.line(&format!("{} = sext i32 {} to i64", reg, narrow));
                reg
            }
            _ => code,
        }
    }

    /// Превращает значение в машинное слово — так контейнеры хранят элементы.
    fn value_to_word(&mut self, value: &Value) -> String {
        match &value.ty {
            Type::Num => value.code.clone(),
            Type::U64 => value.code.clone(),
            Type::Enum(_) => value.code.clone(),
            Type::Float => {
                let reg = self.reg();
                self.line(&format!("{} = bitcast double {} to i64", reg, value.code));
                reg
            }
            Type::Bool => {
                let reg = self.reg();
                self.line(&format!("{} = zext i1 {} to i64", reg, value.code));
                reg
            }
            Type::Str => {
                let reg = self.reg();
                self.line(&format!("{} = ptrtoint ptr {} to i64", reg, value.code));
                reg
            }
            _ => "0".to_string(),
        }
    }

    /// Обратное преобразование: машинное слово → значение нужного типа.
    fn word_to_value(&mut self, ty: &Type, word: &str, line: usize) -> Result<Value, KorError> {
        match ty {
            Type::Num => Ok(Value {
                ty: Type::Num,
                code: word.to_string(),
                owned: false,
            }),
            Type::U64 => Ok(Value {
                ty: Type::U64,
                code: word.to_string(),
                owned: false,
            }),
            Type::Enum(name) => Ok(Value {
                ty: Type::Enum(name.clone()),
                code: word.to_string(),
                owned: false,
            }),
            Type::Float => {
                let reg = self.reg();
                self.line(&format!("{} = bitcast i64 {} to double", reg, word));
                Ok(Value {
                    ty: Type::Float,
                    code: reg,
                    owned: false,
                })
            }
            Type::Bool => {
                let reg = self.reg();
                self.line(&format!("{} = trunc i64 {} to i1", reg, word));
                Ok(Value {
                    ty: Type::Bool,
                    code: reg,
                    owned: false,
                })
            }
            Type::Str => {
                let reg = self.reg();
                self.line(&format!("{} = inttoptr i64 {} to ptr", reg, word));
                Ok(Value {
                    ty: Type::Str,
                    code: reg,
                    owned: false,
                })
            }
            Type::None => Ok(Value {
                ty: Type::None,
                code: "null".to_string(),
                owned: false,
            }),
            other => Err(self.error(
                ErrorKind::Type,
                format!("Элемент типа {} не поддерживается", other.name()),
                line,
            )),
        }
    }

    /// Генерирует выражение с учётом ожидаемого типа.
    ///
    /// Единственное послабление: целый литерал можно присвоить float —
    /// `float:x = 1` работает, а `float:x = num_var` по-прежнему ошибка.
    fn emit_expr_as(&mut self, expr: &Expr, expected: &Type) -> Result<Value, KorError> {
        // Литерал, в том числе отрицательный: -7 — это тоже литерал.
        let literal = match expr {
            Expr::Num {
                value,
                unit: None,
                line,
            } => Some((*value, *line)),
            Expr::Unary {
                op: UnOp::Neg,
                operand,
                line,
            } => match &**operand {
                Expr::Num {
                    value, unit: None, ..
                } => Some((-*value, *line)),
                _ => None,
            },
            _ => None,
        };

        if let Some((value, line)) = literal {
            match expected {
                Type::Float => {
                    return Ok(Value {
                        ty: Type::Float,
                        code: float_literal(value as f64),
                        owned: false,
                    });
                }
                Type::U64 => {
                    if value < 0 {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!("{} не влезает в u64", value),
                                line,
                            )
                            .expected("u64")
                            .received(value.to_string())
                            .hint("u64 — беззнаковый: отрицательные значения не подходят."));
                    }
                    return Ok(Value {
                        ty: Type::U64,
                        code: value.to_string(),
                        owned: false,
                    });
                }
                Type::U8 | Type::I8 | Type::U16 | Type::U32 | Type::I32 | Type::Usize => {
                    let (min, max) = match expected {
                        Type::U8 => (0i64, 255i64),
                        Type::I8 => (-128i64, 127i64),
                        Type::U16 => (0, 65535),
                        Type::U32 => (0, 4294967295),
                        Type::Usize => (0, i64::MAX),
                        _ => (i32::MIN as i64, i32::MAX as i64),
                    };
                    if value < min || value > max {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!("Число {} не влезает в {}", value, expected.name()),
                                line,
                            )
                            .expected(expected.name())
                            .received(value.to_string())
                            .hint("Уменьши число или возьми тип пошире."));
                    }
                    return Ok(Value {
                        ty: expected.clone(),
                        code: value.to_string(),
                        owned: false,
                    });
                }
                _ => {}
            }
        }
        self.emit_expr(expr)
    }

    fn check_arity(
        &self,
        method: &str,
        args: &[Expr],
        expected: usize,
        line: usize,
    ) -> Result<(), KorError> {
        if args.len() != expected {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!(
                        "Метод {} принимает {} аргументов, а передано {}",
                        method,
                        expected,
                        args.len()
                    ),
                    line,
                )
                .expected(format!("{} аргументов", expected))
                .received(format!("{} аргументов", args.len())));
        }
        Ok(())
    }

    fn method_type_error(
        &self,
        method: &str,
        expected: &Type,
        received: &Type,
        line: usize,
    ) -> KorError {
        self.error(
            ErrorKind::Type,
            format!(
                "Метод {} ждёт {}, а получил {}",
                method,
                expected.name(),
                received.name()
            ),
            line,
        )
        .expected(expected.name())
        .received(received.name())
    }

    fn emit_method_call(
        &mut self,
        receiver: &Expr,
        method: &str,
        args: &[Expr],
        line: usize,
    ) -> Result<Value, KorError> {
        // `p.method(...)` у структуры — вызов обычной функции, у которой
        // первый параметр имеет тип этой структуры. Проверяем до вычисления
        // получателя, чтобы не посчитать его дважды.
        if let Expr::Var {
            name: receiver_name,
            line: receiver_line,
        } = receiver
        {
            if let Ok(local) = self.lookup(receiver_name, *receiver_line) {
                if let Type::Struct(struct_name) = local.ty.clone() {
                    if let Some(signature) = self.signatures.get(method).cloned() {
                        let first_is_struct = matches!(
                            signature.params.first().map(|(_, ty)| ty),
                            Some(Type::Struct(name)) if *name == struct_name
                        );
                        if first_is_struct {
                            if signature.params.len() != args.len() + 1 {
                                return Err(self
                                    .error(
                                        ErrorKind::Compile,
                                        format!(
                                            "Метод {} ждёт {} аргументов, а передано {}",
                                            method,
                                            signature.params.len() - 1,
                                            args.len()
                                        ),
                                        line,
                                    )
                                    .expected(format!("{} аргументов", signature.params.len() - 1))
                                    .received(format!("{}", args.len())));
                            }
                            let mut call_args = Vec::with_capacity(args.len() + 1);
                            call_args.push(receiver.clone());
                            call_args.extend(args.iter().cloned());
                            return self.emit_call(method, &call_args, line);
                        }
                    }
                    let mut available: Vec<String> = self
                        .signatures
                        .iter()
                        .filter(|(_, candidate)| {
                            matches!(
                                candidate.params.first().map(|(_, ty)| ty),
                                Some(Type::Struct(name)) if *name == struct_name
                            )
                        })
                        .map(|(name, _)| name.clone())
                        .collect();
                    available.sort();
                    let hint = if available.is_empty() {
                        format!(
                            "У {} пока нет методов: объяви функцию с первым параметром {}.",
                            struct_name, struct_name
                        )
                    } else {
                        format!("Методы {}: {}.", struct_name, available.join(", "))
                    };
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("У структуры {} нет метода {}", struct_name, method),
                            line,
                        )
                        .expected("объявленный метод структуры")
                        .received(method)
                        .hint(hint));
                }
            }
        }
        let value = self.emit_expr(receiver)?;
        let handle = value.code.clone();
        let receiver_name = match receiver {
            Expr::Var { name, .. } => Some(name.as_str()),
            _ => None,
        };
        if value.owned {
            // Временный контейнер (например, ages.keys()) живёт до конца
            // утверждения: освободим его вместе с остальными временами.
            self.temps.push((value.code.clone(), value.ty.clone()));
        }
        match value.ty.clone() {
            Type::List(element) => {
                self.emit_list_method(receiver_name, &handle, &element, method, args, line)
            }
            Type::Dict(element) => self.emit_dict_method(&handle, &element, method, args, line),
            other => Err(self
                .error(
                    ErrorKind::Type,
                    format!("У типа {} нет методов", other.name()),
                    line,
                )
                .expected("list | dict")
                .received(other.name())
                .hint("Методы есть только у list<T> и dict<str, T>.")),
        }
    }

    /// `len(str_slice(s, a, b))` — длина зажатого среза без создания строки.
    /// Возвращает None, если аргумент не является вызовом str_slice.
    fn emit_slice_length(&mut self, expr: &Expr) -> Result<Option<Value>, KorError> {
        let (slice_args, slice_line) = match expr {
            Expr::Call { name, args, line } if name == "str_slice" && args.len() == 3 => {
                (args, *line)
            }
            _ => return Ok(None),
        };
        let text = self.emit_expr_as(&slice_args[0], &Type::Str)?;
        if text.ty != Type::Str {
            return Ok(None);
        }
        if text.owned {
            self.temps.push((text.code.clone(), text.ty.clone()));
        }
        let start = self.emit_expr_as(&slice_args[1], &Type::Num)?;
        let end = self.emit_expr_as(&slice_args[2], &Type::Num)?;
        if start.ty != Type::Num || end.ty != Type::Num {
            return Ok(None);
        }
        let length = self.reg();
        self.line(&format!("{} = call i64 @kor_str_len(ptr {})", length, text.code));
        let negative = self.reg();
        self.line(&format!("{} = icmp slt i64 {}, 0", negative, start.code));
        let low = self.reg();
        self.line(&format!("{} = select i1 {}, i64 0, i64 {}", low, negative, start.code));
        let too_big = self.reg();
        self.line(&format!("{} = icmp sgt i64 {}, {}", too_big, low, length));
        let begin = self.reg();
        self.line(&format!("{} = select i1 {}, i64 {}, i64 {}", begin, too_big, length, low));
        let above = self.reg();
        self.line(&format!("{} = icmp sgt i64 {}, {}", above, end.code, length));
        let capped = self.reg();
        self.line(&format!("{} = select i1 {}, i64 {}, i64 {}", capped, above, length, end.code));
        let below = self.reg();
        self.line(&format!("{} = icmp slt i64 {}, {}", below, capped, begin));
        let finish = self.reg();
        self.line(&format!("{} = select i1 {}, i64 {}, i64 {}", finish, below, begin, capped));
        let result = self.reg();
        self.line(&format!(
            "{} = sub i64 {}, {} ; len(str_slice), строка {}",
            result, finish, begin, slice_line
        ));
        Ok(Some(Value {
            ty: Type::Num,
            code: result,
            owned: false,
        }))
    }
    /// Чтение элемента `list<num>` без вызова рантайма: одна беззнаковая
    /// проверка (она же ловит отрицательный индекс) и холодный путь, куда
    /// уходит сообщение об ошибке. Вызов `kor_list_get_num` внутри горячего
    /// цикла заставлял LLVM держать в теле цикла вызов и пролив регистров.
    fn emit_list_num_get(
        &mut self,
        name: Option<&str>,
        handle: &str,
        index: &str,
        line: usize,
    ) -> String {
        self.needs_prof = true;
        let (items, len) = match name.and_then(|name| self.hoisted_list(name)) {
            Some((items, len)) => (items, len),
            None => self.emit_list_items_len(handle),
        };
        let ok = self.reg();
        self.line(&format!("{} = icmp ult i64 {}, {}", ok, index, len));
        let ok_label = self.label("list.ok");
        let cold_label = self.label("list.oob");
        let merge_label = self.label("list.value");
        self.line(&format!(
            "br i1 {}, label %{}, label %{}, !prof !0",
            ok, ok_label, cold_label
        ));
        self.line(&format!("{}:", ok_label));
        let address = self.reg();
        self.line(&format!(
            "{} = getelementptr i64, ptr {}, i64 {}",
            address, items, index
        ));
        let hot = self.reg();
        self.line(&format!("{} = load i64, ptr {}", hot, address));
        self.line(&format!("br label %{}", merge_label));
        self.line(&format!("{}:", cold_label));
        let cold = self.reg();
        self.line(&format!(
            "{} = call i64 @kor_list_get_num(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
            cold, handle, index, line
        ));
        self.line(&format!("br label %{}", merge_label));
        self.line(&format!("{}:", merge_label));
        let value = self.reg();
        self.line(&format!(
            "{} = phi i64 [ {}, %{} ], [ {}, %{} ]",
            value, hot, ok_label, cold, cold_label
        ));
        value
    }

    /// Запись элемента `list<num>`: та же одна проверка границ.
    fn emit_list_num_set(
        &mut self,
        name: Option<&str>,
        handle: &str,
        index: &str,
        word: &str,
        line: usize,
    ) {
        self.needs_prof = true;
        let (items, len) = match name.and_then(|name| self.hoisted_list(name)) {
            Some((items, len)) => (items, len),
            None => self.emit_list_items_len(handle),
        };
        let ok = self.reg();
        self.line(&format!("{} = icmp ult i64 {}, {}", ok, index, len));
        let ok_label = self.label("list.ok");
        let cold_label = self.label("list.oob");
        let merge_label = self.label("list.store");
        self.line(&format!(
            "br i1 {}, label %{}, label %{}, !prof !0",
            ok, ok_label, cold_label
        ));
        self.line(&format!("{}:", ok_label));
        let address = self.reg();
        self.line(&format!(
            "{} = getelementptr i64, ptr {}, i64 {}",
            address, items, index
        ));
        self.line(&format!("store i64 {}, ptr {}", word, address));
        self.line(&format!("br label %{}", merge_label));
        self.line(&format!("{}:", cold_label));
        self.line(&format!(
            "call void @kor_list_set_num(ptr {}, i64 {}, i64 {}, ptr @.kor.file, i32 {})",
            handle, index, word, line
        ));
        self.line(&format!("br label %{}", merge_label));
        self.line(&format!("{}:", merge_label));
    }

    /// Указатель на элементы и длина списка. Поля KorList лежат подряд:
    /// items (0), len (8).
    fn emit_list_items_len(&mut self, handle: &str) -> (String, String) {
        let items = self.reg();
        self.line(&format!("{} = load ptr, ptr {}", items, handle));
        let len_ptr = self.reg();
        self.line(&format!(
            "{} = getelementptr i8, ptr {}, i64 8",
            len_ptr, handle
        ));
        let len = self.reg();
        self.line(&format!("{} = load i64, ptr {}", len, len_ptr));
        (items, len)
    }

    /// Поднятое поле списка, если оно уже загружено на входе в текущий цикл.
    fn hoisted_list(&self, name: &str) -> Option<(String, String)> {
        for map in self.hoists.iter().rev() {
            if let Some(hoist) = map.get(name) {
                return Some((hoist.items.clone(), hoist.len.clone()));
            }
        }
        None
    }

    /// На входе в цикл загружает items/len списков, которые тело только
    /// читает и которые не могут измениться под другим именем. Иначе LLVM
    /// перечитывает поля структуры на каждое `v[i]`: стор в чужой список
    /// может, по её мнению, переписать саму структуру KorList.
    /// Возвращает true, если что-то поднято (тогда после тела нужен pop).
    fn hoist_list_accesses(&mut self, body: &Block, line: usize) -> bool {
        let mut accessed: HashSet<String> = HashSet::new();
        collect_list_reads_block(body, &mut accessed);
        if accessed.is_empty() {
            return false;
        }
        let mut names: Vec<String> = accessed.into_iter().collect();
        names.sort();
        let mut map: HashMap<String, ListHoist> = HashMap::new();
        for name in names {
            if self.escaped.contains(&name) || list_mutated(body, &name) {
                continue;
            }
            let Ok(local) = self.lookup(&name, line) else {
                continue;
            };
            if !matches!(&local.ty, Type::List(element) if **element == Type::Num) {
                continue;
            }
            let handle = self.reg();
            self.line(&format!("{} = load ptr, ptr %{}", handle, local.slot));
            let (items, len) = self.emit_list_items_len(&handle);
            map.insert(name, ListHoist { items, len });
        }
        if map.is_empty() {
            return false;
        }
        self.hoists.push(map);
        true
    }

    fn emit_list_method(
        &mut self,
        name: Option<&str>,
        handle: &str,
        element: &Type,
        method: &str,
        args: &[Expr],
        line: usize,
    ) -> Result<Value, KorError> {
        match method {
            "append" => {
                self.check_arity(method, args, 1, line)?;
                let value = self.emit_expr_as(&args[0], element)?;
                if value.ty != *element {
                    return Err(self.method_type_error(method, element, &value.ty, line));
                }
                let word = self.value_to_word(&value);
                let target = if *element == Type::Num {
                    "kor_list_append_num"
                } else {
                    "kor_list_append"
                };
                self.line(&format!(
                    "call void @{}(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                    target, handle, word, line
                ));
                Ok(Self::void_value())
            }
            "len" => {
                self.check_arity(method, args, 0, line)?;
                if let Some((_, len)) = name.and_then(|name| self.hoisted_list(name)) {
                    return Ok(Value {
                        ty: Type::Num,
                        code: len,
                        owned: false,
                    });
                }
                let reg = self.reg();
                self.line(&format!("{} = call i64 @kor_list_len(ptr {})", reg, handle));
                Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                })
            }
            "get" => {
                self.check_arity(method, args, 1, line)?;
                let index = self.emit_expr_as(&args[0], &Type::Num)?;
                if index.ty != Type::Num {
                    return Err(self.method_type_error(method, &Type::Num, &index.ty, line));
                }
                if *element == Type::Num {
                    let word = self.emit_list_num_get(name, handle, &index.code, line);
                    return Ok(Value {
                        ty: Type::Num,
                        code: word,
                        owned: false,
                    });
                }
                let word = self.reg();
                self.line(&format!(
                    "{} = call i64 @kor_list_get(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                    word, handle, index.code, line
                ));
                self.word_to_value(element, &word, line)
            }
            "set" => {
                self.check_arity(method, args, 2, line)?;
                let index = self.emit_expr_as(&args[0], &Type::Num)?;
                if index.ty != Type::Num {
                    return Err(self.method_type_error(method, &Type::Num, &index.ty, line));
                }
                let value = self.emit_expr_as(&args[1], element)?;
                if value.ty != *element {
                    return Err(self.method_type_error(method, element, &value.ty, line));
                }
                let word = self.value_to_word(&value);
                if *element == Type::Num {
                    self.emit_list_num_set(name, handle, &index.code, &word, line);
                    return Ok(Self::void_value());
                }
                self.line(&format!(
                    "call void @kor_list_set(ptr {}, i64 {}, i64 {}, ptr @.kor.file, i32 {})",
                    handle, index.code, word, line
                ));
                Ok(Self::void_value())
            }
            "insert" => {
                self.check_arity(method, args, 2, line)?;
                let index = self.emit_expr_as(&args[0], &Type::Num)?;
                if index.ty != Type::Num {
                    return Err(self.method_type_error(method, &Type::Num, &index.ty, line));
                }
                let value = self.emit_expr_as(&args[1], element)?;
                if value.ty != *element {
                    return Err(self.method_type_error(method, element, &value.ty, line));
                }
                let word = self.value_to_word(&value);
                let target = if *element == Type::Num {
                    "kor_list_insert_num"
                } else {
                    "kor_list_insert"
                };
                self.line(&format!(
                    "call void @{}(ptr {}, i64 {}, i64 {}, ptr @.kor.file, i32 {})",
                    target, handle, index.code, word, line
                ));
                Ok(Self::void_value())
            }
            "remove" => {
                self.check_arity(method, args, 1, line)?;
                let index = self.emit_expr_as(&args[0], &Type::Num)?;
                if index.ty != Type::Num {
                    return Err(self.method_type_error(method, &Type::Num, &index.ty, line));
                }
                let target = if *element == Type::Num {
                    "kor_list_remove_num"
                } else {
                    "kor_list_remove"
                };
                self.line(&format!(
                    "call void @{}(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                    target, handle, index.code, line
                ));
                Ok(Self::void_value())
            }
            "pop" => {
                self.check_arity(method, args, 0, line)?;
                let word = self.reg();
                let target = if *element == Type::Num {
                    "kor_list_pop_num"
                } else {
                    "kor_list_pop"
                };
                self.line(&format!(
                    "{} = call i64 @{}(ptr {}, ptr @.kor.file, i32 {})",
                    word, target, handle, line
                ));
                let mut value = self.word_to_value(element, &word, line)?;
                // pop отдаёт владение: элемент больше не принадлежит списку.
                value.owned = element.is_reference();
                Ok(value)
            }
            "clear" => {
                self.check_arity(method, args, 0, line)?;
                self.line(&format!("call void @kor_list_clear(ptr {})", handle));
                Ok(Self::void_value())
            }
            _ => Err(self
                .error(
                    ErrorKind::Compile,
                    format!("У списка нет метода {}", method),
                    line,
                )
                .expected("append | len | get | set | insert | remove | pop | clear")
                .received(method)
                .hint("Методы списка: append(value), len(), get(i), set(i, value), insert(i, value), remove(i), pop(), clear().")),
        }
    }

    fn emit_dict_method(
        &mut self,
        handle: &str,
        element: &Type,
        method: &str,
        args: &[Expr],
        line: usize,
    ) -> Result<Value, KorError> {
        match method {
            "set" => {
                self.check_arity(method, args, 2, line)?;
                let key = self.emit_expr_as(&args[0], &Type::Str)?;
                if key.ty != Type::Str {
                    return Err(self.method_type_error(method, &Type::Str, &key.ty, line));
                }
                let value = self.emit_expr_as(&args[1], element)?;
                if value.ty != *element {
                    return Err(self.method_type_error(method, element, &value.ty, line));
                }
                let word = self.value_to_word(&value);
                self.line(&format!(
                    "call void @kor_dict_set(ptr {}, ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                    handle, key.code, word, line
                ));
                Ok(Self::void_value())
            }
            "get" => {
                self.check_arity(method, args, 1, line)?;
                let key = self.emit_expr_as(&args[0], &Type::Str)?;
                if key.ty != Type::Str {
                    return Err(self.method_type_error(method, &Type::Str, &key.ty, line));
                }
                let word = self.reg();
                self.line(&format!(
                    "{} = call i64 @kor_dict_get(ptr {}, ptr {}, ptr @.kor.file, i32 {})",
                    word, handle, key.code, line
                ));
                self.word_to_value(element, &word, line)
            }
            "has" => {
                self.check_arity(method, args, 1, line)?;
                let key = self.emit_expr_as(&args[0], &Type::Str)?;
                if key.ty != Type::Str {
                    return Err(self.method_type_error(method, &Type::Str, &key.ty, line));
                }
                let raw = self.reg();
                self.line(&format!(
                    "{} = call i32 @kor_dict_has(ptr {}, ptr {})",
                    raw, handle, key.code
                ));
                let reg = self.reg();
                self.line(&format!("{} = icmp ne i32 {}, 0", reg, raw));
                Ok(Value {
                    ty: Type::Bool,
                    code: reg,
                    owned: false,
                })
            }
            "remove" => {
                self.check_arity(method, args, 1, line)?;
                let key = self.emit_expr_as(&args[0], &Type::Str)?;
                if key.ty != Type::Str {
                    return Err(self.method_type_error(method, &Type::Str, &key.ty, line));
                }
                self.line(&format!(
                    "call void @kor_dict_remove(ptr {}, ptr {}, ptr @.kor.file, i32 {})",
                    handle, key.code, line
                ));
                Ok(Self::void_value())
            }
            "len" => {
                self.check_arity(method, args, 0, line)?;
                let reg = self.reg();
                self.line(&format!("{} = call i64 @kor_dict_len(ptr {})", reg, handle));
                Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                })
            }
            "keys" => {
                self.check_arity(method, args, 0, line)?;
                let reg = self.reg();
                self.line(&format!("{} = call ptr @kor_dict_keys(ptr {})", reg, handle));
                Ok(Value {
                    ty: Type::List(Box::new(Type::Str)),
                    code: reg,
                    owned: true,
                })
            }
            _ => Err(self
                .error(
                    ErrorKind::Compile,
                    format!("У словаря нет метода {}", method),
                    line,
                )
                .expected("set | get | has | remove | len | keys")
                .received(method)
                .hint("Методы словаря: set(key, value), get(key), has(key), remove(key), len(), keys().")),
        }
    }

    /// `try { ... } except { ... }`: любая ошибка рантайма внутри try
    /// (границы, ключ, файл, деление на ноль, разбор) откатывает стек до
    /// except. Механизм — setjmp/longjmp: флаг «ошибка была» не годится,
    /// потому что после провалившейся операции продолжать нельзя.
    fn emit_try(
        &mut self,
        body: &Block,
        except_body: &Block,
        except_name: Option<&str>,
        line: usize,
    ) -> Result<bool, KorError> {
        let except_label = self.label("try.except");
        let body_label = self.label("try.body");
        let end_label = self.label("try.end");

        // Буфер setjmp — в стеке этой функции: longjmp вернётся сюда, пока
        // кадр жив. 512 байт хватает и glibc (200), и ucrt (256).
        self.slot_counter += 1;
        let buffer = format!("jmp{}_{}", self.func_index, self.slot_counter);
        self.allocas
            .push(format!("  %{} = alloca [512 x i8], align 16\n", buffer));

        self.line(&format!("call void @kor_try_push(ptr %{})", buffer));
        let saved = self.reg();
        if self.target == Target::Windows {
            let frame = self.reg();
            self.line(&format!("{} = call ptr @llvm.frameaddress.p0(i32 0)", frame));
            self.line(&format!(
                "{} = call i32 @_setjmp(ptr %{}, ptr {})",
                saved, buffer, frame
            ));
        } else {
            self.line(&format!("{} = call i32 @_setjmp(ptr %{})", saved, buffer));
        }
        let failed = self.reg();
        self.line(&format!("{} = icmp ne i32 {}, 0", failed, saved));
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            failed, except_label, body_label
        ));
        self.line(&format!("{}:", body_label));

        let outer = self.handler_depth;
        let refs_marker = self.declared_refs.len();
        self.handler_depth += 1;
        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });

        let mut terminated = false;
        for statement in &body.statements {
            if terminated {
                break;
            }
            terminated = self.emit_statement(statement)?;
        }
        if !terminated {
            self.emit_scope_releases();
        }
        self.scopes.pop();
        self.handler_depth = outer;
        let abandoned: Vec<(String, Type)> = self.declared_refs[refs_marker..].to_vec();

        if !terminated {
            // Нормальный выход из try: снимаем обработчик.
            self.line("call void @kor_try_pop()");
            self.line(&format!("br label %{}", end_label));
        }

        // Сюда попадаем после longjmp: kor_unwind уже снял обработчик.
        self.line(&format!("{}:", except_label));
        // longjmp перепрыгнул release в конце областей try — освобождаем
        // созданное здесь явно, иначе каждая пойманная ошибка течёт.
        for (slot, ty) in abandoned.iter().rev() {
            self.emit_slot_release_volatile(slot, ty, true);
        }
        // Область видимости except: сюда же кладётся `except (e)`.
        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });
        if let Some(name) = except_name {
            let slot = self.declare(name, Type::Str, false, line)?;
            let text = self.reg();
            self.line(&format!("{} = call ptr @kor_error_text()", text));
            self.line(&format!("store ptr {}, ptr %{}", text, slot));
        }
        let mut except_terminated = false;
        for statement in &except_body.statements {
            if except_terminated {
                break;
            }
            except_terminated = self.emit_statement(statement)?;
        }
        if !except_terminated {
            self.emit_scope_releases();
        }
        self.scopes.pop();
        if !except_terminated {
            self.line(&format!("br label %{}", end_label));
        }
        // Метка слияния нужна, только если в неё есть хотя бы один переход.
        let both_terminated = terminated && except_terminated;
        if !both_terminated {
            self.line(&format!("{}:", end_label));
        }

        Ok(both_terminated)
    }

    fn emit_for(
        &mut self,
        var: &str,
        iterable: &Expr,
        body: &Block,
        label: Option<&str>,
        line: usize,
    ) -> Result<bool, KorError> {
        let mut value = self.emit_expr(iterable)?;
        // `for key in dict` — обходим ключи (в dict<str, T> ключ всегда строка).
        if let Type::Dict(_) = value.ty {
            let keys = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_dict_keys(ptr {})",
                keys, value.code
            ));
            value = Value {
                ty: Type::List(Box::new(Type::Str)),
                code: keys,
                owned: true,
            };
        }
        let element = match value.ty.clone() {
            Type::List(element) => element,
            other => {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("for умеет обходить list, а получен {}", other.name()),
                        line,
                    )
                    .expected("list")
                    .received(other.name())
                    .hint("Пример: for item in items { print(item) }"))
            }
        };

        let list_slot = self.slot(value.ty.clone());
        self.line(&format!("store ptr {}, ptr %{}", value.code, list_slot));

        let index_slot = self.slot(Type::Num);
        self.line(&format!("store i64 0, ptr %{}", index_slot));

        let cond_label = self.label("for.cond");
        let body_label = self.label("for.body");
        let step_label = self.label("for.step");
        let end_label = self.label("for.end");

        self.line(&format!("br label %{}", cond_label));
        self.line(&format!("{}:", cond_label));
        let index = self.reg();
        self.line(&format!("{} = load i64, ptr %{}", index, index_slot));
        let handle = self.reg();
        self.line(&format!("{} = load ptr, ptr %{}", handle, list_slot));
        let len = self.reg();
        self.line(&format!("{} = call i64 @kor_list_len(ptr {})", len, handle));
        let more = self.reg();
        self.line(&format!("{} = icmp slt i64 {}, {}", more, index, len));
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            more, body_label, end_label
        ));
        self.line(&format!("{}:", body_label));

        // Переменная цикла живёт в своей области: на каждой итерации она
        // получает новое значение и освобождается в конце итерации.
        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });
        let loop_depth = self.scopes.len() - 1;
        let item_slot = self.declare(var, (*element).clone(), false, line)?;
        let word = self.reg();
        let target = if *element == Type::Num {
            "kor_list_get_num"
        } else {
            "kor_list_get"
        };
        self.line(&format!(
            "{} = call i64 @{}(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
            word, target, handle, index, line
        ));
        let item = self.word_to_value(&element, &word, line)?;
        if element.is_reference() {
            self.emit_retain(&element, &item.code);
        }
        self.line(&format!(
            "store {} {}, ptr %{}",
            ir_type(&element),
            item.code,
            item_slot
        ));

        self.loops.push(LoopInfo {
            break_label: end_label.clone(),
            continue_label: step_label.clone(),
            scope_depth: loop_depth,
            handler_depth: self.handler_depth,
            label: label.map(str::to_string),
        });

        let terminated = self.emit_block(body)?;
        if !terminated {
            self.emit_scope_releases();
            self.line(&format!("br label %{}", step_label));
        }
        self.loops.pop();
        self.scopes.pop();

        // Шаг цикла: сюда приходит и обычное завершение тела, и continue.
        self.line(&format!("{}:", step_label));
        let next = self.reg();
        self.line(&format!("{} = add i64 {}, 1", next, index));
        self.line(&format!("store i64 {}, ptr %{}", next, index_slot));
        self.line(&format!("br label %{}", cond_label));

        self.line(&format!("{}:", end_label));
        // Временный список (например, ages.keys()) живёт до конца цикла:
        // освобождать его раньше нельзя, тело цикла к нему обращается.
        if value.owned {
            self.emit_release(&value.ty, &value.code);
        }
        self.terminated = false;
        Ok(false)
    }

    /// `do { ... } while условие` — тело выполняется хотя бы раз.
    fn emit_do_while(
        &mut self,
        body: &Block,
        condition: &Expr,
        label: Option<&str>,
        line: usize,
    ) -> Result<bool, KorError> {
        let body_label = self.label("do.body");
        let cond_label = self.label("do.cond");
        let end_label = self.label("do.end");
        self.line(&format!("br label %{}", body_label));
        self.line(&format!("{}:", body_label));
        self.loops.push(LoopInfo {
            break_label: end_label.clone(),
            continue_label: cond_label.clone(),
            scope_depth: self.scopes.len(),
            handler_depth: self.handler_depth,
            label: label.map(str::to_string),
        });
        let terminated = self.emit_block(body)?;
        self.loops.pop();
        if !terminated {
            self.line(&format!("br label %{}", cond_label));
        }
        self.line(&format!("{}:", cond_label));
        let condition = self.emit_expr(condition)?;
        if condition.ty != Type::Bool {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Условие do/while должно быть логическим",
                    line,
                )
                .expected("bool")
                .received(condition.ty.name()));
        }
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            condition.code, body_label, end_label
        ));
        self.line(&format!("{}:", end_label));
        let _ = terminated;
        self.terminated = false;
        Ok(false)
    }

    /// Имя варианта перечисления: цепочка select по индексу значения.
    fn enum_label(&mut self, enum_name: &str, code: &str) -> String {
        let variants = self.enums.get(enum_name).cloned().unwrap_or_default();
        let mut current = match variants.first() {
            Some(first) => self.string_global(first),
            None => self.string_global(""),
        };
        for (index, variant) in variants.iter().enumerate().skip(1) {
            let label = self.string_global(variant);
            let equal = self.reg();
            self.line(&format!("{} = icmp eq i64 {}, {}", equal, code, index));
            let next = self.reg();
            self.line(&format!(
                "{} = select i1 {}, ptr {}, ptr {}",
                next, equal, label, current
            ));
            current = next;
        }
        current
    }

    /// `lambda(...) { ... }`: генерирует отдельную функцию и возвращает её
    /// адрес. Захвата внешних переменных нет — тело видит только параметры.
    fn emit_lambda(
        &mut self,
        params: &[Param],
        return_type: &Type,
        body: &Block,
        line: usize,
    ) -> Result<Value, KorError> {
        self.lambda_counter += 1;
        let name = format!("lambda_{}_{}", self.func_index, self.lambda_counter);
        self.signatures.insert(
            name.clone(),
            Signature {
                params: params
                    .iter()
                    .map(|parameter| (parameter.name.clone(), parameter.ty.clone()))
                    .collect(),
                return_type: return_type.clone(),
            },
        );
        let declaration = FuncDecl {
            name: name.clone(),
            params: params.to_vec(),
            return_type: return_type.clone(),
            body: body.clone(),
            line,
        };
        // emit_function настраивает состояние под новую функцию — сохраняем
        // состояние внешней.
        let saved_body = std::mem::take(&mut self.body);
        let saved_allocas = std::mem::take(&mut self.allocas);
        let saved_scopes = std::mem::take(&mut self.scopes);
        let saved_temps = std::mem::take(&mut self.temps);
        let saved_hoists = std::mem::take(&mut self.hoists);
        let saved_escaped = std::mem::replace(&mut self.escaped, HashSet::new());
        let saved_refs = std::mem::take(&mut self.declared_refs);
        let saved_slot = self.slot_counter;
        let saved_reg = self.reg_counter;
        let saved_terminated = self.terminated;
        let saved_function = std::mem::replace(&mut self.current_function, String::new());
        let saved_index = self.func_index;
        let saved_handler = self.handler_depth;
        let saved_in_lambda = self.in_lambda;
        self.in_lambda = true;
        let result = self.emit_function(&declaration);
        self.body = saved_body;
        self.allocas = saved_allocas;
        self.scopes = saved_scopes;
        self.temps = saved_temps;
        self.hoists = saved_hoists;
        self.escaped = saved_escaped;
        self.declared_refs = saved_refs;
        self.slot_counter = saved_slot;
        self.reg_counter = saved_reg;
        self.terminated = saved_terminated;
        self.current_function = saved_function;
        self.func_index = saved_index;
        self.handler_depth = saved_handler;
        self.in_lambda = saved_in_lambda;
        result?;
        Ok(Value {
            ty: Type::Func(
                params.iter().map(|parameter| parameter.ty.clone()).collect(),
                Box::new(return_type.clone()),
            ),
            code: format!("@kor_{}", name),
            owned: false,
        })
    }

    /// Значение функции: лямбда или имя объявленной функции. Проверяет, что
    /// сигнатура совпадает с ожидаемой.
    fn emit_function_value(
        &mut self,
        expr: &Expr,
        expected: &Type,
        line: usize,
    ) -> Result<Value, KorError> {
        let value = match expr {
            Expr::Lambda { .. } => self.emit_expr(expr)?,
            Expr::Var { name, .. } => {
                let signature = match self.signatures.get(name) {
                    Some(signature) => signature.clone(),
                    None => {
                        return Err(self
                            .error(
                                ErrorKind::Compile,
                                format!("fn требует лямбду или имя функции, а не {}", name),
                                line,
                            )
                            .expected("lambda(...) или имя функции")
                            .received(name.clone()))
                    }
                };
                Value {
                    ty: Type::Func(
                        signature
                            .params
                            .iter()
                            .map(|(_, ty)| ty.clone())
                            .collect(),
                        Box::new(signature.return_type.clone()),
                    ),
                    code: format!("@kor_{}", name),
                    owned: false,
                }
            }
            other => {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "fn принимает только лямбду или имя функции",
                        other.line(),
                    )
                    .expected("lambda(...) или имя функции")
                    .received("выражение"))
            }
        };
        if &value.ty != expected {
            return Err(self
                .error(
                    ErrorKind::Type,
                    format!(
                        "Тип функции не совпадает: ожидался {}, получен {}",
                        expected.name(),
                        value.ty.name()
                    ),
                    line,
                )
                .expected(expected.name())
                .received(value.ty.name()));
        }
        Ok(value)
    }

    /// `условие ? так : иначе`. Пока только для значений без ссылок: у
    /// строк/списков/словарей пришлось бы считать владение в двух ветках.
    fn emit_ternary(
        &mut self,
        condition: &Expr,
        then_branch: &Expr,
        else_branch: &Expr,
        line: usize,
    ) -> Result<Value, KorError> {
        let condition = self.emit_expr(condition)?;
        if condition.ty != Type::Bool {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Условие тернарника должно быть логическим",
                    line,
                )
                .expected("bool")
                .received(condition.ty.name()));
        }
        let then_label = self.label("tern.then");
        let else_label = self.label("tern.else");
        let end_label = self.label("tern.end");
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            condition.code, then_label, else_label
        ));

        self.line(&format!("{}:", then_label));
        let then_value = self.emit_expr(then_branch)?;
        if then_value.ty.is_reference() {
            return Err(self
                .error(
                    ErrorKind::Type,
                    format!(
                        "Тернарник не умеет {}: используй if",
                        then_value.ty.name()
                    ),
                    line,
                )
                .expected("num | u64 | u8 | u16 | i32 | float | bool")
                .received(then_value.ty.name()));
        }
        let slot = self.slot(then_value.ty.clone());
        self.line(&format!(
            "store {} {}, ptr %{}",
            ir_type(&then_value.ty),
            then_value.code,
            slot
        ));
        self.line(&format!("br label %{}", end_label));

        self.line(&format!("{}:", else_label));
        let else_value = self.emit_expr_as(else_branch, &then_value.ty)?;
        self.line(&format!(
            "store {} {}, ptr %{}",
            ir_type(&then_value.ty),
            else_value.code,
            slot
        ));
        self.line(&format!("br label %{}", end_label));

        self.line(&format!("{}:", end_label));
        let result = self.reg();
        self.line(&format!(
            "{} = load {}, ptr %{}",
            result,
            ir_type(&then_value.ty),
            slot
        ));
        Ok(Value {
            ty: then_value.ty,
            code: result,
            owned: false,
        })
    }
    /// `switch x { case 1 { } default { } }`. Провалов нет: выполняется ровно
    /// один блок. Значение сравнивается с case той же логикой, что `==`.
    fn emit_switch(
        &mut self,
        value: &Expr,
        cases: &[(Expr, Block)],
        default: Option<&Block>,
        line: usize,
    ) -> Result<bool, KorError> {
        let value = self.emit_expr(value)?;
        if !matches!(
            value.ty,
            Type::Num
                | Type::U64
                | Type::U8
                | Type::U16
                | Type::I32
                | Type::Float
                | Type::Bool
                | Type::Str
                | Type::Enum(_)
        ) {
            return Err(self
                .error(
                    ErrorKind::Type,
                    format!("switch не умеет сравнивать {}", value.ty.name()),
                    line,
                )
                .expected("num | u64 | u8 | u16 | i32 | float | bool | str | enum")
                .received(value.ty.name()));
        }
        let slot = self.slot(value.ty.clone());
        self.line(&format!(
            "store {} {}, ptr %{}",
            ir_type(&value.ty),
            value.code,
            slot
        ));

        let end_label = self.label("switch.end");
        let checks: Vec<String> = (0..cases.len()).map(|_| self.label("switch.check")).collect();
        let bodies: Vec<String> = (0..cases.len()).map(|_| self.label("switch.body")).collect();
        let after_cases = self.label("switch.after");

        self.line(&format!("br label %{}", checks[0]));
        let mut all_terminate = default.is_some();
        for (index, (case_value, body)) in cases.iter().enumerate() {
            self.line(&format!("{}:", checks[index]));
            let loaded = self.reg();
            self.line(&format!(
                "{} = load {}, ptr %{}",
                loaded,
                ir_type(&value.ty),
                slot
            ));
            let expected = self.emit_expr_as(case_value, &value.ty)?;
            let equal = self.emit_binary_values(
                BinOp::Eq,
                Value {
                    ty: value.ty.clone(),
                    code: loaded,
                    owned: false,
                },
                expected,
                line,
            )?;
            let next = if index + 1 < cases.len() {
                checks[index + 1].clone()
            } else {
                after_cases.clone()
            };
            self.line(&format!(
                "br i1 {}, label %{}, label %{}",
                equal.code, bodies[index], next
            ));
            self.line(&format!("{}:", bodies[index]));
            let terminated = self.emit_block(body)?;
            if !terminated {
                all_terminate = false;
                self.line(&format!("br label %{}", end_label));
            }
        }
        self.line(&format!("{}:", after_cases));
        match default {
            Some(block) => {
                let terminated = self.emit_block(block)?;
                if !terminated {
                    all_terminate = false;
                    self.line(&format!("br label %{}", end_label));
                }
            }
            None => {
                all_terminate = false;
                self.line(&format!("br label %{}", end_label));
            }
        }
        if !all_terminate {
            self.line(&format!("{}:", end_label));
        }
        Ok(all_terminate)
    }
    /// `for i in 0..n { ... }` — диапазон [0, n).
    fn emit_for_range(
        &mut self,
        var: &str,
        start: &Expr,
        end: &Expr,
        step: Option<&Expr>,
        body: &Block,
        label: Option<&str>,
        line: usize,
    ) -> Result<bool, KorError> {
        let start_value = self.emit_expr(start)?;
        if start_value.ty != Type::Num {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Начало диапазона должно быть целым числом",
                    line,
                )
                .expected("num")
                .received(start_value.ty.name())
                .hint("Пример: for i in 0..10 { print(i) }"));
        }
        let end_value = self.emit_expr(end)?;
        if end_value.ty != Type::Num {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Конец диапазона должен быть целым числом",
                    line,
                )
                .expected("num")
                .received(end_value.ty.name())
                .hint("Пример: for i in 0..10 { print(i) }"));
        }

        let step_value = match step {
            Some(expression) => {
                let value = self.emit_expr(expression)?;
                if value.ty != Type::Num {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            "Шаг диапазона должен быть целым числом",
                            line,
                        )
                        .expected("num")
                        .received(value.ty.name())
                        .hint("Пример: for i in 0..10 step 2 { print(i) }"));
                }
                if let Expr::Num { value: 0, .. } = expression {
                    return Err(self
                        .error(ErrorKind::Compile, "Шаг диапазона не может быть нулём", line)
                        .hint("step 0 — бесконечный цикл; укажи 1 или больше."));
                }
                value.code
            }
            None => "1".to_string(),
        };
        let step_slot = self.slot(Type::Num);
        self.line(&format!("store i64 {}, ptr %{}", step_value, step_slot));

        let index_slot = self.slot(Type::Num);
        self.line(&format!(
            "store i64 {}, ptr %{}",
            start_value.code, index_slot
        ));

        self.scopes.push(Scope {
            vars: HashMap::new(),
            ref_locals: Vec::new(),
        });
        let loop_depth = self.scopes.len() - 1;
        let var_slot = self.declare(var, Type::Num, false, line)?;

        let cond_label = self.label("range.cond");
        let body_label = self.label("range.body");
        let step_label = self.label("range.step");
        let end_label = self.label("range.end");

        self.line(&format!("br label %{}", cond_label));
        self.line(&format!("{}:", cond_label));
        let index = self.reg();
        self.line(&format!("{} = load i64, ptr %{}", index, index_slot));
        let step_now = self.reg();
        self.line(&format!("{} = load i64, ptr %{}", step_now, step_slot));
        let forward = self.reg();
        self.line(&format!("{} = icmp sgt i64 {}, 0", forward, step_now));
        let below = self.reg();
        self.line(&format!(
            "{} = icmp slt i64 {}, {}",
            below, index, end_value.code
        ));
        let above = self.reg();
        self.line(&format!(
            "{} = icmp sgt i64 {}, {}",
            above, index, end_value.code
        ));
        // Шаг может быть отрицательным: тогда идём вниз, пока индекс больше конца.
        let more = self.reg();
        self.line(&format!(
            "{} = select i1 {}, i1 {}, i1 {}",
            more, forward, below, above
        ));
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            more, body_label, end_label
        ));
        self.line(&format!("{}:", body_label));
        self.line(&format!("store i64 {}, ptr %{}", index, var_slot));

        self.loops.push(LoopInfo {
            break_label: end_label.clone(),
            continue_label: step_label.clone(),
            scope_depth: loop_depth,
            handler_depth: self.handler_depth,
            label: label.map(str::to_string),
        });

        let terminated = self.emit_block(body)?;
        if !terminated {
            self.line(&format!("br label %{}", step_label));
        }
        self.loops.pop();
        self.scopes.pop();

        self.line(&format!("{}:", step_label));
        let step_now = self.reg();
        self.line(&format!("{} = load i64, ptr %{}", step_now, step_slot));
        let next = self.reg();
        self.line(&format!("{} = add i64 {}, {}", next, index, step_now));
        self.line(&format!("store i64 {}, ptr %{}", next, index_slot));
        self.line(&format!("br label %{}", cond_label));

        self.line(&format!("{}:", end_label));
        self.terminated = false;
        Ok(false)
    }

    // --- выражения --------------------------------------------------------

    fn emit_expr(&mut self, expr: &Expr) -> Result<Value, KorError> {
        match expr {
            Expr::Num { value, unit, line } => {
                if unit.is_some() {
                    return Err(self.error(
                        ErrorKind::Type,
                        "Единица измерения допустима только в вызове alloc",
                        *line,
                    ));
                }
                Ok(Value {
                    ty: Type::Num,
                    code: value.to_string(),
                    owned: false,
                })
            }
            Expr::Float { value, .. } => Ok(Value {
                ty: Type::Float,
                code: float_literal(*value),
                owned: false,
            }),
            Expr::Str { value, .. } => {
                let global = self.string_global(value);
                Ok(Value {
                    ty: Type::Str,
                    code: global,
                    owned: false,
                })
            }
            Expr::Bool { value, .. } => Ok(Value {
                ty: Type::Bool,
                code: if *value { "true" } else { "false" }.to_string(),
                owned: false,
            }),
            Expr::NoneLit { .. } => Ok(Value {
                ty: Type::None,
                code: "null".to_string(),
                owned: false,
            }),
            Expr::Var { name, line } => {
                match self.lookup(name, *line) {
                    Ok(local) => {
                        let reg = self.reg();
                        self.line(&format!(
                            "{} = load {}, ptr %{}",
                            reg,
                            ir_type(&local.ty),
                            local.slot
                        ));
                        Ok(Value {
                            ty: local.ty,
                            code: reg,
                            owned: false,
                        })
                    }
                    // Имя объявленной функции — значение-функция.
                    Err(error) => match self.signatures.get(name).cloned() {
                        Some(signature) => Ok(Value {
                            ty: Type::Func(
                                signature
                                    .params
                                    .iter()
                                    .map(|(_, ty)| ty.clone())
                                    .collect(),
                                Box::new(signature.return_type),
                            ),
                            code: format!("@kor_{}", name),
                            owned: false,
                        }),
                        None => {
                            if self.in_lambda {
                                Err(error.hint(
                                    "Лямбда не захватывает внешние переменные: передай значение параметром.",
                                ))
                            } else {
                                Err(error)
                            }
                        }
                    },
                }
            }
            Expr::Unary {
                op,
                operand,
                line,
            } => {
                let value = self.emit_expr(operand)?;
                match op {
                    UnOp::Neg => {
                        if !value.ty.is_numeric() {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!("Унарный минус не работает с типом {}", value.ty.name()),
                                    *line,
                                )
                                .expected("num | float")
                                .received(value.ty.name()));
                        }
                        let reg = self.reg();
                        if value.ty.is_integer() {
                            self.line(&format!("{} = sub i64 0, {}", reg, value.code));
                            let code = self.truncate_to(&value.ty, reg);
                            Ok(Value {
                                ty: value.ty,
                                code,
                                owned: false,
                            })
                        } else {
                            self.line(&format!("{} = fneg double {}", reg, value.code));
                            Ok(Value {
                                ty: value.ty,
                                code: reg,
                                owned: false,
                            })
                        }
                    }
                    UnOp::Pos => {
                        if !value.ty.is_numeric() {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!("Унарный плюс не работает с типом {}", value.ty.name()),
                                    *line,
                                )
                                .expected("num | float")
                                .received(value.ty.name()));
                        }
                        Ok(value)
                    }
                    UnOp::Not => {
                        if value.ty != Type::Bool {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "not работает только с типом bool, а получен {}",
                                        value.ty.name()
                                    ),
                                    *line,
                                )
                                .expected("bool")
                                .received(value.ty.name()));
                        }
                        let reg = self.reg();
                        self.line(&format!("{} = xor i1 {}, true", reg, value.code));
                        Ok(Value {
                            ty: Type::Bool,
                            code: reg,
                            owned: false,
                        })
                    }
                    UnOp::BitNot => {
                        if !value.ty.is_integer() {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "Побитовое отрицание работает только с целыми, а получен {}",
                                        value.ty.name()
                                    ),
                                    *line,
                                )
                                .expected("num")
                                .received(value.ty.name()));
                        }
                        let reg = self.reg();
                        self.line(&format!("{} = xor i64 {}, -1", reg, value.code));
                        Ok(Value {
                            ty: value.ty,
                            code: reg,
                            owned: false,
                        })
                    }
                }
            }
            Expr::Binary {
                op,
                left,
                right,
                line,
            } => self.emit_binary(*op, left, right, *line),
            Expr::Call { name, args, line } => self.emit_call(name, args, *line),
            Expr::Alloc {
                size,
                unit,
                element,
                line,
            } => self.emit_alloc(size, unit.as_deref(), element.as_ref(), *line),
            Expr::Index { name, index, line } => {
                let local = self.lookup(name, *line)?;
                let handle = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", handle, local.slot));
                match local.ty.clone() {
                    Type::Ptr => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс блока памяти должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }
                        let reg = self.reg();
                        self.line(&format!(
                            "{} = call i64 @kor_ptr_load(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                            reg, handle, index.code, line
                        ));
                        Ok(Value {
                            ty: Type::Num,
                            code: reg,
                            owned: false,
                        })
                    }
                    Type::PtrOf(element) => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс массива должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }
                        let offset = self.reg();
                        self.line(&format!(
                            "{} = mul i64 {}, {}",
                            offset,
                            index.code,
                            element.element_size()
                        ));
                        let address = self.reg();
                        self.line(&format!(
                            "{} = getelementptr i8, ptr {}, i64 {}",
                            address, handle, offset
                        ));
                        let reg = self.reg();
                        let code = match &*element {
                            Type::U8 => {
                                self.line(&format!("{} = load i8, ptr {}", reg, address));
                                let wide = self.reg();
                                self.line(&format!("{} = zext i8 {} to i64", wide, reg));
                                wide
                            }
                            Type::U16 => {
                                self.line(&format!("{} = load i16, ptr {}", reg, address));
                                let wide = self.reg();
                                self.line(&format!("{} = zext i16 {} to i64", wide, reg));
                                wide
                            }
                            Type::I32 => {
                                self.line(&format!("{} = load i32, ptr {}", reg, address));
                                let wide = self.reg();
                                self.line(&format!("{} = sext i32 {} to i64", wide, reg));
                                wide
                            }
                            _ => {
                                self.line(&format!(
                                    "{} = load {}, ptr {}",
                                    reg,
                                    ir_type(&element),
                                    address
                                ));
                                reg
                            }
                        };
                        Ok(Value {
                            ty: (*element).clone(),
                            code,
                            owned: false,
                        })
                    }
                    Type::List(element) => {
                        let index = self.emit_expr(index)?;
                        if index.ty != Type::Num && index.ty != Type::U64 {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Индекс списка должен быть целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(index.ty.name())
                                .variable(name));
                        }
                        if *element == Type::Num {
                            let word =
                                self.emit_list_num_get(Some(name), &handle, &index.code, *line);
                            return Ok(Value {
                                ty: Type::Num,
                                code: word,
                                owned: false,
                            });
                        }
                        let word = self.reg();
                        self.line(&format!(
                            "{} = call i64 @kor_list_get(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                            word, handle, index.code, line
                        ));
                        self.word_to_value(&element, &word, *line)
                    }
                    Type::Dict(element) => {
                        let key = self.emit_expr(index)?;
                        if key.ty != Type::Str {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Ключ словаря должен быть строкой",
                                    *line,
                                )
                                .expected("str")
                                .received(key.ty.name())
                                .variable(name));
                        }
                        let word = self.reg();
                        self.line(&format!(
                            "{} = call i64 @kor_dict_get(ptr {}, ptr {}, ptr @.kor.file, i32 {})",
                            word, handle, key.code, line
                        ));
                        self.word_to_value(&element, &word, *line)
                    }
                    other => Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Индексировать можно ptr, list и dict, а {} — {}",
                                name,
                                other.name()
                            ),
                            *line,
                        )
                        .expected("ptr | list | dict")
                        .received(other.name())
                        .variable(name)
                        .hint("Указатель создаётся так: ptr:data = alloc(128)")),
                }
            }
            Expr::ListNew {
                element,
                capacity,
                line,
            } => {
                let cap = match capacity {
                    Some(expression) => {
                        let value = self.emit_expr(expression)?;
                        if value.ty != Type::Num {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    "Запас памяти списка задаётся целым числом",
                                    *line,
                                )
                                .expected("num")
                                .received(value.ty.name())
                                .hint("Пример: list<num>(1024) — место под 1024 элемента."));
                        }
                        value.code
                    }
                    None => "0".to_string(),
                };
                let reg = self.reg();
                self.line(&format!(
                    "{} = call ptr @kor_list_new(i64 {}, i64 {})",
                    reg,
                    element_kind(element),
                    cap
                ));
                Ok(Value {
                    ty: Type::List(element.clone()),
                    code: reg,
                    owned: true,
                })
            }
            Expr::DictNew { value, line: _ } => {
                let reg = self.reg();
                self.line(&format!(
                    "{} = call ptr @kor_dict_new(i64 {})",
                    reg,
                    element_kind(value)
                ));
                Ok(Value {
                    ty: Type::Dict(value.clone()),
                    code: reg,
                    owned: true,
                })
            }
            Expr::Field {
                object,
                field,
                line,
            } => {
                // `Color.Red` — константа перечисления, а не поле структуры.
                if let Expr::Var { name, .. } = &**object {
                    if let Some(variants) = self.enums.get(name) {
                        return match variants.iter().position(|variant| variant == field) {
                            Some(index) => Ok(Value {
                                ty: Type::Enum(name.clone()),
                                code: index.to_string(),
                                owned: false,
                            }),
                            None => Err(self
                                .error(
                                    ErrorKind::Compile,
                                    format!("У перечисления {} нет варианта {}", name, field),
                                    *line,
                                )
                                .expected("вариант перечисления")
                                .received(field)
                                .hint("Варианты перечислены в enum: например Red, Green, Blue.")),
                        };
                    }
                }
                let (name, local) = match &**object {
                    Expr::Var {
                        name,
                        line: var_line,
                    } => (name.clone(), self.lookup(name, *var_line)?),
                    _ => {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                "Поле можно прочитать только у переменной-структуры",
                                *line,
                            )
                            .expected("переменная типа структуры")
                            .received("выражение")
                            .hint("Сначала положи структуру в переменную: Point:p = Point(1, 2), затем p.x."));
                    }
                };
                let struct_name = match &local.ty {
                    Type::Struct(struct_name) => struct_name.clone(),
                    other => {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!(
                                    "У переменной {} тип {}, а не структура",
                                    name,
                                    other.name()
                                ),
                                *line,
                            )
                            .expected("переменная типа структуры")
                            .received(other.name())
                            .variable(&name)
                            .hint("Читать поле можно только у переменной-структуры: Point:p = Point(1, 2), print(p.x)."));
                    }
                };
                let (index, field_type) = self.struct_field(&struct_name, field, *line)?;
                let address = self.reg();
                self.line(&format!(
                    "{} = getelementptr {}, ptr %{}, i32 0, i32 {}",
                    address,
                    ir_type(&local.ty),
                    local.slot,
                    index
                ));
                let reg = self.reg();
                self.line(&format!(
                    "{} = load {}, ptr {}",
                    reg,
                    ir_type(&field_type),
                    address
                ));
                Ok(Value {
                    ty: field_type,
                    code: reg,
                    owned: false,
                })
            }
            Expr::StructNew { name, args, line } => self.emit_struct_new(name, args, *line),
            Expr::Lambda {
                params,
                return_type,
                body,
                line,
            } => self.emit_lambda(params, return_type, body, *line),
            Expr::Ternary {
                condition,
                then_branch,
                else_branch,
                line,
            } => self.emit_ternary(condition, then_branch, else_branch, *line),
            Expr::MethodCall {
                receiver,
                method,
                args,
                line,
            } => self.emit_method_call(receiver, method, args, *line),
            Expr::Input { line } => Err(self
                .error(
                    ErrorKind::Compile,
                    "in можно использовать только при объявлении переменной",
                    *line,
                )
                .hint("Пример: num:age = in")),
        }
    }

    fn emit_binary(
        &mut self,
        op: BinOp,
        left: &Expr,
        right: &Expr,
        line: usize,
    ) -> Result<Value, KorError> {
        if let Some(value) = fold_numeric(op, left, right) {
            return Ok(value);
        }
        match op {
            BinOp::And | BinOp::Or => self.emit_short_circuit(op, left, right, line),
            BinOp::Eq | BinOp::Ne => {
                if let Some(value) = self.emit_char_compare(op, left, right, line)? {
                    return Ok(value);
                }
                let left_value = self.emit_expr(left)?;
                let right_value = self.emit_expr(right)?;
                self.emit_binary_values(op, left_value, right_value, line)
            }
            _ => {
                // Литерал рядом с u64/usize сам становится этим типом: `x / 2`.
                let left_value = self.emit_expr(left)?;
                if matches!(left_value.ty, Type::U64 | Type::Usize) {
                    if let Some(integer) = literal_int(right) {
                        if integer < 0 {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "{} беззнаковый: отрицательный литерал не подходит",
                                        left_value.ty.name()
                                    ),
                                    line,
                                )
                                .hint("Возьми to_u64(x) для битового представления или to_num(x)."));
                        }
                        let right_value = self.emit_expr_as(right, &left_value.ty)?;
                        return self.emit_binary_values(op, left_value, right_value, line);
                    }
                }
                let right_value = self.emit_expr(right)?;
                if matches!(right_value.ty, Type::U64 | Type::Usize) {
                    if let Some(integer) = literal_int(left) {
                        if integer < 0 {
                            return Err(self
                                .error(
                                    ErrorKind::Type,
                                    format!(
                                        "{} беззнаковый: отрицательный литерал не подходит",
                                        right_value.ty.name()
                                    ),
                                    line,
                                )
                                .hint("Возьми to_u64(x) для битового представления или to_num(x)."));
                        }
                        let left_value = self.emit_expr_as(left, &right_value.ty)?;
                        return self.emit_binary_values(op, left_value, right_value, line);
                    }
                }
                self.emit_binary_values(op, left_value, right_value, line)
            }
        }
    }

    /// `data[k]` строки без создания строки: загрузка байта с проверкой
    /// `k < len`. Возвращает (байт, признак «индекс в границах»).
    fn emit_str_byte(&mut self, text: &Value, index: &Value) -> (String, String) {
        let len_ptr = self.reg();
        self.line(&format!(
            "{} = getelementptr i8, ptr {}, i64 8",
            len_ptr, text.code
        ));
        let len = self.reg();
        self.line(&format!("{} = load i64, ptr {}", len, len_ptr));
        let ok = self.reg();
        self.line(&format!("{} = icmp ult i64 {}, {}", ok, index.code, len));
        let safe = self.reg();
        self.line(&format!(
            "{} = select i1 {}, i64 {}, i64 0",
            safe, ok, index.code
        ));
        let data = self.reg();
        self.line(&format!("{} = load ptr, ptr {}", data, text.code));
        let address = self.reg();
        self.line(&format!(
            "{} = getelementptr i8, ptr {}, i64 {}",
            address, data, safe
        ));
        let raw = self.reg();
        self.line(&format!("{} = load i8, ptr {}", raw, address));
        let byte = self.reg();
        self.line(&format!("{} = zext i8 {} to i64", byte, raw));
        (byte, ok)
    }

    /// `s += str_char(t, k)` и `s += "x"` — дописать один байт без временной
    /// строки: на каждый символ не создаётся объект kor_str.
    fn try_emit_char_append(
        &mut self,
        piece: &Expr,
        current: &str,
        line: usize,
    ) -> Result<Option<String>, KorError> {
        let (text_expr, index_expr) = match piece {
            Expr::Call { name, args, .. } if name == "str_char" && args.len() == 2 => {
                (&args[0], &args[1])
            }
            Expr::Str { value, .. } if value.len() == 1 => {
                let byte = value.as_bytes()[0] as i64;
                let result = self.reg();
                self.line(&format!(
                    "{} = call ptr @kor_str_append_byte(ptr {}, i64 {})",
                    result, current, byte
                ));
                return Ok(Some(result));
            }
            _ => return Ok(None),
        };
        let text = self.emit_expr(text_expr)?;
        if text.ty != Type::Str {
            return Ok(None);
        }
        let index = self.emit_expr_as(index_expr, &Type::Num)?;
        if index.ty != Type::Num {
            return Ok(None);
        }
        let (byte, ok) = self.emit_str_byte(&text, &index);
        let value = self.reg();
        self.line(&format!(
            "{} = select i1 {}, i64 {}, i64 -1",
            value, ok, byte
        ));
        let result = self.reg();
        self.line(&format!(
            "{} = call ptr @kor_str_append_byte(ptr {}, i64 {})",
            result, current, value
        ));
        if text.owned {
            self.emit_release(&text.ty, &text.code);
        }
        let _ = line;
        Ok(Some(result))
    }

    /// `str_char(t, k) == "x"` — сравнение с одним байтом без временной строки.
    fn emit_char_compare(
        &mut self,
        op: BinOp,
        left: &Expr,
        right: &Expr,
        line: usize,
    ) -> Result<Option<Value>, KorError> {
        let pair = match (left, right) {
            (Expr::Call { name, args, .. }, Expr::Str { value, .. })
                if name == "str_char" && args.len() == 2 && value.len() == 1 =>
            {
                Some((&args[0], &args[1], value.as_bytes()[0]))
            }
            (Expr::Str { value, .. }, Expr::Call { name, args, .. })
                if name == "str_char" && args.len() == 2 && value.len() == 1 =>
            {
                Some((&args[0], &args[1], value.as_bytes()[0]))
            }
            _ => None,
        };
        let Some((text_expr, index_expr, symbol)) = pair else {
            return Ok(None);
        };
        let text = self.emit_expr(text_expr)?;
        if text.ty != Type::Str {
            return Ok(None);
        }
        let index = self.emit_expr_as(index_expr, &Type::Num)?;
        if index.ty != Type::Num {
            return Ok(None);
        }
        let (byte, ok) = self.emit_str_byte(&text, &index);
        let same = self.reg();
        self.line(&format!(
            "{} = icmp eq i64 {}, {}",
            same, byte, symbol as i64
        ));
        let equal = self.reg();
        self.line(&format!("{} = and i1 {}, {}", equal, ok, same));
        if text.owned {
            self.emit_release(&text.ty, &text.code);
        }
        let _ = line;
        if op == BinOp::Ne {
            let negated = self.reg();
            self.line(&format!("{} = xor i1 {}, true", negated, equal));
            return Ok(Some(Value {
                ty: Type::Bool,
                code: negated,
                owned: false,
            }));
        }
        Ok(Some(Value {
            ty: Type::Bool,
            code: equal,
            owned: false,
        }))
    }

    fn emit_short_circuit(
        &mut self,
        op: BinOp,
        left: &Expr,
        right: &Expr,
        _line: usize,
    ) -> Result<Value, KorError> {
        let left_value = self.emit_expr(left)?;
        if left_value.ty != Type::Bool {
            return Err(self
                .error(
                    ErrorKind::Type,
                    format!(
                        "Логический оператор требует bool, получено {}",
                        left_value.ty.name()
                    ),
                    left.line(),
                )
                .expected("bool")
                .received(left_value.ty.name()));
        }

        let result_slot = self.slot(Type::Bool);
        let rhs_label = self.label("logic.rhs");
        let true_label = self.label("logic.true");
        let end_label = self.label("logic.end");

        match op {
            BinOp::And => {
                let false_label = self.label("logic.false");
                self.line(&format!(
                    "br i1 {}, label %{}, label %{}",
                    left_value.code, rhs_label, false_label
                ));
                self.line(&format!("{}:", rhs_label));
                let right_value = self.emit_expr(right)?;
                if right_value.ty != Type::Bool {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Логический оператор требует bool, получено {}",
                                right_value.ty.name()
                            ),
                            right.line(),
                        )
                        .expected("bool")
                        .received(right_value.ty.name()));
                }
                self.line(&format!("store i1 {}, ptr %{}", right_value.code, result_slot));
                self.line(&format!("br label %{}", end_label));
                self.line(&format!("{}:", false_label));
                self.line(&format!("store i1 false, ptr %{}", result_slot));
                self.line(&format!("br label %{}", end_label));
                self.line(&format!("{}:", end_label));
            }
            _ => {
                self.line(&format!(
                    "br i1 {}, label %{}, label %{}",
                    left_value.code, true_label, rhs_label
                ));
                self.line(&format!("{}:", true_label));
                self.line(&format!("store i1 true, ptr %{}", result_slot));
                self.line(&format!("br label %{}", end_label));
                self.line(&format!("{}:", rhs_label));
                let right_value = self.emit_expr(right)?;
                if right_value.ty != Type::Bool {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Логический оператор требует bool, получено {}",
                                right_value.ty.name()
                            ),
                            right.line(),
                        )
                        .expected("bool")
                        .received(right_value.ty.name()));
                }
                self.line(&format!("store i1 {}, ptr %{}", right_value.code, result_slot));
                self.line(&format!("br label %{}", end_label));
                self.line(&format!("{}:", end_label));
            }
        }

        let reg = self.reg();
        self.line(&format!("{} = load i1, ptr %{}", reg, result_slot));
        Ok(Value {
            ty: Type::Bool,
            code: reg,
            owned: false,
        })
    }

    /// `num` и `u64` не смешиваются в одной операции: у них разная
    /// семантика деления, остатка и сравнений.
    fn check_unsigned_mix(&self, left: &Value, right: &Value, line: usize) -> Result<(), KorError> {
        let unsigned_wide = |ty: &Type| matches!(ty, Type::U64 | Type::Usize);
        let mixed = unsigned_wide(&left.ty) != unsigned_wide(&right.ty);
        if mixed && left.ty.is_integer() && right.ty.is_integer() {
            return Err(self
                .error(
                    ErrorKind::Type,
                    format!("num и u64 не смешиваются: {} и {}", left.ty.name(), right.ty.name()),
                    line,
                )
                .expected(left.ty.name())
                .received(right.ty.name())
                .hint("Приведи значение явно: to_u64(x) или to_num(x)."));
        }
        Ok(())
    }

    /// Указатель на байты строки (первое поле kor_str).
    fn str_data(&mut self, handle: &str) -> String {
        let field = self.reg();
        self.line(&format!(
            "{} = getelementptr %kor_str, ptr {}, i32 0, i32 0",
            field, handle
        ));
        let data = self.reg();
        self.line(&format!("{} = load ptr, ptr {}", data, field));
        data
    }

    fn emit_binary_values(
        &mut self,
        op: BinOp,
        left: Value,
        right: Value,
        line: usize,
    ) -> Result<Value, KorError> {
        self.check_unsigned_mix(&left, &right, line)?;
        match op {
            BinOp::And | BinOp::Or => {
                // Логические операторы обрабатываются отдельно — короткое замыкание.
                unreachable!("логические операторы обрабатываются в emit_short_circuit")
            }

            BinOp::Eq | BinOp::Ne => {
                if !left.ty.comparable_with(&right.ty) {
                    let error = self
                        .error(
                            ErrorKind::Type,
                            format!("Нельзя сравнить {} и {}", left.ty.name(), right.ty.name()),
                            line,
                        )
                        .expected(left.ty.name())
                        .received(right.ty.name());
                    let error = if left.ty.is_struct() || right.ty.is_struct() {
                        error.hint("Структуры не сравниваются: сравни поля по отдельности (p.x == q.x).")
                    } else {
                        error
                    };
                    return Err(error);
                }
                let reg = self.reg();
                match (left.ty.clone(), right.ty.clone()) {
                    (Type::Str, Type::Str) => {
                        self.line(&format!(
                            "{} = call i1 @kor_str_eq(ptr {}, ptr {})",
                            reg, left.code, right.code
                        ));
                    }
                    (Type::Float, Type::Float) => {
                        self.line(&format!("{} = fcmp oeq double {}, {}", reg, left.code, right.code));
                    }
                    (Type::Num, Type::Float) => {
                        let converted = self.reg();
                        self.line(&format!("{} = sitofp i64 {} to double", converted, left.code));
                        self.line(&format!("{} = fcmp oeq double {}, {}", reg, converted, right.code));
                    }
                    (Type::Float, Type::Num) => {
                        let converted = self.reg();
                        self.line(&format!("{} = sitofp i64 {} to double", converted, right.code));
                        self.line(&format!("{} = fcmp oeq double {}, {}", reg, left.code, converted));
                    }
                    _ => {
                        let ir = ir_type(&left.ty);
                        self.line(&format!("{} = icmp eq {} {}, {}", reg, ir, left.code, right.code));
                    }
                }
                if op == BinOp::Ne {
                    let negated = self.reg();
                    self.line(&format!("{} = xor i1 {}, true", negated, reg));
                    return Ok(Value {
                        ty: Type::Bool,
                        code: negated,
                        owned: false,
                    });
                }
                Ok(Value {
                    ty: Type::Bool,
                    code: reg,
                    owned: false,
                })
            }

            BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge => {
                if !left.ty.ordered_with(&right.ty) {
                    let error = self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Сравнение по порядку не определено для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float | str")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name()));
                    let error = if left.ty.is_struct() || right.ty.is_struct() {
                        error.hint("Структуры не сравниваются: сравни поля по отдельности (p.x < q.x).")
                    } else {
                        error
                    };
                    return Err(error);
                }
                let reg = self.reg();
                let float_predicate = match op {
                    BinOp::Lt => "olt",
                    BinOp::Le => "ole",
                    BinOp::Gt => "ogt",
                    _ => "oge",
                };
                let unsigned = matches!(left.ty, Type::U64 | Type::Usize) || matches!(right.ty, Type::U64 | Type::Usize);
                let int_predicate = match op {
                    BinOp::Lt => if unsigned { "ult" } else { "slt" },
                    BinOp::Le => if unsigned { "ule" } else { "sle" },
                    BinOp::Gt => if unsigned { "ugt" } else { "sgt" },
                    _ => if unsigned { "uge" } else { "sge" },
                };
                match (left.ty.clone(), right.ty.clone()) {
                    (Type::Str, Type::Str) => {
                        // strcmp сравнивает байты, а не структуру kor_str:
                        // берём data из обоих значений.
                        let left_data = self.str_data(&left.code);
                        let right_data = self.str_data(&right.code);
                        let cmp = self.reg();
                        self.line(&format!(
                            "{} = call i32 @strcmp(ptr {}, ptr {})",
                            cmp, left_data, right_data
                        ));
                        self.line(&format!("{} = icmp {} i32 {}, 0", reg, int_predicate, cmp));
                    }
                    (Type::Float, Type::Float) => {
                        self.line(&format!(
                            "{} = fcmp {} double {}, {}",
                            reg, float_predicate, left.code, right.code
                        ));
                    }
                    (Type::Num, Type::Float) => {
                        let converted = self.reg();
                        self.line(&format!("{} = sitofp i64 {} to double", converted, left.code));
                        self.line(&format!(
                            "{} = fcmp {} double {}, {}",
                            reg, float_predicate, converted, right.code
                        ));
                    }
                    (Type::Float, Type::Num) => {
                        let converted = self.reg();
                        self.line(&format!("{} = sitofp i64 {} to double", converted, right.code));
                        self.line(&format!(
                            "{} = fcmp {} double {}, {}",
                            reg, float_predicate, left.code, converted
                        ));
                    }
                    _ => {
                        self.line(&format!(
                            "{} = icmp {} i64 {}, {}",
                            reg, int_predicate, left.code, right.code
                        ));
                    }
                }
                Ok(Value {
                    ty: Type::Bool,
                    code: reg,
                    owned: false,
                })
            }

            BinOp::Shl
            | BinOp::Shr
            | BinOp::UShr
            | BinOp::BitAnd
            | BinOp::BitOr
            | BinOp::BitXor => {
                if !left.ty.is_integer() || !right.ty.is_integer() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Битовые операции работают только с целыми, а получены {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let (left_code, right_code) = self.to_common_type(left, right, Type::Num);
                let (op_name, shift) = match op {
                    BinOp::Shl => ("shl", true),
                    BinOp::Shr => ("ashr", true),
                    BinOp::UShr => ("lshr", true),
                    BinOp::BitAnd => ("and", false),
                    BinOp::BitOr => ("or", false),
                    _ => ("xor", false),
                };
                let reg = self.reg();
                if shift {
                    // Счётчик сдвига — по модулю 64, как у long в Java: сдвиг
                    // на 64 и больше не является неопределённым поведением.
                    let count = self.reg();
                    self.line(&format!("{} = and i64 {}, 63", count, right_code));
                    self.line(&format!("{} = {} i64 {}, {}", reg, op_name, left_code, count));
                } else {
                    self.line(&format!(
                        "{} = {} i64 {}, {}",
                        reg, op_name, left_code, right_code
                    ));
                }
                Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                })
            }

            BinOp::Add => {
                if left.ty == Type::Str && right.ty == Type::Str {
                    // Обычный `+` не имеет права «съедать» левое значение:
                    // оно может быть строкой переменной или временем,
                    // которое освобождается отдельно. Быстрый путь с
                    // переиспользованием буфера есть только в присваивании
                    // `s = s + ...`, где ссылка переменной передаётся явно.
                    let reg = self.reg();
                    self.line(&format!(
                        "{} = call ptr @kor_str_concat(ptr {}, ptr {})",
                        reg, left.code, right.code
                    ));
                    return Ok(Value {
                        ty: Type::Str,
                        code: reg,
                        owned: true,
                    });
                }
                if !left.ty.is_numeric() || !right.ty.is_numeric() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Сложение не определено для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float | str")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let result = left.ty.numeric_result(&right.ty);
                let (left_code, right_code) = self.to_common_type(left, right, result.clone());
                let reg = self.reg();
                let (op_name, ir) = if result.is_integer() {
                    ("add", "i64")
                } else {
                    ("fadd", "double")
                };
                self.line(&format!("{} = {} {} {}, {}", reg, op_name, ir, left_code, right_code));
                let code = if result.is_integer() {
                    self.truncate_to(&result, reg)
                } else {
                    reg
                };
                Ok(Value {
                    ty: result,
                    code,
                    owned: false,
                })
            }

            BinOp::Sub | BinOp::Mul => {
                if !left.ty.is_numeric() || !right.ty.is_numeric() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Операция не определена для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let result = left.ty.numeric_result(&right.ty);
                let (left_code, right_code) = self.to_common_type(left, right, result.clone());
                let reg = self.reg();
                let (op_name, ir) = if result.is_integer() {
                    if op == BinOp::Sub {
                        ("sub", "i64")
                    } else {
                        ("mul", "i64")
                    }
                } else if op == BinOp::Sub {
                    ("fsub", "double")
                } else {
                    ("fmul", "double")
                };
                self.line(&format!("{} = {} {} {}, {}", reg, op_name, ir, left_code, right_code));
                let code = if result.is_integer() {
                    self.truncate_to(&result, reg)
                } else {
                    reg
                };
                Ok(Value {
                    ty: result,
                    code,
                    owned: false,
                })
            }

            BinOp::Div => {
                if !left.ty.is_numeric() || !right.ty.is_numeric() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Деление не определено для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let result = left.ty.numeric_result(&right.ty);
                if result.is_integer() {
                    // Деление двух целых — целое, как в C. Float получается,
                    // когда хотя бы один операнд float, либо явным `div`.
                    self.check_zero(Type::Num, &right.code, line);
                    let reg = self.reg();
                    let div_op = if result == Type::U64 || result == Type::Usize { "udiv" } else { "sdiv" };
                    self.line(&format!("{} = {} i64 {}, {}", reg, div_op, left.code, right.code));
                    let code = self.truncate_to(&result, reg);
                    Ok(Value {
                        ty: result,
                        code,
                        owned: false,
                    })
                } else {
                    let left_code = self.to_double(left);
                    let right_code = self.to_double(right);
                    self.check_zero(Type::Float, &right_code, line);
                    let reg = self.reg();
                    self.line(&format!("{} = fdiv double {}, {}", reg, left_code, right_code));
                    Ok(Value {
                        ty: Type::Float,
                        code: reg,
                        owned: false,
                    })
                }
            }

            BinOp::IDiv => {
                if !left.ty.is_numeric() || !right.ty.is_numeric() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Операция не определена для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let result = left.ty.numeric_result(&right.ty);
                if result.is_integer() {
                    self.check_zero(Type::Num, &right.code, line);
                    let reg = self.reg();
                    let div_op = if result == Type::U64 || result == Type::Usize { "udiv" } else { "sdiv" };
                    self.line(&format!("{} = {} i64 {}, {}", reg, div_op, left.code, right.code));
                    let code = self.truncate_to(&result, reg);
                    Ok(Value {
                        ty: result,
                        code,
                        owned: false,
                    })
                } else {
                    let left_code = self.to_double(left);
                    let right_code = self.to_double(right);
                    self.check_zero(Type::Float, &right_code, line);
                    let quotient = self.reg();
                    self.line(&format!(
                        "{} = fdiv double {}, {}",
                        quotient, left_code, right_code
                    ));
                    let floored = self.floor_double(quotient);
                    Ok(Value {
                        ty: Type::Float,
                        code: floored,
                        owned: false,
                    })
                }
            }

            BinOp::Mod => {
                if !left.ty.is_numeric() || !right.ty.is_numeric() {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Операция не определено для типов {} и {}",
                                left.ty.name(),
                                right.ty.name()
                            ),
                            line,
                        )
                        .expected("num | float")
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let result = left.ty.numeric_result(&right.ty);
                if result.is_integer() {
                    self.check_zero(Type::Num, &right.code, line);
                    let reg = self.reg();
                    let mod_op = if result == Type::U64 || result == Type::Usize { "urem" } else { "srem" };
                    self.line(&format!("{} = {} i64 {}, {}", reg, mod_op, left.code, right.code));
                    let code = self.truncate_to(&result, reg);
                    Ok(Value {
                        ty: result,
                        code,
                        owned: false,
                    })
                } else {
                    let left_code = self.to_double(left);
                    let right_code = self.to_double(right);
                    self.check_zero(Type::Float, &right_code, line);
                    let quotient = self.reg();
                    self.line(&format!(
                        "{} = fdiv double {}, {}",
                        quotient, left_code, right_code
                    ));
                    let floored = self.floor_double(quotient);
                    let product = self.reg();
                    self.line(&format!("{} = fmul double {}, {}", product, floored, right_code));
                    let reg = self.reg();
                    self.line(&format!("{} = fsub double {}, {}", reg, left_code, product));
                    Ok(Value {
                        ty: Type::Float,
                        code: reg,
                        owned: false,
                    })
                }
            }
        }
    }

    /// Приводит операнды к общему типу (num расширяется до float).
    fn to_common_type(&mut self, left: Value, right: Value, result: Type) -> (String, String) {
        let left_code = if result == Type::Float && left.ty == Type::Num {
            let reg = self.reg();
            self.line(&format!("{} = sitofp i64 {} to double", reg, left.code));
            reg
        } else {
            left.code
        };
        let right_code = if result == Type::Float && right.ty == Type::Num {
            let reg = self.reg();
            self.line(&format!("{} = sitofp i64 {} to double", reg, right.code));
            reg
        } else {
            right.code
        };
        (left_code, right_code)
    }

    fn to_double(&mut self, value: Value) -> String {
        if !value.ty.is_float() {
            let reg = self.reg();
            self.line(&format!("{} = sitofp i64 {} to double", reg, value.code));
            reg
        } else {
            value.code
        }
    }

    /// Проверка деления на ноль.
    fn check_zero(&mut self, ty: Type, code: &str, line: usize) {
        // Литерал-делитель, заведомо не равный нулю, проверять не нужно.
        if ty == Type::Num {
            if let Ok(value) = code.trim().parse::<i64>() {
                if value != 0 {
                    return;
                }
            }
        }
        let reg = self.reg();
        match ty {
            Type::Num => self.line(&format!("{} = icmp eq i64 {}, 0", reg, code)),
            _ => self.line(&format!("{} = fcmp oeq double {}, 0.0", reg, code)),
        }
        let error_label = self.label("div.zero");
        let ok_label = self.label("div.ok");
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            reg, error_label, ok_label
        ));
        self.line(&format!("{}:", error_label));
        self.line(&format!("call void @kor_div_zero(ptr @.kor.file, i32 {})", line));
        self.line("unreachable");
        self.line(&format!("{}:", ok_label));
    }

    /// Округление double вниз — без зависимости от libm.
    fn floor_double(&mut self, code: String) -> String {
        let slot = self.slot(Type::Num);
        let truncated = self.reg();
        self.line(&format!("{} = fptosi double {} to i64", truncated, code));
        let back = self.reg();
        self.line(&format!("{} = sitofp i64 {} to double", back, truncated));
        let diff = self.reg();
        self.line(&format!("{} = fsub double {}, {}", diff, code, back));
        let negative = self.reg();
        self.line(&format!("{} = fcmp olt double {}, 0.0", negative, diff));
        self.line(&format!("store i64 {}, ptr %{}", truncated, slot));

        let adjust_label = self.label("floor.adjust");
        let done_label = self.label("floor.done");
        self.line(&format!(
            "br i1 {}, label %{}, label %{}",
            negative, adjust_label, done_label
        ));
        self.line(&format!("{}:", adjust_label));
        let adjusted = self.reg();
        self.line(&format!("{} = sub i64 {}, 1", adjusted, truncated));
        self.line(&format!("store i64 {}, ptr %{}", adjusted, slot));
        self.line(&format!("br label %{}", done_label));
        self.line(&format!("{}:", done_label));
        let merged = self.reg();
        self.line(&format!("{} = load i64, ptr %{}", merged, slot));
        let result = self.reg();
        self.line(&format!("{} = sitofp i64 {} to double", result, merged));
        result
    }

    /// Конструктор структуры: `Point(1, 2)` — цепочка insertvalue от undef.
    fn emit_struct_new(
        &mut self,
        name: &str,
        args: &[Expr],
        line: usize,
    ) -> Result<Value, KorError> {
        let fields = self.struct_fields(name, line)?;
        if fields.len() != args.len() {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!(
                        "Структура {} ждёт {} аргументов, а передано {}",
                        name,
                        fields.len(),
                        args.len()
                    ),
                    line,
                )
                .expected(format!("{} аргументов", fields.len()))
                .received(format!("{} аргументов", args.len()))
                .hint("Аргументы конструктора идут в порядке полей: Point(1, 2)."));
        }
        let struct_type = Type::Struct(name.to_string());
        let mut code = "undef".to_string();
        for (index, ((field_name, field_type), argument)) in
            fields.iter().zip(args.iter()).enumerate()
        {
            let value = self.emit_expr_as(argument, field_type)?;
            if value.ty != *field_type {
                let order: Vec<String> = fields
                    .iter()
                    .map(|(field, ty)| format!("{}:{}", ty.name(), field))
                    .collect();
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!(
                            "Поле {} структуры {} имеет тип {}, а передано {}",
                            field_name,
                            name,
                            field_type.name(),
                            value.ty.name()
                        ),
                        argument.line(),
                    )
                    .expected(field_type.name())
                    .received(value.ty.name())
                    .variable(field_name)
                    .hint(format!(
                        "Порядок полей структуры {}: {}.",
                        name,
                        order.join(", ")
                    )));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = insertvalue {} {}, {} {}, {}",
                reg,
                ir_type(&struct_type),
                code,
                ir_type(field_type),
                value.code,
                index
            ));
            code = reg;
        }
        Ok(Value {
            ty: struct_type,
            code,
            owned: false,
        })
    }

    fn emit_call(&mut self, name: &str, args: &[Expr], line: usize) -> Result<Value, KorError> {
        // Структура, объявленная в другом файле (через add:), тоже строится
        // конструктором: парсер такого файла знает её имя, а этот — нет.
        if self.structs.contains_key(name) {
            return self.emit_struct_new(name, args, line);
        }
        // Вызов через переменную-функцию: `f(1)`.
        if let Ok(local) = self.lookup(name, line) {
            if let Type::Func(params, ret) = local.ty.clone() {
                if params.len() != args.len() {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            format!(
                                "Функция {} ждёт {} аргументов, а передано {}",
                                name,
                                params.len(),
                                args.len()
                            ),
                            line,
                        )
                        .expected(format!("{} аргументов", params.len()))
                        .received(format!("{}", args.len())));
                }
                let handle = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", handle, local.slot));
                let mut codes: Vec<String> = Vec::new();
                for (argument, parameter_type) in args.iter().zip(params.iter()) {
                    let value = self.emit_expr_as(argument, parameter_type)?;
                    if value.ty != *parameter_type {
                        return Err(self
                            .error(
                                ErrorKind::Type,
                                format!(
                                    "Аргумент должен иметь тип {}, а получен {}",
                                    parameter_type.name(),
                                    value.ty.name()
                                ),
                                argument.line(),
                            )
                            .expected(parameter_type.name())
                            .received(value.ty.name()));
                    }
                    codes.push(value.code);
                }
                let arg_list: Vec<String> = params
                    .iter()
                    .zip(codes.iter())
                    .map(|(parameter_type, code)| format!("{} {}", ir_type(parameter_type), code))
                    .collect();
                if *ret == Type::Void {
                    self.line(&format!("call void {}({})", handle, arg_list.join(", ")));
                    return Ok(Value {
                        ty: Type::Void,
                        code: String::new(),
                        owned: false,
                    });
                }
                let reg = self.reg();
                self.line(&format!(
                    "{} = call {} {}({})",
                    reg,
                    ir_type(&ret),
                    handle,
                    arg_list.join(", ")
                ));
                let owned = ret.is_reference();
                return Ok(Value {
                    ty: *ret,
                    code: reg,
                    owned,
                });
            }
        }
        // Длина строки, списка или словаря.
        if name == "len" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "len принимает ровно один аргумент",
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            // Длины строковых построений считаем, не создавая значение.
            if let Expr::Call { name: inner, args: inner_args, .. } = &args[0] {
                match (inner.as_str(), inner_args.len()) {
                    ("str_repeat", 2) => {
                        let text = self.emit_expr_as(&inner_args[0], &Type::Str)?;
                        if text.owned {
                            self.temps.push((text.code.clone(), text.ty.clone()));
                        }
                        let times = self.emit_expr_as(&inner_args[1], &Type::Num)?;
                        let length = self.reg();
                        self.line(&format!("{} = call i64 @kor_str_len(ptr {})", length, text.code));
                        let nonneg = self.reg();
                        self.line(&format!("{} = icmp sgt i64 {}, 0", nonneg, times.code));
                        let safe = self.reg();
                        self.line(&format!("{} = select i1 {}, i64 {}, i64 0", safe, nonneg, times.code));
                        let result = self.reg();
                        self.line(&format!("{} = mul i64 {}, {}", result, length, safe));
                        return Ok(Value { ty: Type::Num, code: result, owned: false });
                    }
                    ("str_trim", 1) => {
                        let text = self.emit_expr_as(&inner_args[0], &Type::Str)?;
                        if text.owned {
                            self.temps.push((text.code.clone(), text.ty.clone()));
                        }
                        let result = self.reg();
                        self.line(&format!(
                            "{} = call i64 @kor_str_trim_len(ptr {})",
                            result, text.code
                        ));
                        return Ok(Value { ty: Type::Num, code: result, owned: false });
                    }
                    ("str_join", 2) => {
                        let list = self.emit_expr_as(&inner_args[0], &Type::List(Box::new(Type::Str)))?;
                        let sep = self.emit_expr_as(&inner_args[1], &Type::Str)?;
                        let result = self.reg();
                        self.line(&format!(
                            "{} = call i64 @kor_str_join_len(ptr {}, ptr {})",
                            result, list.code, sep.code
                        ));
                        return Ok(Value { ty: Type::Num, code: result, owned: false });
                    }
                    _ => {}
                }
            }            // len(str_slice(s, a, b)) не требует самой подстроки: длину можно
            // посчитать по зажатым границам и не создавать объект строки.
            if let Some(length) = self.emit_slice_length(&args[0])? {
                return Ok(length);
            }
            // Та же идея для split: длину списка частей считаем по разделителю,
            // не создавая ни список, ни строки.
            if let Expr::Call { name: inner, args: inner_args, .. } = &args[0] {
                if inner == "str_split" && inner_args.len() == 2 {
                    let text = self.emit_expr_as(&inner_args[0], &Type::Str)?;
                    if text.owned {
                        self.temps.push((text.code.clone(), text.ty.clone()));
                    }
                    let sep = self.emit_expr_as(&inner_args[1], &Type::Str)?;
                    if sep.owned {
                        self.temps.push((sep.code.clone(), sep.ty.clone()));
                    }
                    let reg = self.reg();
                    self.line(&format!(
                        "{} = call i64 @kor_str_split_count(ptr {}, ptr {})",
                        reg, text.code, sep.code
                    ));
                    return Ok(Value { ty: Type::Num, code: reg, owned: false });
                }
            }
            let value = self.emit_expr(&args[0])?;
            if value.owned {
                self.temps.push((value.code.clone(), value.ty.clone()));
            }
            let reg = self.reg();
            match value.ty.clone() {
                Type::Str => self.line(&format!(
                    "{} = call i64 @kor_str_len(ptr {})",
                    reg, value.code
                )),
                Type::List(_) => self.line(&format!(
                    "{} = call i64 @kor_list_len(ptr {})",
                    reg, value.code
                )),
                Type::Dict(_) => self.line(&format!(
                    "{} = call i64 @kor_dict_len(ptr {})",
                    reg, value.code
                )),
                other => {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("len не определена для типа {}", other.name()),
                            line,
                        )
                        .expected("str | list | dict")
                        .received(other.name())
                        .hint("Длина есть у строк, списков и словарей."))
                }
            }
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        // Сортировка списка на месте.
        if name == "sort" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "sort принимает ровно один аргумент",
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let value = self.emit_expr(&args[0])?;
            match value.ty.clone() {
                Type::List(_) => {
                    self.line(&format!("call void @kor_list_sort(ptr {})", value.code));
                }
                other => {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("sort сортирует список, а получила {}", other.name()),
                            line,
                        )
                        .expected("list")
                        .received(other.name())
                        .hint("Пример: sort(numbers) — сортирует список на месте."))
                }
            }
            if value.owned {
                self.temps.push((value.code.clone(), value.ty.clone()));
            }
            return Ok(Self::void_value());
        }

        // Преобразования: строка↔число и сужение до u8/u16/i32.
        if name == "to_num"
            || name == "to_float"
            || name == "to_u8"
            || name == "to_i8"
            || name == "to_u16"
            || name == "to_u32"
            || name == "to_i32"
            || name == "to_usize"
            || name == "to_u64"
        {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает ровно один аргумент", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let value = self.emit_expr(&args[0])?;

            if value.ty == Type::Str {
                if name != "to_num" && name != "to_float" {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("{} принимает число, а получила str", name),
                            line,
                        )
                        .expected("num | u8 | u16 | i32 | float")
                        .received("str"));
                }
                if value.owned {
                    self.temps.push((value.code.clone(), value.ty.clone()));
                }
                let reg = self.reg();
                if name == "to_num" {
                    self.line(&format!(
                        "{} = call i64 @kor_to_num(ptr {}, ptr @.kor.file, i32 {})",
                        reg, value.code, line
                    ));
                    return Ok(Value {
                        ty: Type::Num,
                        code: reg,
                        owned: false,
                    });
                }
                self.line(&format!(
                    "{} = call double @kor_to_float(ptr {}, ptr @.kor.file, i32 {})",
                    reg, value.code, line
                ));
                return Ok(Value {
                    ty: Type::Float,
                    code: reg,
                    owned: false,
                });
            }

            if !value.ty.is_numeric() {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("{} принимает число, а получила {}", name, value.ty.name()),
                        line,
                    )
                    .expected("num | u8 | u16 | i32 | float")
                    .received(value.ty.name()));
            }

            // Целое представление аргумента.
            let raw = if value.ty.is_float() {
                let reg = self.reg();
                self.line(&format!("{} = fptosi double {} to i64", reg, value.code));
                reg
            } else {
                value.code.clone()
            };

            if name == "to_float" {
                let reg = self.reg();
                self.line(&format!("{} = sitofp i64 {} to double", reg, raw));
                return Ok(Value {
                    ty: Type::Float,
                    code: reg,
                    owned: false,
                });
            }
            if name == "to_num" {
                return Ok(Value {
                    ty: Type::Num,
                    code: raw,
                    owned: false,
                });
            }
            if name == "to_u64" {
                return Ok(Value {
                    ty: Type::U64,
                    code: raw,
                    owned: false,
                });
            }

            let target = match name {
                "to_u8" => Type::U8,
                "to_i8" => Type::I8,
                "to_u16" => Type::U16,
                "to_u32" => Type::U32,
                "to_usize" => Type::Usize,
                _ => Type::I32,
            };
            let code = self.truncate_to(&target, raw);
            return Ok(Value {
                ty: target,
                code,
                owned: false,
            });
        }

        // Пул задач: task_start(worker, pointer), task_await(handle).
        if name == "task_start" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "task_start принимает функцию и указатель на данные",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len()))
                    .hint("Пример: num:t = task_start(worker, data)"));
            }
            let worker = match &args[0] {
                Expr::Var { name, .. } => name.clone(),
                other => {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            "Первым аргументом task_start должно быть имя функции",
                            other.line(),
                        )
                        .hint("Пример: num:t = task_start(worker, data)"))
                }
            };
            let signature = match self.signatures.get(&worker) {
                Some(signature) => signature.clone(),
                None => {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            format!("Неизвестная функция задачи: {}", worker),
                            line,
                        )
                        .expected("объявленная функция")
                        .received(worker))
                }
            };
            if signature.return_type != Type::Void || signature.params.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("Функция задачи {} должна быть fc {}(ptr<...>:data) -> void", worker, worker),
                        line,
                    )
                    .expected("один параметр-указатель, возврат void"));
            }
            let parameter_type = signature.params[0].1.clone();
            if !parameter_type.is_pointer() {
                return Err(self
                    .error(ErrorKind::Type, "Параметр задачи должен быть указателем", line)
                    .expected("ptr | ptr<T>")
                    .received(parameter_type.name()));
            }
            let value = self.emit_expr_as(&args[1], &parameter_type)?;
            if value.ty != parameter_type {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("Ожидался указатель типа {}", parameter_type.name()),
                        line,
                    )
                    .expected(parameter_type.name())
                    .received(value.ty.name()));
            }
            let reg = self.reg();
            self.uses_threads = true;
            self.line(&format!(
                "{} = call i64 @kor_task_start(ptr @kor_{}, ptr {})",
                reg, worker, value.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "task_await" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "task_await принимает handle задачи", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let handle = self.emit_expr_as(&args[0], &Type::Num)?;
            if handle.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Handle задачи — это число", line)
                    .expected("num")
                    .received(handle.ty.name()));
            }
            self.line(&format!("call void @kor_task_await(i64 {})", handle.code));
            return Ok(Self::void_value());
        }

        // Потоки: thread_start(worker, pointer), thread_join, thread_sleep.
        if name == "thread_start" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "thread_start принимает функцию и указатель на данные",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len()))
                    .hint("Пример: num:h = thread_start(worker, data)"));
            }
            let worker = match &args[0] {
                Expr::Var { name, .. } => name.clone(),
                other => {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            "Первым аргументом thread_start должно быть имя функции",
                            other.line(),
                        )
                        .hint("Пример: num:h = thread_start(worker, data)"))
                }
            };
            let signature = match self.signatures.get(&worker) {
                Some(signature) => signature.clone(),
                None => {
                    return Err(self
                        .error(
                            ErrorKind::Compile,
                            format!("Неизвестная функция потока: {}", worker),
                            line,
                        )
                        .expected("объявленная функция")
                        .received(worker))
                }
            };
            if signature.return_type != Type::Void || signature.params.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!(
                            "Функция потока {} должна быть fc {}(ptr<...>:data) -> void",
                            worker, worker
                        ),
                        line,
                    )
                    .expected("один параметр-указатель, возврат void")
                    .received(format!(
                        "{} параметров, возврат {}",
                        signature.params.len(),
                        signature.return_type.name()
                    )));
            }
            let parameter_type = signature.params[0].1.clone();
            if !parameter_type.is_pointer() {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        "Параметр функции потока должен быть указателем",
                        line,
                    )
                    .expected("ptr | ptr<T>")
                    .received(parameter_type.name())
                    .hint("Данные передаются один указателем: ptr<num>:data = alloc<num>(...)."));
            }
            let value = self.emit_expr_as(&args[1], &parameter_type)?;
            if value.ty != parameter_type {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("Ожидался указатель типа {}", parameter_type.name()),
                        line,
                    )
                    .expected(parameter_type.name())
                    .received(value.ty.name()));
            }
            let reg = self.reg();
            self.uses_threads = true;
            self.line(&format!(
                "{} = call i64 @kor_thread_start(ptr @kor_{}, ptr {})",
                reg, worker, value.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "thread_join" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "thread_join принимает handle", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let handle = self.emit_expr_as(&args[0], &Type::Num)?;
            if handle.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Handle потока — это число", line)
                    .expected("num")
                    .received(handle.ty.name()));
            }
            self.line(&format!("call void @kor_thread_join(i64 {})", handle.code));
            return Ok(Self::void_value());
        }

        if name == "thread_sleep" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "thread_sleep принимает миллисекунды", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let millis = self.emit_expr_as(&args[0], &Type::Num)?;
            if millis.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Миллисекунды — целое число", line)
                    .expected("num")
                    .received(millis.ty.name()));
            }
            self.line(&format!("call void @kor_thread_sleep(i64 {})", millis.code));
            return Ok(Self::void_value());
        }

        // Сеть: быстрый режим — сырые байты и тюнинг сокета.
        if name == "tcp_send_bytes" || name == "tcp_recv_bytes" {
            if args.len() != 3 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает сокет, буфер и количество", name),
                        line,
                    )
                    .expected("3 аргумента")
                    .received(format!("{} аргументов", args.len()))
                    .hint("Пример: num:n = tcp_send_bytes(sock, buffer, 1024)"));
            }
            let socket = self.emit_expr_as(&args[0], &Type::Num)?;
            let buffer = self.emit_expr(&args[1])?;
            let count = self.emit_expr_as(&args[2], &Type::Num)?;
            if socket.ty != Type::Num || count.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Сокет и количество — целые числа", line)
                    .expected("num")
                    .received(socket.ty.name()));
            }
            if !buffer.ty.is_pointer() {
                return Err(self
                    .error(ErrorKind::Type, "Буфер должен быть указателем", line)
                    .expected("ptr | ptr<T>")
                    .received(buffer.ty.name())
                    .hint("Буфер: ptr<u8>:buf = alloc<u8>(4096)"));
            }
            let reg = self.reg();
            if name == "tcp_send_bytes" {
                self.line(&format!(
                    "{} = call i64 @kor_tcp_send_bytes(i64 {}, ptr {}, i64 {})",
                    reg, socket.code, buffer.code, count.code
                ));
            } else {
                self.line(&format!(
                    "{} = call i64 @kor_tcp_recv_bytes(i64 {}, ptr {}, i64 {})",
                    reg, socket.code, buffer.code, count.code
                ));
            }
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "tcp_set_nodelay" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "tcp_set_nodelay принимает сокет", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let socket = self.emit_expr_as(&args[0], &Type::Num)?;
            if socket.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Сокет — целое число", line)
                    .expected("num")
                    .received(socket.ty.name()));
            }
            let raw = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_tcp_set_nodelay(i64 {})",
                raw, socket.code
            ));
            let flag = self.reg();
            self.line(&format!("{} = icmp ne i64 {}, 0", flag, raw));
            return Ok(Value {
                ty: Type::Bool,
                code: flag,
                owned: false,
            });
        }

        if name == "tcp_set_buffer" {
            if args.len() != 3 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "tcp_set_buffer принимает сокет и два размера",
                        line,
                    )
                    .expected("3 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let socket = self.emit_expr_as(&args[0], &Type::Num)?;
            let receive_size = self.emit_expr_as(&args[1], &Type::Num)?;
            let send_size = self.emit_expr_as(&args[2], &Type::Num)?;
            for part in [&socket, &receive_size, &send_size] {
                if part.ty != Type::Num {
                    return Err(self
                        .error(ErrorKind::Type, "Размеры — целые числа", line)
                        .expected("num")
                        .received(part.ty.name()));
                }
            }
            let raw = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_tcp_set_buffer(i64 {}, i64 {}, i64 {})",
                raw, socket.code, receive_size.code, send_size.code
            ));
            let flag = self.reg();
            self.line(&format!("{} = icmp ne i64 {}, 0", flag, raw));
            return Ok(Value {
                ty: Type::Bool,
                code: flag,
                owned: false,
            });
        }

        // Сеть: таймаут приёма/передачи.
        if name == "tcp_set_timeout" {
            if args.len() != 2 {
                return Err(self
                    .error(ErrorKind::Compile, "tcp_set_timeout принимает сокет и миллисекунды", line)
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let socket = self.emit_expr_as(&args[0], &Type::Num)?;
            let millis = self.emit_expr_as(&args[1], &Type::Num)?;
            for part in [&socket, &millis] {
                if part.ty != Type::Num {
                    return Err(self
                        .error(ErrorKind::Type, "Сокет и таймаут — целые числа", line)
                        .expected("num")
                        .received(part.ty.name()));
                }
            }
            let raw = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_tcp_set_timeout(i64 {}, i64 {})",
                raw, socket.code, millis.code
            ));
            let flag = self.reg();
            self.line(&format!("{} = icmp ne i64 {}, 0", flag, raw));
            return Ok(Value {
                ty: Type::Bool,
                code: flag,
                owned: false,
            });
        }

        // Сеть: сервер.
        if name == "tcp_listen" || name == "tcp_accept" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает один аргумент", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let value = self.emit_expr_as(&args[0], &Type::Num)?;
            if value.ty != Type::Num {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        if name == "tcp_listen" {
                            "Порт — целое число"
                        } else {
                            "Слушающий сокет — число"
                        },
                        line,
                    )
                    .expected("num")
                    .received(value.ty.name()));
            }
            let reg = self.reg();
            if name == "tcp_listen" {
                self.line(&format!(
                    "{} = call i64 @kor_tcp_listen(i64 {})",
                    reg, value.code
                ));
            } else {
                self.line(&format!(
                    "{} = call i64 @kor_tcp_accept(i64 {})",
                    reg, value.code
                ));
            }
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        // Сеть: TCP-клиент (Windows — Winsock2, Linux пока заглушка).
        if name == "tcp_connect" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "tcp_connect принимает адрес и порт",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let host = self.emit_expr(&args[0])?;
            if host.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Адрес должен быть строкой", line)
                    .expected("str")
                    .received(host.ty.name())
                    .hint("Пример: tcp_connect(\"127.0.0.1\", 8080)"));
            }
            let port = self.emit_expr_as(&args[1], &Type::Num)?;
            if port.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Порт должен быть целым числом", line)
                    .expected("num")
                    .received(port.ty.name()));
            }
            if host.owned {
                self.temps.push((host.code.clone(), host.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_tcp_connect(ptr {}, i64 {})",
                reg, host.code, port.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "tcp_send" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "tcp_send принимает сокет и текст",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let sock = self.emit_expr_as(&args[0], &Type::Num)?;
            if sock.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Сокет — это число", line)
                    .expected("num")
                    .received(sock.ty.name()));
            }
            let text = self.emit_expr(&args[1])?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Отправлять можно только строку", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_tcp_send(i64 {}, ptr {})",
                reg, sock.code, text.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "tcp_recv" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "tcp_recv принимает сокет и максимум байт",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let sock = self.emit_expr_as(&args[0], &Type::Num)?;
            if sock.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Сокет — это число", line)
                    .expected("num")
                    .received(sock.ty.name()));
            }
            let limit = self.emit_expr_as(&args[1], &Type::Num)?;
            if limit.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Максимум байт — целое число", line)
                    .expected("num")
                    .received(limit.ty.name()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_tcp_recv(i64 {}, i64 {})",
                reg, sock.code, limit.code
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "tcp_close" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "tcp_close принимает сокет", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let sock = self.emit_expr_as(&args[0], &Type::Num)?;
            if sock.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Сокет — это число", line)
                    .expected("num")
                    .received(sock.ty.name()));
            }
            self.line(&format!("call void @kor_tcp_close(i64 {})", sock.code));
            return Ok(Self::void_value());
        }

        if name == "tcp_error" {
            if !args.is_empty() {
                return Err(self
                    .error(ErrorKind::Compile, "tcp_error не принимает аргументов", line)
                    .expected("0 аргументов")
                    .received(format!("{} аргументов", args.len())));
            }
            let reg = self.reg();
            self.line(&format!("{} = call ptr @kor_tcp_error()", reg));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        // CLI: аргументы, окружение, время, выход.
        if name == "args" {
            if !args.is_empty() {
                return Err(self
                    .error(ErrorKind::Compile, "args не принимает аргументов", line)
                    .expected("0 аргументов")
                    .received(format!("{} аргументов", args.len())));
            }
            let reg = self.reg();
            self.line(&format!("{} = call ptr @kor_args()", reg));
            return Ok(Value {
                ty: Type::List(Box::new(Type::Str)),
                code: reg,
                owned: true,
            });
        }

        if name == "env" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "env принимает имя переменной", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let variable = self.emit_expr(&args[0])?;
            if variable.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Имя переменной — строка", line)
                    .expected("str")
                    .received(variable.ty.name()));
            }
            if variable.owned {
                self.temps.push((variable.code.clone(), variable.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!("{} = call ptr @kor_env(ptr {})", reg, variable.code));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "clock_ms" || name == "clock_us" || name == "now" {
            if !args.is_empty() {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} не принимает аргументов", name),
                        line,
                    )
                    .expected("0 аргументов")
                    .received(format!("{} аргументов", args.len())));
            }
            let reg = self.reg();
            if name == "clock_ms" {
                self.line(&format!("{} = call i64 @kor_clock_ms()", reg));
                return Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                });
            }
            if name == "clock_us" {
                self.line(&format!("{} = call i64 @kor_clock_us()", reg));
                return Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                });
            }
            self.line(&format!("{} = call ptr @kor_now()", reg));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "exit" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "exit принимает код возврата", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let code = self.emit_expr_as(&args[0], &Type::Num)?;
            if code.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Код возврата — целое число", line)
                    .expected("num")
                    .received(code.ty.name()));
            }
            let narrow = self.reg();
            self.line(&format!("{} = trunc i64 {} to i32", narrow, code.code));
            self.line(&format!("call void @exit(i32 {})", narrow));
            return Ok(Self::void_value());
        }

        if name == "sleep_ms" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "sleep_ms принимает миллисекунды", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let millis = self.emit_expr_as(&args[0], &Type::Num)?;
            if millis.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Миллисекунды — целое число", line)
                    .expected("num")
                    .received(millis.ty.name()));
            }
            self.line(&format!("call void @kor_thread_sleep(i64 {})", millis.code));
            return Ok(Self::void_value());
        }

        // Subprocess: запуск внешней команды.
        if name == "run_capture" || name == "run_status" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает одну команду строкой", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let command = self.emit_expr(&args[0])?;
            if command.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Команда должна быть строкой", line)
                    .expected("str")
                    .received(command.ty.name())
                    .hint("Пример: run_capture(\"cmd /c echo hello\")"));
            }
            if command.owned {
                self.temps.push((command.code.clone(), command.ty.clone()));
            }
            let reg = self.reg();
            if name == "run_capture" {
                self.line(&format!(
                    "{} = call ptr @kor_run_capture(ptr {})",
                    reg, command.code
                ));
                return Ok(Value {
                    ty: Type::Str,
                    code: reg,
                    owned: true,
                });
            }
            self.line(&format!(
                "{} = call i64 @kor_run_status(ptr {})",
                reg, command.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        // Строки: join и repeat — быстрая сборка больших текстов.
        if name == "str_join" {
            if args.len() != 2 {
                return Err(self
                    .error(ErrorKind::Compile, "str_join принимает список строк и разделитель", line)
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let items = self.emit_expr(&args[0])?;
            if items.ty != Type::List(Box::new(Type::Str)) {
                return Err(self
                    .error(ErrorKind::Type, "str_join ждёт list<str>", line)
                    .expected("list<str>")
                    .received(items.ty.name()));
            }
            let separator = self.emit_expr(&args[1])?;
            if separator.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Разделитель — строка", line)
                    .expected("str")
                    .received(separator.ty.name()));
            }
            if items.owned {
                self.temps.push((items.code.clone(), items.ty.clone()));
            }
            if separator.owned {
                self.temps.push((separator.code.clone(), separator.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_str_join(ptr {}, ptr {}, ptr @.kor.file, i32 {})",
                reg, items.code, separator.code, line
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "str_repeat" {
            if args.len() != 2 {
                return Err(self
                    .error(ErrorKind::Compile, "str_repeat принимает строку и число повторов", line)
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            let times = self.emit_expr_as(&args[1], &Type::Num)?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "str_repeat работает со строкой", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if times.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Число повторов — целое", line)
                    .expected("num")
                    .received(times.ty.name()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_str_repeat(ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                reg, text.code, times.code, line
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "str_find_from" {
            if args.len() != 3 {
                return Err(self
                    .error(ErrorKind::Compile, "str_find_from принимает строку, подстроку и начало", line)
                    .expected("3 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            let needle = self.emit_expr(&args[1])?;
            let start = self.emit_expr_as(&args[2], &Type::Num)?;
            for part in [&text, &needle] {
                if part.ty != Type::Str {
                    return Err(self
                        .error(ErrorKind::Type, "str_find_from работает со строками", line)
                        .expected("str")
                        .received(part.ty.name()));
                }
                if part.owned {
                    self.temps.push((part.code.clone(), part.ty.clone()));
                }
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_str_find_from(ptr {}, ptr {}, i64 {})",
                reg, text.code, needle.code, start.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "json_parse_native" || name == "json_build_native" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, format!("{} принимает один аргумент", name), line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let value = self.emit_expr(&args[0])?;
            if name == "json_parse_native" {
                if value.ty != Type::Str {
                    return Err(self
                        .error(ErrorKind::Type, "Ожидалась строка JSON", line)
                        .expected("str")
                        .received(value.ty.name()));
                }
                if value.owned {
                    self.temps.push((value.code.clone(), value.ty.clone()));
                }
                let reg = self.reg();
                self.line(&format!(
                    "{} = call ptr @kor_json_parse_native(ptr {}, ptr @.kor.file, i32 {})",
                    reg, value.code, line
                ));
                return Ok(Value {
                    ty: Type::Dict(Box::new(Type::Str)),
                    code: reg,
                    owned: true,
                });
            }
            if value.ty != Type::Dict(Box::new(Type::Str)) {
                return Err(self
                    .error(ErrorKind::Type, "Ожидался dict<str, str>", line)
                    .expected("dict<str, str>")
                    .received(value.ty.name()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_json_build_native(ptr {}, ptr @.kor.file, i32 {})",
                reg, value.code, line
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "json_quote" {
            if args.len() != 1 {
                return Err(self
                    .error(ErrorKind::Compile, "json_quote принимает строку", line)
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "json_quote работает со строкой", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!("{} = call ptr @kor_json_quote(ptr {})", reg, text.code));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        // Строки: разделение, регистр, обрезка пробелов.
        if name == "str_split" {
            if args.len() != 2 {
                return Err(self
                    .error(ErrorKind::Compile, "str_split принимает строку и разделитель", line)
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            let separator = self.emit_expr(&args[1])?;
            for part in [&text, &separator] {
                if part.ty != Type::Str {
                    return Err(self
                        .error(ErrorKind::Type, "str_split работает со строками", line)
                        .expected("str")
                        .received(part.ty.name()));
                }
                if part.owned {
                    self.temps.push((part.code.clone(), part.ty.clone()));
                }
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_str_split(ptr {}, ptr {}, ptr @.kor.file, i32 {})",
                reg, text.code, separator.code, line
            ));
            return Ok(Value {
                ty: Type::List(Box::new(Type::Str)),
                code: reg,
                owned: true,
            });
        }

        if name == "str_lower" || name == "str_trim" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает строку", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Нужна строка", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let reg = self.reg();
            if name == "str_lower" {
                self.line(&format!("{} = call ptr @kor_str_lower(ptr {})", reg, text.code));
            } else {
                self.line(&format!("{} = call ptr @kor_str_trim(ptr {})", reg, text.code));
            }
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        // Строки: поиск подстроки и срез (в байтах UTF-8).
        if name == "str_find" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "str_find принимает строку и подстроку",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            let needle = self.emit_expr(&args[1])?;
            for part in [&text, &needle] {
                if part.ty != Type::Str {
                    return Err(self
                        .error(ErrorKind::Type, "str_find работает со строками", line)
                        .expected("str")
                        .received(part.ty.name()));
                }
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            if needle.owned {
                self.temps.push((needle.code.clone(), needle.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call i64 @kor_str_find(ptr {}, ptr {})",
                reg, text.code, needle.code
            ));
            return Ok(Value {
                ty: Type::Num,
                code: reg,
                owned: false,
            });
        }

        if name == "str_char" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "str_char принимает строку и индекс",
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr_as(&args[0], &Type::Str)?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "str_char принимает строку", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let index = self.emit_expr_as(&args[1], &Type::Num)?;
            if index.ty != Type::Num {
                return Err(self
                    .error(ErrorKind::Type, "Индекс str_char должен быть числом", line)
                    .expected("num")
                    .received(index.ty.name()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_str_char(ptr {}, i64 {})",
                reg, text.code, index.code
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        if name == "str_slice" {
            if args.len() != 3 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "str_slice принимает строку, начало и конец",
                        line,
                    )
                    .expected("3 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let text = self.emit_expr(&args[0])?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "str_slice работает со строкой", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            let start = self.emit_expr_as(&args[1], &Type::Num)?;
            let end = self.emit_expr_as(&args[2], &Type::Num)?;
            for part in [&start, &end] {
                if part.ty != Type::Num {
                    return Err(self
                        .error(ErrorKind::Type, "Границы среза — целые числа", line)
                        .expected("num")
                        .received(part.ty.name()));
                }
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let reg = self.reg();
            self.line(&format!(
                "{} = call ptr @kor_str_slice(ptr {}, i64 {}, i64 {})",
                reg, text.code, start.code, end.code
            ));
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        // Файлы: размер и чтение строками.
        if name == "file_size" || name == "file_lines" || name == "read_lines" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает один путь", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let path = self.emit_expr(&args[0])?;
            if path.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Путь должен быть строкой", line)
                    .expected("str")
                    .received(path.ty.name()));
            }
            if path.owned {
                self.temps.push((path.code.clone(), path.ty.clone()));
            }
            let reg = self.reg();
            if name == "file_size" {
                self.line(&format!(
                    "{} = call i64 @kor_file_size(ptr {}, ptr @.kor.file, i32 {})",
                    reg, path.code, line
                ));
                return Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                });
            }
            self.line(&format!(
                "{} = call ptr @kor_file_read_lines(ptr {}, ptr @.kor.file, i32 {})",
                reg, path.code, line
            ));
            return Ok(Value {
                ty: Type::List(Box::new(Type::Str)),
                code: reg,
                owned: true,
            });
        }

        // Файлы: удаление и переименование.
        if name == "remove_file" || name == "rename_file" {
            let expected = if name == "remove_file" { 1 } else { 2 };
            if args.len() != expected {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает {} аргумента", name, expected),
                        line,
                    )
                    .expected(format!("{} аргумента", expected))
                    .received(format!("{} аргументов", args.len())));
            }
            let mut codes = Vec::new();
            for argument in args {
                let value = self.emit_expr(argument)?;
                if value.ty != Type::Str {
                    return Err(self
                        .error(ErrorKind::Type, "Путь должен быть строкой", line)
                        .expected("str")
                        .received(value.ty.name()));
                }
                if value.owned {
                    self.temps.push((value.code.clone(), value.ty.clone()));
                }
                codes.push(value.code);
            }
            let raw = self.reg();
            if name == "remove_file" {
                self.line(&format!("{} = call i64 @kor_file_remove(ptr {})", raw, codes[0]));
            } else {
                self.line(&format!(
                    "{} = call i64 @kor_file_rename(ptr {}, ptr {})",
                    raw, codes[0], codes[1]
                ));
            }
            let flag = self.reg();
            self.line(&format!("{} = icmp ne i64 {}, 0", flag, raw));
            return Ok(Value {
                ty: Type::Bool,
                code: flag,
                owned: false,
            });
        }

        // Файлы: read_file, write_file, append_file, file_exists.
        if name == "read_file" || name == "file_exists" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает один аргумент — путь", name),
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let path = self.emit_expr(&args[0])?;
            if path.ty != Type::Str {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!("{} принимает путь строкой", name),
                        line,
                    )
                    .expected("str")
                    .received(path.ty.name()));
            }
            if path.owned {
                self.temps.push((path.code.clone(), path.ty.clone()));
            }
            let reg = self.reg();
            if name == "read_file" {
                self.line(&format!(
                    "{} = call ptr @kor_file_read(ptr {}, ptr @.kor.file, i32 {})",
                    reg, path.code, line
                ));
                return Ok(Value {
                    ty: Type::Str,
                    code: reg,
                    owned: true,
                });
            }
            self.line(&format!(
                "{} = call i64 @kor_file_exists(ptr {})",
                reg, path.code
            ));
            let flag = self.reg();
            self.line(&format!("{} = icmp ne i64 {}, 0", flag, reg));
            return Ok(Value {
                ty: Type::Bool,
                code: flag,
                owned: false,
            });
        }

        if name == "write_file" || name == "append_file" {
            if args.len() != 2 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("{} принимает путь и текст", name),
                        line,
                    )
                    .expected("2 аргумента")
                    .received(format!("{} аргументов", args.len())));
            }
            let path = self.emit_expr(&args[0])?;
            if path.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Путь должен быть строкой", line)
                    .expected("str")
                    .received(path.ty.name()));
            }
            let text = self.emit_expr(&args[1])?;
            if text.ty != Type::Str {
                return Err(self
                    .error(ErrorKind::Type, "Текст должен быть строкой", line)
                    .expected("str")
                    .received(text.ty.name()));
            }
            if path.owned {
                self.temps.push((path.code.clone(), path.ty.clone()));
            }
            if text.owned {
                self.temps.push((text.code.clone(), text.ty.clone()));
            }
            let append = if name == "append_file" { "1" } else { "0" };
            self.line(&format!(
                "call void @kor_file_write(ptr {}, ptr {}, i64 {}, ptr @.kor.file, i32 {})",
                path.code, text.code, append, line
            ));
            return Ok(Self::void_value());
        }

        // Встроенное преобразование в строку.
        if name == "to_str" {
            if args.len() != 1 {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        "to_str принимает ровно один аргумент",
                        line,
                    )
                    .expected("1 аргумент")
                    .received(format!("{} аргументов", args.len())));
            }
            let value = self.emit_expr_as(&args[0], &Type::Str)?;
            if value.ty.is_container() {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        "to_str не превращает контейнер в строку",
                        line,
                    )
                    .expected("num | float | str | bool | none | ptr")
                    .received(value.ty.name())
                    .hint("Напечатай контейнер целиком: print(items)."));
            }
            let reg = self.reg();
            match value.ty {
                Type::U64 => self.line(&format!(
                    "{} = call ptr @kor_uint_to_str(i64 {})",
                    reg, value.code
                )),
                Type::Num | Type::U8 | Type::I8 | Type::U16 | Type::I32 => self.line(&format!(
                    "{} = call ptr @kor_int_to_str(i64 {})",
                    reg, value.code
                )),
                Type::U32 | Type::Usize => self.line(&format!(
                    "{} = call ptr @kor_uint_to_str(i64 {})",
                    reg, value.code
                )),
                Type::Enum(name) => {
                    let label = self.enum_label(&name, &value.code);
                    self.line(&format!(
                        "{} = call ptr @kor_str_clone(ptr {})",
                        reg, label
                    ));
                }
                Type::Func(_, _) | Type::FuncAny => {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            "to_str не превращает функцию в строку",
                            line,
                        )
                        .expected("num | float | str | bool | none | ptr"));
                }
                Type::Float => self.line(&format!(
                    "{} = call ptr @kor_to_str_float(double {})",
                    reg, value.code
                )),
                Type::Bool => self.line(&format!(
                    "{} = call ptr @kor_to_str_bool(i1 {})",
                    reg, value.code
                )),
                Type::None => self.line(&format!("{} = call ptr @kor_to_str_none()", reg)),
                Type::Str => {
                    self.line(&format!("{} = call ptr @kor_str_clone(ptr {})", reg, value.code))
                }
                Type::Ptr | Type::PtrOf(_) => self.line(&format!(
                    "{} = call ptr @kor_to_str_ptr(ptr {})",
                    reg, value.code
                )),
                Type::List(_) | Type::Dict(_) => unreachable!("контейнеры отсеяны выше"),
                Type::Struct(name) => {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("to_str не превращает структуру {} в строку", name),
                            line,
                        )
                        .expected("num | float | str | bool | none | ptr")
                        .received(name)
                        .hint("Преобразуй поле: to_str(p.x)."));
                }
                Type::Void => {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            "to_str не принимает значение типа void",
                            line,
                        )
                        .expected("num | float | str | bool | none | ptr"))
                }
            }
            return Ok(Value {
                ty: Type::Str,
                code: reg,
                owned: true,
            });
        }

        let signature = match self.signatures.get(name) {
            Some(signature) => signature.clone(),
            None => {
                return Err(self
                    .error(
                        ErrorKind::Compile,
                        format!("Неизвестная функция: {}", name),
                        line,
                    )
                    .expected("объявленная функция")
                    .received(name)
                    .hint("Функции объявляются через fc name(...) -> тип { ... }"))
            }
        };

        if signature.params.len() != args.len() {
            return Err(self
                .error(
                    ErrorKind::Compile,
                    format!(
                        "Функция {} ждёт {} аргументов, а передано {}",
                        name,
                        signature.params.len(),
                        args.len()
                    ),
                    line,
                )
                .expected(format!("{} аргументов", signature.params.len()))
                .received(format!("{} аргументов", args.len())));
        }

        let mut codes: Vec<String> = Vec::new();
        for (argument, (parameter_name, parameter_type)) in
            args.iter().zip(signature.params.iter())
        {
            let value = self.emit_expr_as(argument, parameter_type)?;
            if value.ty != *parameter_type {
                return Err(self
                    .error(
                        ErrorKind::Type,
                        format!(
                            "Аргумент {} должен иметь тип {}, а получил {}",
                            parameter_name,
                            parameter_type.name(),
                            value.ty.name()
                        ),
                        argument.line(),
                    )
                    .expected(parameter_type.name())
                    .received(value.ty.name())
                    .variable(parameter_name));
            }
            codes.push(value.code);
        }

        let arg_list: Vec<String> = signature
            .params
            .iter()
            .zip(codes.iter())
            .map(|((_, ty), code)| format!("{} {}", ir_type(ty), code))
            .collect();

        let return_type = signature.return_type.clone();
        if return_type == Type::Void {
            self.line(&format!("call void @kor_{}({})", name, arg_list.join(", ")));
            return Ok(Value {
                ty: Type::Void,
                code: String::new(),
                owned: false,
            });
        }

        let reg = self.reg();
        self.line(&format!(
            "{} = call {} @kor_{}({})",
            reg,
            ir_type(&return_type),
            name,
            arg_list.join(", ")
        ));
        let owned = return_type.is_reference();
        Ok(Value {
            ty: return_type,
            code: reg,
            owned,
        })
    }

    fn emit_alloc(
        &mut self,
        size: &Expr,
        unit: Option<&str>,
        element: Option<&Type>,
        line: usize,
    ) -> Result<Value, KorError> {
        if element.is_some() && unit.is_some() {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Единицы измерения (B, KB, MB, GB) — только для байтового блока",
                    line,
                )
                .hint("Примеры: alloc(4 KB) для ptr, alloc<num>(1024) для ptr<num>."));
        }

        let size_value = self.emit_expr(size)?;
        if size_value.ty != Type::Num {
            return Err(self
                .error(
                    ErrorKind::Type,
                    "Размер блока памяти должен быть целым числом",
                    line,
                )
                .expected("num")
                .received(size_value.ty.name()));
        }

        let mut size_code = size_value.code;

        // Для ptr<T> размер — это количество элементов, а не байтов.
        let result_type = match element {
            Some(element) => {
                let bytes = self.reg();
                self.line(&format!(
                    "{} = mul i64 {}, {}",
                    bytes,
                    size_code,
                    element.element_size()
                ));
                size_code = bytes;
                Type::PtrOf(Box::new(element.clone()))
            }
            None => {
                if let Some(unit) = unit {
                    let multiplier = UNITS
                        .iter()
                        .find(|(name, _)| *name == unit)
                        .map(|(_, size)| *size)
                        .unwrap_or(1);
                    let constant = self.reg();
                    self.line(&format!("{} = add i64 {}, {}", constant, size_code, multiplier));
                    size_code = constant;
                }
                Type::Ptr
            }
        };

        let reg = self.reg();
        self.line(&format!(
            "{} = call ptr @kor_alloc(i64 {}, ptr @.kor.file, i32 {})",
            reg, size_code, line
        ));
        Ok(Value {
            ty: result_type,
            code: reg,
            owned: false,
        })
    }
}

/// Возвращает ли блок значение на всех путях.
fn block_returns_value(block: &Block) -> bool {
    match block.statements.last() {
        Some(statement) => statement_returns_value(statement),
        None => false,
    }
}

fn statement_returns_value(statement: &Stmt) -> bool {
    match statement {
        Stmt::Return { value, .. } => value.is_some(),
        Stmt::If {
            branches,
            else_block,
            ..
        } => match else_block {
            Some(else_body) => {
                branches
                    .iter()
                    .all(|(_, body)| block_returns_value(body))
                    && block_returns_value(else_body)
            }
            None => false,
        },
        // try возвращает значение, только если это делают и тело, и except:
        // после ошибки управление уходит в except.
        Stmt::Try {
            body, except_body, ..
        } => block_returns_value(body) && block_returns_value(except_body),
        // switch возвращает значение, если это делают все case и default.
        Stmt::Switch { cases, default, .. } => {
            default
                .as_ref()
                .is_some_and(|body| block_returns_value(body))
                && cases.iter().all(|(_, body)| block_returns_value(body))
        }
        _ => false,
    }
}

/// Переприсваивается ли переменная `name` внутри блока (включая вложенные).
/// Нужно, чтобы решить, можно ли передать ссылочный параметр как заимствованный:
/// если параметр нигде не переприсваивается, функция отдаёт его без retain/release.
/// Возврат параметра безопасен и без этого: `return` сам делает retain, как и
/// любое сохранение в переменную, список или словарь.
fn block_rebinds(block: &Block, name: &str) -> bool {
    block.statements.iter().any(|statement| match statement {
        Stmt::Assign { name: target, .. } => target == name,
        Stmt::If {
            branches,
            else_block,
            ..
        } => {
            branches
                .iter()
                .any(|(_, body)| block_rebinds(body, name))
                || else_block
                    .as_ref()
                    .is_some_and(|body| block_rebinds(body, name))
        }
        Stmt::While { body, .. }
        | Stmt::For { body, .. }
        | Stmt::ForRange { body, .. } => block_rebinds(body, name),
        Stmt::Try {
            body, except_body, ..
        } => block_rebinds(body, name) || block_rebinds(except_body, name),
        _ => false,
    })
}

/// Вызывается ли функция `name` где-то в блоке (то есть рекурсивна ли она).
fn block_calls(block: &Block, name: &str) -> bool {
    block
        .statements
        .iter()
        .any(|statement| statement_calls(statement, name))
}

fn statement_calls(statement: &Stmt, name: &str) -> bool {
    match statement {
        Stmt::VarDecl { value, .. } => expr_calls(value, name),
        Stmt::Assign { value, .. } => expr_calls(value, name),
        Stmt::IndexAssign { index, value, .. } => {
            expr_calls(index, name) || expr_calls(value, name)
        }
        Stmt::FieldAssign { value, .. } => expr_calls(value, name),
        Stmt::If {
            branches,
            else_block,
            ..
        } => {
            branches.iter().any(|(condition, body)| {
                expr_calls(condition, name) || block_calls(body, name)
            }) || else_block
                .as_ref()
                .is_some_and(|body| block_calls(body, name))
        }
        Stmt::While {
            condition, body, ..
        } => expr_calls(condition, name) || block_calls(body, name),
        Stmt::For { iterable, body, .. } => {
            expr_calls(iterable, name) || block_calls(body, name)
        }
        Stmt::ForRange {
            start, end, body, ..
        } => expr_calls(start, name) || expr_calls(end, name) || block_calls(body, name),
        Stmt::Return { value, .. } => value.as_ref().is_some_and(|v| expr_calls(v, name)),
        Stmt::Print { args, .. } => args.iter().any(|arg| expr_calls(arg, name)),
        Stmt::Try {
            body, except_body, ..
        } => block_calls(body, name) || block_calls(except_body, name),
        Stmt::DoWhile { body, condition, .. } => {
            expr_calls(condition, name) || block_calls(body, name)
        }
        Stmt::Switch {
            value,
            cases,
            default,
            ..
        } => {
            expr_calls(value, name)
                || cases.iter().any(|(case_value, body)| {
                    expr_calls(case_value, name) || block_calls(body, name)
                })
                || default
                    .as_ref()
                    .is_some_and(|body| block_calls(body, name))
        }
        Stmt::ExprStmt { expr, .. } => expr_calls(expr, name),
        Stmt::Break { .. } | Stmt::Continue { .. } | Stmt::Free { .. } => false,
    }
}

fn expr_calls(expr: &Expr, name: &str) -> bool {
    match expr {
        Expr::Call { name: callee, args, .. } => {
            callee == name || args.iter().any(|arg| expr_calls(arg, name))
        }
        Expr::Binary { left, right, .. } => {
            expr_calls(left, name) || expr_calls(right, name)
        }
        Expr::Ternary {
            condition,
            then_branch,
            else_branch,
            ..
        } => {
            expr_calls(condition, name)
                || expr_calls(then_branch, name)
                || expr_calls(else_branch, name)
        }
        Expr::Unary { operand, .. } => expr_calls(operand, name),
        Expr::Alloc { size, .. } => expr_calls(size, name),
        Expr::Index { index, .. } => expr_calls(index, name),
        Expr::ListNew { capacity, .. } => capacity
            .as_ref()
            .is_some_and(|value| expr_calls(value, name)),
        Expr::MethodCall {
            receiver, args, ..
        } => expr_calls(receiver, name) || args.iter().any(|arg| expr_calls(arg, name)),
        Expr::Field { object, .. } => expr_calls(object, name),
        Expr::StructNew { args, .. } => args.iter().any(|arg| expr_calls(arg, name)),
        _ => false,
    }
}

/// Упоминается ли переменная `name` в выражении.
fn expr_uses(expr: &Expr, name: &str) -> bool {
    match expr {
        Expr::Var { name: other, .. } => other == name,
        Expr::Binary { left, right, .. } => expr_uses(left, name) || expr_uses(right, name),
        Expr::Ternary {
            condition,
            then_branch,
            else_branch,
            ..
        } => {
            expr_uses(condition, name)
                || expr_uses(then_branch, name)
                || expr_uses(else_branch, name)
        }
        Expr::Unary { operand, .. } => expr_uses(operand, name),
        Expr::Call { args, .. } => args.iter().any(|arg| expr_uses(arg, name)),
        Expr::Alloc { size, .. } => expr_uses(size, name),
        Expr::Index { index, .. } => expr_uses(index, name),
        Expr::ListNew { capacity, .. } => capacity
            .as_ref()
            .is_some_and(|value| expr_uses(value, name)),
        Expr::MethodCall {
            receiver, args, ..
        } => expr_uses(receiver, name) || args.iter().any(|arg| expr_uses(arg, name)),
        Expr::Field { object, .. } => expr_uses(object, name),
        Expr::StructNew { args, .. } => args.iter().any(|arg| expr_uses(arg, name)),
        _ => false,
    }
}

/// Можно ли вычислить выражение один раз до цикла: литерал или арифметика
/// над переменными, которые тело цикла не переприсваивает.
fn expr_loop_invariant(expr: &Expr, body: &Block) -> bool {
    match expr {
        Expr::Num { .. } | Expr::Float { .. } | Expr::Str { .. } | Expr::Bool { .. }
        | Expr::NoneLit { .. } => true,
        Expr::Var { name, .. } => !block_rebinds(body, name),
        Expr::Binary { left, right, .. } => {
            expr_loop_invariant(left, body) && expr_loop_invariant(right, body)
        }
        Expr::Unary { operand, .. } => expr_loop_invariant(operand, body),
        _ => false,
    }
}

/// Узнаёт цикл вида `while i < N { ... v.append(...) ...; i += 1 }` и
/// возвращает имя списка и границу N: тогда компилятор заказывает ёмкость
/// заранее. Проверка нарочно строгая — один безусловный append верхнего
/// уровня и инкремент счётчика; если условие не выполнено, подсказки нет
/// (переоценить ёмкость безопасно, но лишнюю память тратить не хочется).
fn append_loop_hint(condition: &Expr, body: &Block) -> Option<(String, Expr)> {
    let (counter, bound) = match condition {
        Expr::Binary {
            op: BinOp::Lt,
            left,
            right,
            ..
        } => match (&**left, &**right) {
            (Expr::Var { name, .. }, b @ (Expr::Var { .. } | Expr::Num { .. })) => {
                (name.clone(), (*b).clone())
            }
            _ => return None,
        },
        _ => return None,
    };

    let mut incremented = false;
    let mut appended: Option<String> = None;
    let mut appends = 0;
    for statement in &body.statements {
        match statement {
            Stmt::Assign { name, value, .. } if *name == counter => {
                if let Expr::Binary {
                    op: BinOp::Add,
                    left,
                    right,
                    ..
                } = value
                {
                    let same = matches!(&**left, Expr::Var { name: other, .. } if *other == counter);
                    let unit = matches!(&**right, Expr::Num { value: 1, .. });
                    if same && unit {
                        incremented = true;
                    }
                }
            }
            Stmt::ExprStmt {
                expr:
                    Expr::MethodCall {
                        receiver, method, ..
                    },
                ..
            } if method == "append" => {
                appends += 1;
                if let Expr::Var { name, .. } = &**receiver {
                    appended = Some(name.clone());
                } else {
                    return None;
                }
            }
            _ => {}
        }
    }
    if !incremented || appends != 1 {
        return None;
    }
    appended.map(|name| (name, bound))
}
/// Узнаёт цикл `while i < N { s += "x"; i += 1 }` (ровно два утверждения):
/// его можно заменить одним разливом байта. Возвращает счётчик, границу,
/// имя строки и сам байт.
fn repeat_append_loop(condition: &Expr, body: &Block) -> Option<(String, Expr, String, u8)> {
    let (counter, bound) = match condition {
        Expr::Binary {
            op: BinOp::Lt,
            left,
            right,
            ..
        } => match (&**left, &**right) {
            (Expr::Var { name, .. }, b @ (Expr::Var { .. } | Expr::Num { .. })) => {
                (name.clone(), (*b).clone())
            }
            _ => return None,
        },
        _ => return None,
    };
    if body.statements.len() != 2 {
        return None;
    }
    let mut incremented = false;
    let mut appended: Option<(String, u8)> = None;
    for statement in &body.statements {
        if let Stmt::Assign { name, value, .. } = statement {
            let Expr::Binary {
                op: BinOp::Add,
                left,
                right,
                ..
            } = value
            else {
                continue;
            };
            if *name == counter {
                let same = matches!(&**left, Expr::Var { name: other, .. } if *other == counter);
                let unit = matches!(&**right, Expr::Num { value: 1, .. });
                if same && unit {
                    incremented = true;
                }
                continue;
            }
            if let (Expr::Var { name: text_name, .. }, Expr::Str { value: literal, .. }) =
                (&**left, &**right)
            {
                if **text_name == *name {
                    let bytes = literal.as_bytes();
                    if bytes.len() == 1 {
                        appended = Some((name.clone(), bytes[0]));
                    }
                }
            }
        }
    }
    if !incremented {
        return None;
    }
    appended.map(|(text, byte)| (counter, bound, text, byte))
}
/// Узнаёт цикл `while i < N { v.append(i); i += 1 }`: список заполняется
/// подряд идущими числами, значит его можно заполнить одним проходом.
fn fill_range_loop(condition: &Expr, body: &Block) -> Option<(String, Expr, String, Option<Expr>)> {
    let (counter, bound) = match condition {
        Expr::Binary {
            op: BinOp::Lt,
            left,
            right,
            ..
        } => match (&**left, &**right) {
            (Expr::Var { name, .. }, b @ (Expr::Var { .. } | Expr::Num { .. })) => {
                (name.clone(), (*b).clone())
            }
            _ => return None,
        },
        _ => return None,
    };
    if body.statements.len() != 2 {
        return None;
    }
    let mut incremented = false;
    let mut list: Option<String> = None;
    let mut constant: Option<Expr> = None;
    for statement in &body.statements {
        match statement {
            Stmt::Assign { name, value, .. } if *name == counter => {
                if let Expr::Binary {
                    op: BinOp::Add,
                    left,
                    right,
                    ..
                } = value
                {
                    let same = matches!(&**left, Expr::Var { name: other, .. } if *other == counter);
                    let unit = matches!(&**right, Expr::Num { value: 1, .. });
                    if same && unit {
                        incremented = true;
                    }
                }
            }
            Stmt::ExprStmt {
                expr:
                    Expr::MethodCall {
                        receiver,
                        method,
                        args,
                        ..
                    },
                ..
            } if method == "append" && args.len() == 1 => {
                let Expr::Var { name: list_name, .. } = &**receiver else {
                    return None;
                };
                let argument = &args[0];
                // `v.append(i)` — подряд идущие числа, их заполняет один
                // проход. Всё остальное, что зависит от счётчика (`i % 1000`),
                // на каждой итерации своё: одно значение на весь список
                // записывать нельзя.
                if matches!(argument, Expr::Var { name, .. } if *name == counter) {
                    constant = None;
                } else if expr_uses(argument, &counter) || !expr_loop_invariant(argument, body) {
                    return None;
                } else {
                    constant = Some(argument.clone());
                }
                list = Some(list_name.clone());
            }
            _ => {}
        }
    }
    if !incremented {
        return None;
    }
    list.map(|name| (counter, bound, name, constant))
}
/// Разворачивает цепочку `a + b + c` в список слагаемых, чтобы `s += a+b+c`
/// можно было дописать по кускам и не строить временную строку.
fn flatten_string_add<'a>(expr: &'a Expr, out: &mut Vec<&'a Expr>) {
    if let Expr::Binary {
        op: BinOp::Add,
        left,
        right,
        ..
    } = expr
    {
        flatten_string_add(left, out);
        flatten_string_add(right, out);
    } else {
        out.push(expr);
    }
}

// --- подъём items/len списка на вход в цикл -------------------------------

/// Методы списка, которые не меняют ни длину, ни адрес элементов.
fn list_read_method(method: &str) -> bool {
    matches!(method, "len" | "get" | "set")
}

/// Собирает списки, к которым тело цикла обращается по индексу или через
/// len/get/set: только для них есть смысл поднимать items/len.
fn collect_list_reads_block(block: &Block, out: &mut HashSet<String>) {
    for statement in &block.statements {
        collect_list_reads_stmt(statement, out);
    }
}

fn collect_list_reads_stmt(statement: &Stmt, out: &mut HashSet<String>) {
    match statement {
        Stmt::VarDecl { value, .. } | Stmt::Assign { value, .. } => {
            collect_list_reads_expr(value, out)
        }
        Stmt::IndexAssign { index, value, .. } => {
            collect_list_reads_expr(index, out);
            collect_list_reads_expr(value, out);
        }
        Stmt::FieldAssign { value, .. } => collect_list_reads_expr(value, out),
        Stmt::If {
            branches,
            else_block,
            ..
        } => {
            for (condition, body) in branches {
                collect_list_reads_expr(condition, out);
                collect_list_reads_block(body, out);
            }
            if let Some(body) = else_block {
                collect_list_reads_block(body, out);
            }
        }
        Stmt::While {
            condition, body, ..
        } => {
            collect_list_reads_expr(condition, out);
            collect_list_reads_block(body, out);
        }
        Stmt::For { iterable, body, .. } => {
            collect_list_reads_expr(iterable, out);
            collect_list_reads_block(body, out);
        }
        Stmt::ForRange {
            start, end, body, ..
        } => {
            collect_list_reads_expr(start, out);
            collect_list_reads_expr(end, out);
            collect_list_reads_block(body, out);
        }
        Stmt::Return { value, .. } => {
            if let Some(value) = value {
                collect_list_reads_expr(value, out);
            }
        }
        Stmt::Print { args, .. } => {
            for arg in args {
                collect_list_reads_expr(arg, out);
            }
        }
        Stmt::Try {
            body, except_body, ..
        } => {
            collect_list_reads_block(body, out);
            collect_list_reads_block(except_body, out);
        }
        Stmt::DoWhile { body, condition, .. } => {
            collect_list_reads_expr(condition, out);
            collect_list_reads_block(body, out);
        }
        Stmt::Switch {
            value,
            cases,
            default,
            ..
        } => {
            collect_list_reads_expr(value, out);
            for (case_value, body) in cases {
                collect_list_reads_expr(case_value, out);
                collect_list_reads_block(body, out);
            }
            if let Some(body) = default {
                collect_list_reads_block(body, out);
            }
        }
        Stmt::ExprStmt { expr, .. } => collect_list_reads_expr(expr, out),
        Stmt::Break { .. } | Stmt::Continue { .. } | Stmt::Free { .. } => {}
    }
}

fn collect_list_reads_expr(expr: &Expr, out: &mut HashSet<String>) {
    match expr {
        Expr::Index { name, index, .. } => {
            out.insert(name.clone());
            collect_list_reads_expr(index, out);
        }
        Expr::MethodCall {
            receiver,
            method,
            args,
            ..
        } => {
            if list_read_method(method) {
                if let Expr::Var { name, .. } = &**receiver {
                    out.insert(name.clone());
                }
            }
            collect_list_reads_expr(receiver, out);
            for arg in args {
                collect_list_reads_expr(arg, out);
            }
        }
        Expr::Binary { left, right, .. } => {
            collect_list_reads_expr(left, out);
            collect_list_reads_expr(right, out);
        }
        Expr::Ternary {
            condition,
            then_branch,
            else_branch,
            ..
        } => {
            collect_list_reads_expr(condition, out);
            collect_list_reads_expr(then_branch, out);
            collect_list_reads_expr(else_branch, out);
        }
        Expr::Unary { operand, .. } => collect_list_reads_expr(operand, out),
        Expr::Call { args, .. } => {
            for arg in args {
                collect_list_reads_expr(arg, out);
            }
        }
        Expr::Alloc { size, .. } => collect_list_reads_expr(size, out),
        Expr::ListNew { capacity, .. } => {
            if let Some(value) = capacity {
                collect_list_reads_expr(value, out);
            }
        }
        Expr::Field { object, .. } => collect_list_reads_expr(object, out),
        Expr::StructNew { args, .. } => {
            for arg in args {
                collect_list_reads_expr(arg, out);
            }
        }
        _ => {}
    }
}

/// Меняет ли тело длину или адрес элементов списка `name`.
fn list_mutated(block: &Block, name: &str) -> bool {
    block.statements.iter().any(|statement| {
        stmt_mutates_list(statement, name)
    })
}

fn stmt_mutates_list(statement: &Stmt, name: &str) -> bool {
    match statement {
        Stmt::VarDecl { value, .. } | Stmt::Assign { value, .. } => {
            expr_mutates_list(value, name)
        }
        Stmt::IndexAssign { index, value, .. } => {
            expr_mutates_list(index, name) || expr_mutates_list(value, name)
        }
        Stmt::FieldAssign { value, .. } => expr_mutates_list(value, name),
        Stmt::If {
            branches,
            else_block,
            ..
        } => {
            branches.iter().any(|(condition, body)| {
                expr_mutates_list(condition, name) || list_mutated(body, name)
            }) || else_block
                .as_ref()
                .is_some_and(|body| list_mutated(body, name))
        }
        Stmt::While {
            condition, body, ..
        } => expr_mutates_list(condition, name) || list_mutated(body, name),
        Stmt::For { iterable, body, .. } => {
            expr_mutates_list(iterable, name) || list_mutated(body, name)
        }
        Stmt::ForRange {
            start, end, body, ..
        } => {
            expr_mutates_list(start, name)
                || expr_mutates_list(end, name)
                || list_mutated(body, name)
        }
        Stmt::Return { value, .. } => value
            .as_ref()
            .is_some_and(|value| expr_mutates_list(value, name)),
        Stmt::Print { args, .. } => args.iter().any(|arg| expr_mutates_list(arg, name)),
        Stmt::Try {
            body, except_body, ..
        } => list_mutated(body, name) || list_mutated(except_body, name),
        Stmt::DoWhile { body, condition, .. } => {
            expr_mutates_list(condition, name) || list_mutated(body, name)
        }
        Stmt::Switch {
            value,
            cases,
            default,
            ..
        } => {
            expr_mutates_list(value, name)
                || cases.iter().any(|(case_value, body)| {
                    expr_mutates_list(case_value, name) || list_mutated(body, name)
                })
                || default
                    .as_ref()
                    .is_some_and(|body| list_mutated(body, name))
        }
        Stmt::Free { name: target, .. } => target == name,
        Stmt::ExprStmt { expr, .. } => expr_mutates_list(expr, name),
        Stmt::Break { .. } | Stmt::Continue { .. } => false,
    }
}

fn expr_mutates_list(expr: &Expr, name: &str) -> bool {
    match expr {
        Expr::MethodCall {
            receiver,
            method,
            args,
            ..
        } => {
            let changes = match &**receiver {
                Expr::Var { name: target, .. } => target == name && !list_read_method(method),
                _ => false,
            };
            changes
                || expr_mutates_list(receiver, name)
                || args.iter().any(|arg| expr_mutates_list(arg, name))
        }
        Expr::Binary { left, right, .. } => {
            expr_mutates_list(left, name) || expr_mutates_list(right, name)
        }
        Expr::Ternary {
            condition,
            then_branch,
            else_branch,
            ..
        } => {
            expr_mutates_list(condition, name)
                || expr_mutates_list(then_branch, name)
                || expr_mutates_list(else_branch, name)
        }
        Expr::Unary { operand, .. } => expr_mutates_list(operand, name),
        Expr::Call { name: callee, args, .. } => {
            callee == "sort" && args.iter().any(|arg| matches!(arg, Expr::Var { name: target, .. } if target == name))
                || args.iter().any(|arg| expr_mutates_list(arg, name))
        }
        Expr::Alloc { size, .. } => expr_mutates_list(size, name),
        Expr::Index { index, .. } => expr_mutates_list(index, name),
        Expr::ListNew { capacity, .. } => capacity
            .as_ref()
            .is_some_and(|value| expr_mutates_list(value, name)),
        Expr::Field { object, .. } => expr_mutates_list(object, name),
        Expr::StructNew { args, .. } => args.iter().any(|arg| expr_mutates_list(arg, name)),
        _ => false,
    }
}

/// Имена, чей контейнер может измениться под другим именем: переменная
/// переприсваивается, передаётся в вызов, кладётся в контейнер, возвращается
/// или получается копией другого имени.
fn escaped_lists(block: &Block) -> HashSet<String> {
    let mut out = HashSet::new();
    collect_escapes_block(block, &mut out);
    out
}

fn collect_escapes_block(block: &Block, out: &mut HashSet<String>) {
    for statement in &block.statements {
        collect_escapes_stmt(statement, out);
    }
}

fn collect_escapes_stmt(statement: &Stmt, out: &mut HashSet<String>) {
    match statement {
        Stmt::VarDecl { name, value, .. } => {
            if matches!(value, Expr::Var { .. }) {
                out.insert(name.clone());
            }
            collect_escapes_value(value, out);
            collect_escapes_expr(value, out);
        }
        Stmt::Assign { name, value, .. } => {
            out.insert(name.clone());
            collect_escapes_value(value, out);
            collect_escapes_expr(value, out);
        }
        Stmt::IndexAssign { index, value, .. } => {
            collect_escapes_value(value, out);
            collect_escapes_expr(index, out);
            collect_escapes_expr(value, out);
        }
        Stmt::FieldAssign { value, .. } => {
            collect_escapes_value(value, out);
            collect_escapes_expr(value, out);
        }
        Stmt::If {
            branches,
            else_block,
            ..
        } => {
            for (condition, body) in branches {
                collect_escapes_expr(condition, out);
                collect_escapes_block(body, out);
            }
            if let Some(body) = else_block {
                collect_escapes_block(body, out);
            }
        }
        Stmt::While {
            condition, body, ..
        } => {
            collect_escapes_expr(condition, out);
            collect_escapes_block(body, out);
        }
        Stmt::For { iterable, body, .. } => {
            collect_escapes_expr(iterable, out);
            collect_escapes_block(body, out);
        }
        Stmt::ForRange {
            start, end, body, ..
        } => {
            collect_escapes_expr(start, out);
            collect_escapes_expr(end, out);
            collect_escapes_block(body, out);
        }
        Stmt::Return { value, .. } => {
            if let Some(value) = value {
                collect_escapes_value(value, out);
                collect_escapes_expr(value, out);
            }
        }
        Stmt::Print { args, .. } => {
            for arg in args {
                collect_escapes_expr(arg, out);
            }
        }
        Stmt::Try {
            body, except_body, ..
        } => {
            collect_escapes_block(body, out);
            collect_escapes_block(except_body, out);
        }
        Stmt::DoWhile { body, condition, .. } => {
            collect_escapes_expr(condition, out);
            collect_escapes_block(body, out);
        }
        Stmt::Switch {
            value,
            cases,
            default,
            ..
        } => {
            collect_escapes_expr(value, out);
            for (case_value, body) in cases {
                collect_escapes_expr(case_value, out);
                collect_escapes_block(body, out);
            }
            if let Some(body) = default {
                collect_escapes_block(body, out);
            }
        }
        Stmt::Free { name, .. } => {
            out.insert(name.clone());
        }
        Stmt::ExprStmt { expr, .. } => collect_escapes_expr(expr, out),
        Stmt::Break { .. } | Stmt::Continue { .. } => {}
    }
}

/// Значение кладётся в переменную, контейнер или возвращается — контейнер
/// под этим именем может измениться.
fn collect_escapes_value(expr: &Expr, out: &mut HashSet<String>) {
    match expr {
        Expr::Var { name, .. } => {
            out.insert(name.clone());
        }
        Expr::Binary { left, right, .. } => {
            collect_escapes_value(left, out);
            collect_escapes_value(right, out);
        }
        Expr::Unary { operand, .. } => collect_escapes_value(operand, out),
        _ => {}
    }
}

fn collect_escapes_expr(expr: &Expr, out: &mut HashSet<String>) {
    match expr {
        Expr::Call { name, args, .. } => {
            // len только читает; остальные встроенные и пользовательские
            // функции вправе сохранить контейнер у себя.
            if name != "len" {
                for arg in args {
                    collect_escapes_value(arg, out);
                }
            }
            for arg in args {
                collect_escapes_expr(arg, out);
            }
        }
        Expr::MethodCall {
            receiver, args, ..
        } => {
            collect_escapes_expr(receiver, out);
            for arg in args {
                collect_escapes_value(arg, out);
                collect_escapes_expr(arg, out);
            }
        }
        Expr::Binary { left, right, .. } => {
            collect_escapes_expr(left, out);
            collect_escapes_expr(right, out);
        }
        Expr::Ternary {
            condition,
            then_branch,
            else_branch,
            ..
        } => {
            collect_escapes_expr(condition, out);
            collect_escapes_expr(then_branch, out);
            collect_escapes_expr(else_branch, out);
        }
        Expr::Unary { operand, .. } => collect_escapes_expr(operand, out),
        Expr::Index { index, .. } => collect_escapes_expr(index, out),
        Expr::Alloc { size, .. } => collect_escapes_expr(size, out),
        Expr::ListNew { capacity, .. } => {
            if let Some(value) = capacity {
                collect_escapes_expr(value, out);
            }
        }
        Expr::Field { object, .. } => collect_escapes_expr(object, out),
        Expr::StructNew { args, .. } => {
            for arg in args {
                collect_escapes_value(arg, out);
                collect_escapes_expr(arg, out);
            }
        }
        _ => {}
    }
}
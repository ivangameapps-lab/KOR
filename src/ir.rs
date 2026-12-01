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
use std::fmt::Write as _;

use crate::ast::{BinOp, Block, Expr, FuncDecl, Program, Stmt, UnOp};
use crate::errors::{ErrorKind, KorError};
use crate::lexer::UNITS;
use crate::runtime::{runtime_module, Target};
use crate::types::Type;

/// Тип значения в IR.
fn ir_type(ty: Type) -> &'static str {
    match ty {
        Type::Num => "i64",
        Type::Float => "double",
        Type::Bool => "i1",
        Type::Str | Type::Ptr | Type::None => "ptr",
        Type::Void => "void",
    }
}

/// Локальная переменная.
#[derive(Debug, Clone)]
struct Local {
    slot: String,
    ty: Type,
}

/// Область видимости.
struct Scope {
    vars: HashMap<String, Local>,
    /// Слоты строковых переменных — их нужно освободить при выходе из области.
    str_locals: Vec<String>,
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

/// Генератор LLVM IR.
pub struct Emitter<'a> {
    file: &'a str,
    globals: String,
    global_counter: usize,
    functions: String,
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
    temps: Vec<String>,
    terminated: bool,
    current_function: String,
}

/// Генерирует модуль LLVM IR для программы.
pub fn generate(program: &Program, file: &str, target: Target) -> Result<String, KorError> {
    let mut emitter = Emitter {
        file,
        globals: String::new(),
        global_counter: 0,
        functions: String::new(),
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
        terminated: false,
        current_function: String::new(),
    };

    for declaration in &program.functions {
        emitter.signatures.insert(
            declaration.name.clone(),
            Signature {
                params: declaration
                    .params
                    .iter()
                    .map(|p| (p.name.clone(), p.ty))
                    .collect(),
                return_type: declaration.return_type,
            },
        );
    }

    if !emitter.signatures.contains_key("main") {
        return Err(KorError::compile("В программе нет точки входа")
            .in_file(file)
            .hint("Добавь функцию fc main() -> void { ... } — с неё начинается выполнение."));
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
    let _ = writeln!(out, "; Сгенерировано korc — компилятор языка KOR 0.1");
    let _ = writeln!(out, "source_filename = \"{}\"", file);
    let _ = writeln!(out, "target triple = \"{}\"", target.triple());
    let _ = writeln!(out);
    out.push_str(&runtime_module(target));
    out.push_str(&emitter.globals);
    out.push_str(&emitter.functions);
    Ok(out)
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
        let ir = ir_type(ty);
        self.allocas.push(format!("  %{} = alloca {}\n", name, ir));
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

    fn declare(&mut self, name: &str, ty: Type, line: usize) -> Result<String, KorError> {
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
        let slot = self.slot(ty);
        let scope = self.scopes.last_mut().expect("область видимости");
        if ty == Type::Str {
            scope.str_locals.push(slot.clone());
        }
        scope.vars.insert(
            name.to_string(),
            Local {
                slot: slot.clone(),
                ty,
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
            str_locals: Vec::new(),
        });
        self.slot_counter = 0;
        self.reg_counter = 0;
        self.terminated = false;
        self.temps.clear();
        self.current_function = declaration.name.clone();
        self.func_index += 1;

        // Программа переключает консоль на UTF-8, чтобы русский текст печатался
        // читаемо в однобайтовой консоли Windows.
        if is_main {
            self.line("call void @kor_console_init()");
        }

        // Параметры занимают первые слоты: значение копируется в ячейку памяти.
        let mut param_slots: Vec<String> = Vec::new();
        for parameter in &declaration.params {
            let slot = self.slot(parameter.ty);
            param_slots.push(slot.clone());
            self.scopes[0].vars.insert(
                parameter.name.clone(),
                Local {
                    slot: slot.clone(),
                    ty: parameter.ty,
                },
            );
            if parameter.ty == Type::Str {
                self.scopes[0].str_locals.push(slot.clone());
                // Параметр — заимствованная ссылка: callee берёт своё владение.
                let reg = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", reg, slot));
                self.line(&format!("call void @kor_str_retain(ptr {})", reg));
            }
        }

        // Тело функции.
        self.emit_block(&declaration.body)?;

        // Освобождение строковых параметров при нормальном выходе.
        self.emit_scope_releases();

        // Терминатор.
        if !self.terminated {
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
                self.line(&format!("ret {} {}", ir_type(declaration.return_type), zero));
            }
        }

        let params: Vec<String> = declaration
            .params
            .iter()
            .enumerate()
            .map(|(index, p)| format!("{} %arg{}", ir_type(p.ty), index))
            .collect();

        // Копируем аргументы в ячейки памяти.
        for (index, parameter) in declaration.params.iter().enumerate() {
            self.allocas.push(format!(
                "  store {} %arg{}, ptr %{}\n",
                ir_type(parameter.ty),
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
            ir_type(declaration.return_type).to_string()
        };

        let mut text = format!("define {} @{}({}) {{\n", return_type, name, params.join(", "));
        text.push_str("entry:\n");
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
            str_locals: Vec::new(),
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

    /// Освобождает строковые переменные текущей области видимости.
    fn emit_scope_releases(&mut self) {
        let slots = match self.scopes.last() {
            Some(scope) => scope.str_locals.clone(),
            None => return,
        };
        for slot in slots.iter().rev() {
            let reg = self.reg();
            self.line(&format!("{} = load ptr, ptr %{}", reg, slot));
            self.line(&format!("call void @kor_str_release(ptr {})", reg));
        }
    }

    /// Освобождает строковые переменные всех областей видимости (выход из функции).
    fn emit_all_scope_releases(&mut self) {
        let scopes: Vec<Vec<String>> = self
            .scopes
            .iter()
            .map(|scope| scope.str_locals.clone())
            .collect();
        for slots in scopes.iter().rev() {
            for slot in slots.iter().rev() {
                let reg = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", reg, slot));
                self.line(&format!("call void @kor_str_release(ptr {})", reg));
            }
        }
    }

    /// Освобождает временные строки текущего утверждения.
    fn release_temps(&mut self) {
        let temps = std::mem::take(&mut self.temps);
        for temp in temps {
            self.line(&format!("call void @kor_str_release(ptr {})", temp));
        }
    }

    fn emit_statement(&mut self, statement: &Stmt) -> Result<bool, KorError> {
        match statement {
            Stmt::VarDecl {
                ty,
                name,
                value,
                line,
            } => {
                let slot = self.declare(name, *ty, *line)?;
                let value = if let Expr::Input { .. } = value {
                    self.emit_input(*ty, *line)?
                } else {
                    let value = self.emit_expr(value)?;
                    if value.ty != *ty {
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

                if value.ty == Type::Str {
                    self.line(&format!("call void @kor_str_retain(ptr {})", value.code));
                    if value.owned {
                        self.temps.push(value.code.clone());
                    }
                }
                self.line(&format!(
                    "store {} {}, ptr %{}",
                    ir_type(value.ty),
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
                let value = self.emit_expr(value)?;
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
                if local.ty == Type::Str {
                    let old = self.reg();
                    self.line(&format!("{} = load ptr, ptr %{}", old, local.slot));
                    self.line(&format!("call void @kor_str_release(ptr {})", old));
                    self.line(&format!("call void @kor_str_retain(ptr {})", value.code));
                    if value.owned {
                        self.temps.push(value.code.clone());
                    }
                }
                self.line(&format!(
                    "store {} {}, ptr %{}",
                    ir_type(local.ty),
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
                if local.ty != Type::Ptr {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Индексация доступна только для типа ptr, а {} — {}",
                                name,
                                local.ty.name()
                            ),
                            *line,
                        )
                        .expected("ptr")
                        .received(local.ty.name())
                        .variable(name)
                        .hint("Указатель создаётся так: ptr:data = alloc(128)"));
                }
                let pointer = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", pointer, local.slot));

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
                    pointer, index.code, value.code, line
                ));
                self.release_temps();
                Ok(false)
            }

            Stmt::If {
                branches,
                else_block,
                line,
            } => {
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
                line,
            } => {
                let cond_label = self.label("while.cond");
                let body_label = self.label("while.body");
                let end_label = self.label("while.end");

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
                let terminated = self.emit_block(body)?;
                if !terminated {
                    self.line(&format!("br label %{}", cond_label));
                }
                self.line(&format!("{}:", end_label));
                self.terminated = false;
                Ok(false)
            }

            Stmt::Return { value, line } => {
                let return_type = self
                    .signatures
                    .get(&self.current_function)
                    .map(|s| s.return_type)
                    .unwrap_or(Type::Void);

                match value {
                    Some(expression) => {
                        let value = self.emit_expr(expression)?;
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
                        if return_type == Type::Str {
                            if value.owned {
                                // Владение переходит вызывающему — времена не освобождаем.
                                self.temps.retain(|temp| temp != &value.code);
                            } else {
                                self.line(&format!("call void @kor_str_retain(ptr {})", value.code));
                            }
                        }
                        self.release_temps();
                        self.emit_all_scope_releases();
                        self.line(&format!("ret {} {}", ir_type(return_type), value.code));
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
                        self.line("ret void");
                        self.terminated = true;
                        Ok(true)
                    }
                }
            }

            Stmt::Print { args, .. } => {
                for (index, argument) in args.iter().enumerate() {
                    let value = self.emit_expr(argument)?;
                    if value.ty == Type::Str && value.owned {
                        self.temps.push(value.code.clone());
                    }
                    match value.ty {
                        Type::Num => {
                            self.line(&format!("call void @kor_print_int(i64 {})", value.code))
                        }
                        Type::Float => {
                            self.line(&format!("call void @kor_print_float(double {})", value.code))
                        }
                        Type::Bool => {
                            self.line(&format!("call void @kor_print_bool(i1 {})", value.code))
                        }
                        Type::Str => {
                            self.line(&format!("call void @kor_print_str(ptr {})", value.code))
                        }
                        Type::None => self.line("call void @kor_print_none()"),
                        Type::Ptr => {
                            self.line(&format!("call void @kor_print_ptr(ptr {})", value.code))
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

            Stmt::Free { name, line } => {
                let local = self.lookup(name, *line)?;
                if local.ty != Type::Ptr {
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
                let value = self.emit_expr(expr)?;
                if value.ty == Type::Str && value.owned {
                    self.temps.push(value.code.clone());
                }
                self.release_temps();
                Ok(false)
            }
        }
    }

    /// Чтение значения с клавиатуры: тип определяется объявлением переменной.
    fn emit_input(&mut self, ty: Type, line: usize) -> Result<Value, KorError> {
        let reg = self.reg();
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
            owned: ty == Type::Str,
        })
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
                code: format!("{:?}", value),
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
                let local = self.lookup(name, *line)?;
                let reg = self.reg();
                self.line(&format!(
                    "{} = load {}, ptr %{}",
                    reg,
                    ir_type(local.ty),
                    local.slot
                ));
                Ok(Value {
                    ty: local.ty,
                    code: reg,
                    owned: false,
                })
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
                        match value.ty {
                            Type::Num => {
                                self.line(&format!("{} = sub i64 0, {}", reg, value.code))
                            }
                            _ => self.line(&format!("{} = fneg double {}", reg, value.code)),
                        }
                        Ok(Value {
                            ty: value.ty,
                            code: reg,
                            owned: false,
                        })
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
                }
            }
            Expr::Binary {
                op,
                left,
                right,
                line,
            } => self.emit_binary(*op, left, right, *line),
            Expr::Call { name, args, line } => self.emit_call(name, args, *line),
            Expr::Alloc { size, unit, line } => self.emit_alloc(size, unit.as_deref(), *line),
            Expr::Index { name, index, line } => {
                let local = self.lookup(name, *line)?;
                if local.ty != Type::Ptr {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!(
                                "Индексация доступна только для типа ptr, а {} — {}",
                                name,
                                local.ty.name()
                            ),
                            *line,
                        )
                        .expected("ptr")
                        .received(local.ty.name())
                        .variable(name)
                        .hint("Указатель создаётся так: ptr:data = alloc(128)"));
                }
                let pointer = self.reg();
                self.line(&format!("{} = load ptr, ptr %{}", pointer, local.slot));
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
                    reg, pointer, index.code, line
                ));
                Ok(Value {
                    ty: Type::Num,
                    code: reg,
                    owned: false,
                })
            }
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
        match op {
            BinOp::And | BinOp::Or => self.emit_short_circuit(op, left, right, line),
            _ => {
                let left_value = self.emit_expr(left)?;
                let right_value = self.emit_expr(right)?;
                self.emit_binary_values(op, left_value, right_value, line)
            }
        }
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
                self.line(&format!(
                    "br i1 {}, label %{}, label %{}",
                    left_value.code, rhs_label, end_label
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
                self.line(&format!("{}:", end_label));
                self.line(&format!("store i1 false, ptr %{}", result_slot));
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

    fn emit_binary_values(
        &mut self,
        op: BinOp,
        left: Value,
        right: Value,
        line: usize,
    ) -> Result<Value, KorError> {
        match op {
            BinOp::And | BinOp::Or => {
                // Логические операторы обрабатываются отдельно — короткое замыкание.
                unreachable!("логические операторы обрабатываются в emit_short_circuit")
            }

            BinOp::Eq | BinOp::Ne => {
                if !left.ty.comparable_with(right.ty) {
                    return Err(self
                        .error(
                            ErrorKind::Type,
                            format!("Нельзя сравнить {} и {}", left.ty.name(), right.ty.name()),
                            line,
                        )
                        .expected(left.ty.name())
                        .received(right.ty.name()));
                }
                let reg = self.reg();
                match (left.ty, right.ty) {
                    (Type::Str, Type::Str) => {
                        let cmp = self.reg();
                        self.line(&format!(
                            "{} = call i32 @strcmp(ptr {}, ptr {})",
                            cmp, left.code, right.code
                        ));
                        self.line(&format!("{} = icmp eq i32 {}, 0", reg, cmp));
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
                        let ir = ir_type(left.ty);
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
                if !left.ty.ordered_with(right.ty) {
                    return Err(self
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
                        .received(format!("{} и {}", left.ty.name(), right.ty.name())));
                }
                let reg = self.reg();
                let float_predicate = match op {
                    BinOp::Lt => "olt",
                    BinOp::Le => "ole",
                    BinOp::Gt => "ogt",
                    _ => "oge",
                };
                let int_predicate = match op {
                    BinOp::Lt => "slt",
                    BinOp::Le => "sle",
                    BinOp::Gt => "sgt",
                    _ => "sge",
                };
                match (left.ty, right.ty) {
                    (Type::Str, Type::Str) => {
                        let cmp = self.reg();
                        self.line(&format!(
                            "{} = call i32 @strcmp(ptr {}, ptr {})",
                            cmp, left.code, right.code
                        ));
                        self.line(&format!("{} = icmp {} i32 {}, 0", reg, int_predicate, cmp));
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

            BinOp::Add => {
                if left.ty == Type::Str && right.ty == Type::Str {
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
                let result = left.ty.numeric_result(right.ty);
                let (left_code, right_code) = self.to_common_type(left, right, result);
                let reg = self.reg();
                let (op_name, ir) = match result {
                    Type::Num => ("add", "i64"),
                    _ => ("fadd", "double"),
                };
                self.line(&format!("{} = {} {} {}, {}", reg, op_name, ir, left_code, right_code));
                Ok(Value {
                    ty: result,
                    code: reg,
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
                let result = left.ty.numeric_result(right.ty);
                let (left_code, right_code) = self.to_common_type(left, right, result);
                let reg = self.reg();
                let (op_name, ir) = match (op, result) {
                    (BinOp::Sub, Type::Num) => ("sub", "i64"),
                    (BinOp::Sub, _) => ("fsub", "double"),
                    (_, Type::Num) => ("mul", "i64"),
                    (_, _) => ("fmul", "double"),
                };
                self.line(&format!("{} = {} {} {}, {}", reg, op_name, ir, left_code, right_code));
                Ok(Value {
                    ty: result,
                    code: reg,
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
                let result = left.ty.numeric_result(right.ty);
                if result == Type::Num {
                    self.check_zero(Type::Num, &right.code, line);
                    let reg = self.reg();
                    self.line(&format!("{} = sdiv i64 {}, {}", reg, left.code, right.code));
                    Ok(Value {
                        ty: Type::Num,
                        code: reg,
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
                let result = left.ty.numeric_result(right.ty);
                if result == Type::Num {
                    self.check_zero(Type::Num, &right.code, line);
                    let reg = self.reg();
                    self.line(&format!("{} = srem i64 {}, {}", reg, left.code, right.code));
                    Ok(Value {
                        ty: Type::Num,
                        code: reg,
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
        if value.ty == Type::Num {
            let reg = self.reg();
            self.line(&format!("{} = sitofp i64 {} to double", reg, value.code));
            reg
        } else {
            value.code
        }
    }

    /// Проверка деления на ноль.
    fn check_zero(&mut self, ty: Type, code: &str, line: usize) {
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

    fn emit_call(&mut self, name: &str, args: &[Expr], line: usize) -> Result<Value, KorError> {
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
            let value = self.emit_expr(&args[0])?;
            let reg = self.reg();
            match value.ty {
                Type::Num => self.line(&format!(
                    "{} = call ptr @kor_to_str_int(i64 {})",
                    reg, value.code
                )),
                Type::Float => self.line(&format!(
                    "{} = call ptr @kor_to_str_float(double {})",
                    reg, value.code
                )),
                Type::Bool => self.line(&format!(
                    "{} = select i1 {}, ptr @.kor.fmt.true, ptr @.kor.fmt.false",
                    reg, value.code
                )),
                Type::None => self.line(&format!(
                    "{} = select i1 true, ptr @.kor.fmt.none, ptr @.kor.fmt.none",
                    reg
                )),
                Type::Str => {
                    self.line(&format!("{} = call ptr @kor_str_clone(ptr {})", reg, value.code))
                }
                Type::Ptr => self.line(&format!(
                    "{} = call ptr @kor_to_str_ptr(ptr {})",
                    reg, value.code
                )),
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
            let value = self.emit_expr(argument)?;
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
            .map(|((_, ty), code)| format!("{} {}", ir_type(*ty), code))
            .collect();

        let return_type = signature.return_type;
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
            ir_type(return_type),
            name,
            arg_list.join(", ")
        ));
        Ok(Value {
            ty: return_type,
            code: reg,
            owned: return_type == Type::Str,
        })
    }

    fn emit_alloc(
        &mut self,
        size: &Expr,
        unit: Option<&str>,
        line: usize,
    ) -> Result<Value, KorError> {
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

        let reg = self.reg();
        self.line(&format!(
            "{} = call ptr @kor_alloc(i64 {}, ptr @.kor.file, i32 {})",
            reg, size_code, line
        ));
        Ok(Value {
            ty: Type::Ptr,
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
        _ => false,
    }
}

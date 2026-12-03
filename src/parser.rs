//! Парсер KOR — рекурсивный спуск.
//!
//! Грамматика:
//!
//! ```text
//! program   := funcDecl*
//! funcDecl  := 'fc' IDENT '(' params? ')' '->' type block
//! params    := param (',' param)*
//! param     := type ':' IDENT
//! type      := 'num' | 'float' | 'str' | 'bool' | 'none' | 'ptr'
//! block     := '{' statement* '}'
//! ```

use crate::ast::{
    BinOp, Block, EnumDecl, Expr, FuncDecl, Import, Param, Program, Stmt, StructDecl, UnOp,
};
use crate::errors::KorError;
use crate::lexer::{Lexer, Token, Tok, UNITS};
use crate::types::{from_keyword, is_container_keyword, is_type_keyword, Type};

/// Приоритеты бинарных операторов (больше — крепче связывает).
fn precedence(op: &str) -> Option<u8> {
    Some(match op {
        "or" => 1,
        "and" => 2,
        "==" | "!=" | "<" | "<=" | ">" | ">=" => 4,
        "|" => 5,
        "^" => 6,
        "&" => 7,
        "<<" | ">>" | ">>>" => 8,
        "+" | "-" => 9,
        "*" | "/" | "%" | "div" => 10,
        _ => return None,
    })
}

/// Приоритет префиксного оператора `not`.
const NOT_PRECEDENCE: u8 = 3;

/// Приоритет унарных `-`, `+`, `~`: выше любого бинарного.
const UNARY_PRECEDENCE: u8 = 11;

/// Парсер KOR.
pub struct Parser {
    tokens: Vec<Token>,
    pos: usize,
    file: String,
    /// Имена структур, объявленных в файле: по ним парсер отличает
    /// конструктор `Point(1, 2)` от вызова функции и `Point` от имени.
    struct_names: Vec<String>,
    /// Имена перечислений: по ним парсер узнаёт тип `Color` и `Color.Red`.
    enum_names: Vec<String>,
    /// Подключённые модули (`add: math`) — для `math::abs(x)`.
    modules: Vec<String>,
}

impl Parser {
    pub fn new(tokens: Vec<Token>, file: &str) -> Self {
        Parser {
            tokens,
            pos: 0,
            file: file.to_string(),
            struct_names: Vec::new(),
            enum_names: Vec::new(),
            modules: Vec::new(),
        }
    }

    /// Имена перечислений — как и структуры, собираем заранее.
    fn collect_enum_names(&mut self) {
        for index in 0..self.tokens.len() {
            if self.tokens[index].keyword() != Some("enum") {
                continue;
            }
            if let Some(name) = self.tokens.get(index + 1).and_then(|token| token.ident()) {
                if !self.enum_names.iter().any(|known| known == name) {
                    self.enum_names.push(name.to_string());
                }
            }
        }
    }

    fn is_enum_name(&self, name: &str) -> bool {
        self.enum_names.iter().any(|known| known == name)
    }

    /// Имя модуля из пути `add:`: `lib/math.kor` -> `math`.
    fn record_module(&mut self, path: &str) {
        let file = path
            .rsplit(['/', '\\'])
            .next()
            .unwrap_or(path)
            .trim_end_matches(".kor");
        if !file.is_empty() && !self.modules.iter().any(|known| known == file) {
            self.modules.push(file.to_string());
        }
    }

    /// Заранее собирает имена структур, чтобы конструктор был известен
    /// даже в функции, объявленной раньше структуры.
    fn collect_struct_names(&mut self) {
        for index in 0..self.tokens.len() {
            if self.tokens[index].keyword() != Some("struct") {
                continue;
            }
            if let Some(name) = self.tokens.get(index + 1).and_then(|token| token.ident()) {
                if !self.struct_names.iter().any(|known| known == name) {
                    self.struct_names.push(name.to_string());
                }
            }
        }
    }

    fn is_struct_name(&self, name: &str) -> bool {
        self.struct_names.iter().any(|known| known == name)
    }

    // --- служебное -------------------------------------------------------

    fn current(&self) -> Token {
        self.tokens[self.pos].clone()
    }

    fn advance(&mut self) -> Token {
        let token = self.tokens[self.pos].clone();
        if !matches!(token.tok, Tok::Eof) {
            self.pos += 1;
        }
        token
    }

    fn error(&self, message: impl Into<String>, token: &Token) -> KorError {
        KorError::syntax(message)
            .at(token.line)
            .in_file(&self.file)
    }

    fn match_op(&mut self, op: &str) -> bool {
        if self.current().op() == Some(op) {
            self.advance();
            true
        } else {
            false
        }
    }

    fn expect_op(&mut self, op: &str) -> Result<Token, KorError> {
        let token = self.current();
        if token.op() == Some(op) {
            return Ok(self.advance());
        }
        Err(self
            .error(format!("Ожидалось {:?}", op), &token)
            .expected(op)
            .received(token.describe()))
    }

    /// Закрывающая `>` типа. Лексер склеивает `>>` в оператор сдвига,
    /// поэтому во вложенном типе (`list<ptr<num>>`) одну `>` отделяем.
    fn close_type(&mut self) -> Result<(), KorError> {
        match self.current().op() {
            Some(">") => {
                self.advance();
                Ok(())
            }
            Some(">>") => {
                self.tokens[self.pos].tok = Tok::Op(">".to_string());
                Ok(())
            }
            Some(">>>") => {
                self.tokens[self.pos].tok = Tok::Op(">>".to_string());
                Ok(())
            }
            _ => self.expect_op(">").map(|_| ()),
        }
    }
    fn expect_keyword(&mut self, keyword: &str) -> Result<Token, KorError> {
        let token = self.current();
        if token.keyword() == Some(keyword) {
            return Ok(self.advance());
        }
        Err(self
            .error(format!("Ожидалось ключевое слово {}", keyword), &token)
            .expected(keyword)
            .received(token.describe()))
    }

    fn expect_ident(&mut self) -> Result<Token, KorError> {
        let token = self.current();
        if token.ident().is_some() {
            return Ok(self.advance());
        }
        Err(self
            .error("Ожидалось имя", &token)
            .expected("имя")
            .received(token.describe()))
    }

    fn skip_newlines(&mut self) {
        while matches!(self.current().tok, Tok::Newline) {
            self.advance();
        }
    }

    fn skip_separators(&mut self) {
        loop {
            if matches!(self.current().tok, Tok::Newline) {
                self.advance();
                continue;
            }
            if self.current().op() == Some(";") {
                self.advance();
                continue;
            }
            return;
        }
    }

    /// Ищет ближайшее из ключевых слов после переносов строк, не сдвигая курсор.
    fn find_following(&self, keywords: &[&str]) -> Option<usize> {
        let mut index = self.pos;
        while index < self.tokens.len() && matches!(self.tokens[index].tok, Tok::Newline) {
            index += 1;
        }
        let token = &self.tokens[index];
        if let Tok::Keyword(word) = &token.tok {
            if keywords.contains(&word.as_str()) {
                return Some(index);
            }
        }
        None
    }

    // --- программа --------------------------------------------------------

    pub fn parse_program(&mut self) -> Result<Program, KorError> {
        self.collect_struct_names();
        self.collect_enum_names();

        let mut functions: Vec<FuncDecl> = Vec::new();
        let mut structs: Vec<StructDecl> = Vec::new();
        let mut enums: Vec<EnumDecl> = Vec::new();
        let mut imports: Vec<Import> = Vec::new();
        let mut encoding: Option<String> = None;
        let mut mem_level: Option<String> = None;

        loop {
            self.skip_newlines();
            let token = self.current();
            if matches!(token.tok, Tok::Eof) {
                break;
            }
            if token.op() == Some(";") {
                self.advance();
                continue;
            }
            // `set_encoding := utf-8` — необязательная директива первой строки.
            if token.ident() == Some("set_encoding")
                && self.tokens.get(self.pos + 1).and_then(|t| t.op()) == Some(":=")
            {
                if encoding.is_some() {
                    return Err(self
                        .error("set_encoding уже указана", &token)
                        .hint("Кодировка объявляется один раз на файл."));
                }
                encoding = Some(self.parse_encoding()?);
                continue;
            }
            // `level_mem := auto | manual` — обязательная директива программы.
            if token.ident() == Some("level_mem")
                && self.tokens.get(self.pos + 1).and_then(|t| t.op()) == Some(":=")
            {
                if mem_level.is_some() {
                    return Err(self
                        .error("level_mem уже указан", &token)
                        .hint("Уровень памяти объявляется один раз на файл: level_mem := auto или level_mem := manual."));
                }
                mem_level = Some(self.parse_mem_level()?);
                continue;
            }
            if token.keyword() == Some("enum") {
                let declaration = self.parse_enum_decl()?;
                if enums.iter().any(|e| e.name == declaration.name) {
                    return Err(self
                        .error(
                            format!("Перечисление {} уже объявлено", declaration.name),
                            &token,
                        )
                        .hint("Имя перечисления должно быть уникальным в программе."));
                }
                enums.push(declaration);
                continue;
            }
            if token.keyword() == Some("struct") {
                let declaration = self.parse_struct_decl()?;
                if structs.iter().any(|s| s.name == declaration.name) {
                    return Err(self
                        .error(
                            format!("Структура {} уже объявлена", declaration.name),
                            &token,
                        )
                        .hint("Имя структуры должно быть уникальным в программе."));
                }
                structs.push(declaration);
                continue;
            }
            if token.keyword() == Some("fc") {
                let declaration = self.parse_func_decl()?;
                if functions.iter().any(|f| f.name == declaration.name) {
                    return Err(self
                        .error(
                            format!("Функция {} уже объявлена", declaration.name),
                            &token,
                        )
                        .hint("Имя функции должно быть уникальным в программе."));
                }
                functions.push(declaration);
                continue;
            }
            // `add: файл` — импорт. Ключевым словом add не является, чтобы
            // функцию можно было назвать add (см. `fc add(...)` в примерах).
            if token.ident() == Some("add")
                && self.tokens.get(self.pos + 1).and_then(|t| t.op()) == Some(":")
            {
                let import = self.parse_import()?;
                self.record_module(&import.path);
                imports.push(import);
                continue;
            }
            if matches!(token.keyword(), Some("while") | Some("for")) {
                return Err(self
                    .error("Цикл вне функции", &token)
                    .expected("fc main() -> void { ... }")
                    .received(token.describe())
                    .hint("Циклы пишутся внутри функции: оберни код в fc main() -> void { ... }."));
            }
            if matches!(token.keyword(), Some("if") | Some("elif") | Some("else")) {
                return Err(self
                    .error("Условие вне функции", &token)
                    .expected("fc main() -> void { ... }")
                    .received(token.describe())
                    .hint("if/elif/else пишутся внутри функции: оберни код в fc main() -> void { ... }."));
            }
            if matches!(
                token.keyword(),
                Some("break") | Some("continue") | Some("return") | Some("print")
            ) {
                return Err(self
                    .error("Код вне функции", &token)
                    .expected("fc main() -> void { ... }")
                    .received(token.describe())
                    .hint("На верхнем уровне разрешены только add:, set_encoding и объявления переменных."));
            }
            if token.keyword() == Some("fn") {
                return Err(self
                    .error("Ключевое слово fn в KOR не используется", &token)
                    .hint("Все функции объявляются через fc. Точка входа: fc main() -> void { ... }"));
            }
            return Err(self
                .error("На верхнем уровне разрешены только объявления функций и add:", &token)
                .expected("fc | add:")
                .received(token.describe())
                .hint("Перенесите код в тело функции fc main() -> void { ... }."));
        }

        Ok(Program {
            functions,
            structs,
            enums,
            imports,
            encoding,
            mem_level,
        })
    }

    /// `level_mem := auto | manual` — как управляется память ссылочных значений.
    fn parse_mem_level(&mut self) -> Result<String, KorError> {
        self.advance(); // level_mem
        self.expect_op(":=")?;
        let token = self.current();
        let value = match token.ident() {
            Some(word) => word.to_string(),
            None => {
                return Err(self
                    .error("Уровень памяти не указан", &token)
                    .expected("auto | manual")
                    .received(token.describe())
                    .hint("Напиши level_mem := auto (автоосвобождение) или level_mem := manual (память живёт до конца программы)."))
            }
        };
        let normalized = value.to_lowercase();
        if normalized != "auto" && normalized != "manual" {
            return Err(self
                .error(
                    format!("Неизвестный уровень памяти: {}", value),
                    &token,
                )
                .expected("auto | manual")
                .received(value)
                .hint("level_mem := auto — строки и контейнеры освобождаются автоматически; level_mem := manual — автоматическое освобождение выключено."));
        }
        self.advance();
        Ok(normalized)
    }

    /// `set_encoding := utf-8` (можно в кавычках: `set_encoding := "utf-8"`).
    fn parse_encoding(&mut self) -> Result<String, KorError> {
        let start = self.current();
        self.advance(); // set_encoding
        self.expect_op(":=")?;

        let mut text = String::new();
        if let Tok::Str(value) = &self.current().tok {
            text = value.clone();
            self.advance();
        } else {
            loop {
                let token = self.current();
                match &token.tok {
                    Tok::Ident(part) => {
                        text.push_str(part);
                        self.advance();
                    }
                    Tok::Int(value) => {
                        text.push_str(&value.to_string());
                        self.advance();
                    }
                    Tok::Op(op) if op == "-" || op == "_" || op == "." => {
                        text.push_str(op);
                        self.advance();
                    }
                    _ => break,
                }
            }
        }

        let normalized = text.to_lowercase().replace('_', "-");
        if normalized != "utf-8" && normalized != "utf8" {
            return Err(self
                .error(format!("Кодировка {} не поддерживается", text), &start)
                .expected("utf-8")
                .received(text.clone())
                .hint("KOR работает только с UTF-8. Пример: set_encoding := utf-8"));
        }
        Ok("utf-8".to_string())
    }

    /// `add: math` (math.kor рядом) или `add: "lib/io.kor"`.
    fn parse_import(&mut self) -> Result<Import, KorError> {
        let start = self.current();
        self.advance(); // add
        self.expect_op(":")?;
        let token = self.current();
        let path = if let Tok::Str(text) = &token.tok {
            let text = text.clone();
            self.advance();
            text
        } else if let Some(name) = token.ident() {
            let mut name = name.to_string();
            self.advance();
            // Разрешаем `add: math.kor` и `add: math` — второе станет math.kor.
            while self.current().op() == Some(".") {
                self.advance();
                let part = self.expect_ident()?;
                name.push('.');
                name.push_str(part.ident().unwrap_or(""));
            }
            if !name.ends_with(".kor") {
                name.push_str(".kor");
            }
            name
        } else {
            return Err(self
                .error("После add: ожидается имя файла", &token)
                .expected("\"файл.kor\" или имя")
                .received(token.describe())
                .hint("Пример: add: io — подключит io.kor рядом с программой."));
        };
        if path.is_empty() {
            return Err(self
                .error("Пустое имя файла в add:", &token)
                .expected("\"файл.kor\" или имя")
                .hint("Пример: add: io"));
        }
        Ok(Import {
            path,
            line: start.line,
        })
    }

    fn parse_func_decl(&mut self) -> Result<FuncDecl, KorError> {
        let start = self.current();
        self.expect_keyword("fc")?;
        let name_token = self.expect_ident()?;
        self.expect_op("(")?;

        let mut params: Vec<Param> = Vec::new();
        if self.current().op() != Some(")") {
            loop {
                let type_token = self.current();
                let ty = self.parse_type(false)?;
                self.expect_op(":")?;
                let param_name = self.expect_ident()?;
                if params.iter().any(|p| p.name == param_name.ident().unwrap_or("")) {
                    return Err(self
                        .error(
                            format!(
                                "Параметр {} объявлен дважды",
                                param_name.ident().unwrap_or("")
                            ),
                            &param_name,
                        )
                        .hint("Имена параметров должны быть разными."));
                }
                params.push(Param {
                    name: param_name.ident().unwrap_or("").to_string(),
                    ty,
                    line: type_token.line,
                });
                if !self.match_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        self.expect_op("->")?;
        let return_type = self.parse_type(true)?;
        let body = self.parse_block()?;

        Ok(FuncDecl {
            name: name_token.ident().unwrap_or("").to_string(),
            params,
            return_type,
            body,
            line: start.line,
        })
    }

    fn parse_struct_decl(&mut self) -> Result<StructDecl, KorError> {
        let start = self.current();
        self.expect_keyword("struct")?;
        let name_token = self.expect_ident()?;
        let name = name_token.ident().unwrap_or("").to_string();
        self.expect_op("{")?;

        let mut fields: Vec<(String, Type)> = Vec::new();
        loop {
            self.skip_separators();
            let token = self.current();
            if token.op() == Some("}") {
                self.advance();
                break;
            }
            if matches!(token.tok, Tok::Eof) {
                return Err(self
                    .error("Не найдена закрывающая скобка '}' структуры", &token)
                    .expected("}")
                    .hint("Поля структуры пишутся внутри { }: struct Point { num:x num:y }."));
            }
            let (field_name, field_type) = self.parse_struct_field(&name)?;
            if fields.iter().any(|(known, _)| *known == field_name) {
                return Err(self
                    .error(
                        format!("Поле {} объявлено в структуре {} дважды", field_name, name),
                        &token,
                    )
                    .variable(&field_name)
                    .hint("Имена полей структуры должны быть разными."));
            }
            fields.push((field_name, field_type));
        }

        Ok(StructDecl {
            name,
            fields,
            line: start.line,
        })
    }

    /// Одно поле структуры: `num:x`, `float:y`, `bool:flag`.
    fn parse_struct_field(&mut self, struct_name: &str) -> Result<(String, Type), KorError> {
        let type_token = self.current();
        let ty = self.parse_type(false)?;
        if !matches!(ty, Type::Num | Type::Float | Type::Bool) {
            return Err(KorError::type_error(format!(
                "Поле структуры {} не может иметь тип {}",
                struct_name,
                ty.name()
            ))
            .at(type_token.line)
            .in_file(&self.file)
            .expected("num | float | bool")
            .received(ty.name())
            .hint("Поля структуры бывают только num, float и bool: str, list, dict, ptr и вложенные структуры не поддерживаются."));
        }
        self.expect_op(":")?;
        let field_token = self.expect_ident()?;
        Ok((
            field_token.ident().unwrap_or("").to_string(),
            ty,
        ))
    }

    fn parse_type(&mut self, allow_void: bool) -> Result<Type, KorError> {
        let token = self.current();
        if let Some(word) = token.keyword() {
            if word == "void" {
                if !allow_void {
                    return Err(self
                        .error("Тип void можно использовать только как тип возвращаемого значения", &token)
                        .expected("num | float | str | bool | none | ptr | list<...> | dict<...>")
                        .received("void"));
                }
                self.advance();
                return Ok(Type::Void);
            }
            if is_container_keyword(word) {
                let container = word.to_string();
                self.advance();
                if self.current().op() != Some("<") {
                    return Err(self
                        .error(
                            format!("После {} ожидается <тип элемента>", container),
                            &self.current(),
                        )
                        .expected(if container == "dict" {
                            "dict<str, num>".to_string()
                        } else {
                            "list<num>".to_string()
                        })
                        .received(self.current().describe())
                        .hint(if container == "dict" {
                            "Ключи словаря всегда строки: dict<str, num>."
                        } else {
                            "Пример: list<num>."
                        }));
                }
                self.advance();
                let first = self.parse_type(false)?;
                if container == "dict" {
                    if first != Type::Str {
                        return Err(self
                            .error(
                                "Ключом словаря может быть только str",
                                &self.current(),
                            )
                            .expected("str")
                            .received(first.name())
                            .hint("Словарь объявляется так: dict<str, num>."));
                    }
                    self.expect_op(",")?;
                    let value = self.parse_type(false)?;
                    if !value.is_scalar_element() {
                        return Err(self
                            .error(
                                "Значением словаря может быть только num | float | str | bool | none",
                                &self.current(),
                            )
                            .expected("num | float | str | bool | none")
                            .received(value.name())
                            .hint("Вложенные контейнеры пока не поддерживаются."));
                    }
                    self.close_type()?;
                    return Ok(Type::Dict(Box::new(value)));
                }
                if !first.is_scalar_element() {
                    return Err(self
                        .error(
                            "Элементом list может быть только num | float | str | bool | none",
                            &self.current(),
                        )
                        .expected("num | float | str | bool | none")
                        .received(first.name())
                        .hint("Вложенные контейнеры пока не поддерживаются."));
                }
                self.close_type()?;
                return Ok(Type::List(Box::new(first)));
            }
            if word == "fn" {
                self.advance();
                return Ok(Type::FuncAny);
            }
            if word == "ptr" {
                self.advance();
                if self.current().op() == Some("<") {
                    self.advance();
                    let element = self.parse_type(false)?;
                    if !element.is_numeric() {
                        return Err(self
                            .error("ptr<T> поддерживает только числовые типы", &self.current())
                            .expected("num | u8 | u16 | i32 | float")
                            .received(element.name())
                            .hint("Байтовый блок — это просто ptr: ptr:data = alloc(128)."));
                    }
                    self.close_type()?;
                    return Ok(Type::PtrOf(Box::new(element)));
                }
                return Ok(Type::Ptr);
            }
            if is_type_keyword(word) {
                let ty = from_keyword(word).unwrap();
                self.advance();
                return Ok(ty);
            }
        }
        // Имя пользовательской структуры — полноценный тип переменной.
        if let Some(name) = token.ident() {
            if self.is_struct_name(name) {
                let ty = Type::Struct(name.to_string());
                self.advance();
                return Ok(ty);
            }
            if self.is_enum_name(name) {
                let ty = Type::Enum(name.to_string());
                self.advance();
                return Ok(ty);
            }
        }
        Err(self
            .error("Ожидался тип переменной", &token)
            .expected("num | float | str | bool | none | ptr | list<...> | dict<...>")
            .received(token.describe()))
    }

    // --- блоки и утверждения ---------------------------------------------

    fn parse_block(&mut self) -> Result<Block, KorError> {
        let open = self.expect_op("{")?;
        let mut statements: Vec<Stmt> = Vec::new();

        loop {
            self.skip_separators();
            let token = self.current();
            if token.op() == Some("}") {
                self.advance();
                return Ok(Block {
                    statements,
                    line: open.line,
                });
            }
            if matches!(token.tok, Tok::Eof) {
                return Err(self
                    .error("Не найдена закрывающая скобка '}'", &token)
                    .expected("}")
                    .hint("Проверьте, что все блоки закрыты."));
            }
            statements.push(self.parse_statement()?);
            self.expect_statement_end()?;
        }
    }

    fn expect_statement_end(&mut self) -> Result<(), KorError> {
        let token = self.current();
        if matches!(token.tok, Tok::Newline | Tok::Eof) {
            self.advance();
            return Ok(());
        }
        if token.op() == Some(";") {
            self.advance();
            return Ok(());
        }
        if token.op() == Some("}") {
            return Ok(());
        }
        Err(self
            .error("Ожидался конец утверждения", &token)
            .expected("перенос строки или ';'")
            .received(token.describe())
            .hint("Поставьте ';' или перенесите следующую строку."))
    }

    fn parse_statement(&mut self) -> Result<Stmt, KorError> {
        if let Some(statement) = self.try_parse_labeled_loop()? {
            return Ok(statement);
        }
        let token = self.current();

        if let Some(word) = token.keyword() {
            if is_type_keyword(word) {
                return self.parse_var_decl(false);
            }
            match word {
                "const" => {
                    self.advance();
                    // `const Point:p = ...` — константа типа структуры.
                    if self.current().ident().is_some()
                        && self.tokens.get(self.pos + 1).and_then(|t| t.op()) == Some(":")
                    {
                        return self.parse_named_var_decl(true);
                    }
                    return self.parse_var_decl(true);
                }
                "if" => return self.parse_if(),
                "while" => return self.parse_while(),
                "for" => return self.parse_for(),
                "do" => return self.parse_do_while(),
                "switch" => return self.parse_switch(),
                "match" => return self.parse_match(),
                "try" => return self.parse_try(),
                "break" => {
                    let start = self.current();
                    self.expect_keyword("break")?;
                    let label = self.parse_loop_label(start.line);
                    return Ok(Stmt::Break {
                        label,
                        line: start.line,
                    });
                }
                "continue" => {
                    let start = self.current();
                    self.expect_keyword("continue")?;
                    let label = self.parse_loop_label(start.line);
                    return Ok(Stmt::Continue {
                        label,
                        line: start.line,
                    });
                }
                "return" => return self.parse_return(),
                "print" => return self.parse_print(),
                "free" => return self.parse_free(),
                "fn" => {
                    return Err(self
                        .error("Ключевое слово fn в KOR не используется", &token)
                        .hint("Все функции объявляются через fc. Точка входа: fc main() -> void { ... }."));
                }
                _ => {}
            }
        }

        if token.ident().is_some() {
            // `Point:p = ...` — объявление переменной типа структуры.
            if self.tokens.get(self.pos + 1).and_then(|t| t.op()) == Some(":") {
                return self.parse_named_var_decl(false);
            }
            if self.next_is_assignment() {
                return self.parse_assign_or_index();
            }
            return self.parse_expr_stmt();
        }

        self.parse_expr_stmt()
    }

    /// Метка после `break`/`continue` на той же строке: `break outer`.
    fn parse_loop_label(&mut self, line: usize) -> Option<String> {
        let token = self.current();
        if token.line != line {
            return None;
        }
        match token.ident() {
            Some(name) => {
                let name = name.to_string();
                self.advance();
                Some(name)
            }
            None => None,
        }
    }

    /// `метка: while|for|do ...` — цикл с меткой для break/continue.
    fn try_parse_labeled_loop(&mut self) -> Result<Option<Stmt>, KorError> {
        let token = self.current();
        let name = match token.ident() {
            Some(name) => name.to_string(),
            None => return Ok(None),
        };
        if self.tokens.get(self.pos + 1).and_then(|t| t.op()) != Some(":") {
            return Ok(None);
        }
        let is_loop = matches!(
            self.tokens.get(self.pos + 2).and_then(|t| t.keyword()),
            Some("while") | Some("for") | Some("do")
        );
        if !is_loop {
            return Ok(None);
        }
        self.advance(); // имя
        self.advance(); // :
        let mut statement = match self.current().keyword() {
            Some("while") => self.parse_while()?,
            Some("for") => self.parse_for()?,
            _ => self.parse_do_while()?,
        };
        match &mut statement {
            Stmt::While { label, .. }
            | Stmt::For { label, .. }
            | Stmt::ForRange { label, .. }
            | Stmt::DoWhile { label, .. } => *label = Some(name),
            _ => {}
        }
        Ok(Some(statement))
    }

    /// Начинается ли утверждение с присваивания (`x = ...`, `p[i] = ...`
    /// или `p.x = ...`).
    fn next_is_assignment(&self) -> bool {
        let next = match self.tokens.get(self.pos + 1) {
            Some(token) => token,
            None => return false,
        };
        if next.op() == Some("=") {
            return true;
        }
        // Составные присваивания: `x += 1`, `x -= 1`, ...
        if let Some(operator) = next.op() {
            if operator == "+=" || operator == "-=" || operator == "*=" || operator == "%=" {
                return true;
            }
        }
        // `p.x = ...` — запись поля структуры.
        if next.op() == Some(".") {
            let field = self.tokens.get(self.pos + 2);
            let after = self.tokens.get(self.pos + 3);
            return field.and_then(|token| token.ident()).is_some()
                && after.and_then(|token| token.op()) == Some("=");
        }
        if next.op() != Some("[") {
            return false;
        }
        // Ищем закрывающую скобку индекса и смотрим, что идёт после неё.
        let mut depth = 0usize;
        let mut index = self.pos + 1;
        while index < self.tokens.len() {
            match self.tokens[index].op() {
                Some("[") => depth += 1,
                Some("]") => {
                    depth -= 1;
                    if depth == 0 {
                        return self
                            .tokens
                            .get(index + 1)
                            .and_then(|token| token.op())
                            == Some("=");
                    }
                }
                _ => {}
            }
            index += 1;
        }
        false
    }

    fn parse_var_decl(&mut self, constant: bool) -> Result<Stmt, KorError> {
        let type_token = self.current();
        let ty = self.parse_type(false)?;
        self.expect_op(":")?;
        let name_token = self.expect_ident()?;
        self.expect_op("=")?;
        let value = self.parse_expr(0)?;
        Ok(Stmt::VarDecl {
            ty,
            name: name_token.ident().unwrap_or("").to_string(),
            value,
            constant,
            line: type_token.line,
        })
    }

    /// `Point:p = Point(1, 2)` — переменная типа пользовательской структуры.
    fn parse_named_var_decl(&mut self, constant: bool) -> Result<Stmt, KorError> {
        let type_token = self.current();
        let name = type_token.ident().unwrap_or("").to_string();
        let ty = if self.is_struct_name(&name) {
            Type::Struct(name)
        } else if self.is_enum_name(&name) {
            Type::Enum(name)
        } else {
            return Err(self
                .error(format!("Неизвестный тип {}", name), &type_token)
                .expected("объявленная структура или перечисление")
                .received(name)
                .hint("Объяви тип: struct Point { ... } или enum Color { ... }."));
        };
        self.advance(); // имя типа
        self.expect_op(":")?;
        let name_token = self.expect_ident()?;
        self.expect_op("=")?;
        let value = self.parse_expr(0)?;
        Ok(Stmt::VarDecl {
            ty,
            name: name_token.ident().unwrap_or("").to_string(),
            value,
            constant,
            line: type_token.line,
        })
    }

    fn parse_assign_or_index(&mut self) -> Result<Stmt, KorError> {
        let name_token = self.advance();
        let name = name_token.ident().unwrap_or("").to_string();

        if self.current().op() == Some(".") {
            self.advance();
            let field_token = self.expect_ident()?;
            let field = field_token.ident().unwrap_or("").to_string();
            self.expect_op("=")?;
            let value = self.parse_expr(0)?;
            return Ok(Stmt::FieldAssign {
                name,
                field,
                value,
                line: name_token.line,
            });
        }

        if self.current().op() == Some("[") {
            self.advance();
            let index = self.parse_expr(0)?;
            self.expect_op("]")?;
            self.expect_op("=")?;
            let value = self.parse_expr(0)?;
            return Ok(Stmt::IndexAssign {
                name,
                index,
                value,
                line: name_token.line,
            });
        }

        let operator = self.current().op().unwrap_or("").to_string();
        if operator == "=" {
            self.advance();
            let value = self.parse_expr(0)?;
            return Ok(Stmt::Assign {
                name,
                value,
                line: name_token.line,
            });
        }

        let binary_op = match operator.as_str() {
            "+=" => BinOp::Add,
            "-=" => BinOp::Sub,
            "*=" => BinOp::Mul,
            "%=" => BinOp::Mod,
            _ => {
                return Err(self
                    .error("Ожидалось = или составное присваивание", &name_token)
                    .expected("=")
                    .received(operator));
            }
        };
        self.advance();
        let right = self.parse_expr(0)?;
        let left = Expr::Var {
            name: name.clone(),
            line: name_token.line,
        };
        Ok(Stmt::Assign {
            name,
            value: Expr::Binary {
                op: binary_op,
                left: Box::new(left),
                right: Box::new(right),
                line: name_token.line,
            },
            line: name_token.line,
        })
    }

    fn parse_if(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("if")?;
        let mut branches: Vec<(Expr, Block)> = Vec::new();
        let condition = self.parse_expr(0)?;
        let body = self.parse_block()?;
        branches.push((condition, body));

        while self.find_following(&["elif"]).is_some() {
            self.skip_newlines();
            self.expect_keyword("elif")?;
            let condition = self.parse_expr(0)?;
            let body = self.parse_block()?;
            branches.push((condition, body));
        }

        let mut else_block = None;
        if self.find_following(&["else"]).is_some() {
            self.skip_newlines();
            self.expect_keyword("else")?;
            else_block = Some(self.parse_block()?);
        }

        Ok(Stmt::If {
            branches,
            else_block,
            line: start.line,
        })
    }

    fn parse_try(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("try")?;
        let body = self.parse_block()?;
        self.expect_keyword("except")?;
        // `except (e) { ... }` — пойманный текст ошибки в переменной e.
        let mut except_name = None;
        if self.current().op() == Some("(") {
            self.advance();
            let name = self.expect_ident()?;
            except_name = Some(name.ident().unwrap_or("").to_string());
            self.expect_op(")")?;
        }
        let except_body = self.parse_block()?;
        Ok(Stmt::Try {
            body,
            except_body,
            except_name,
            line: start.line,
        })
    }

    fn parse_while(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("while")?;
        let condition = self.parse_expr(0)?;
        let body = self.parse_block()?;
        Ok(Stmt::While {
            condition,
            body,
            label: None,
            line: start.line,
        })
    }

    /// `enum Color { Red Green Blue }` — варианты через перенос строки или запятую.
    fn parse_enum_decl(&mut self) -> Result<EnumDecl, KorError> {
        let start = self.current();
        self.expect_keyword("enum")?;
        let name_token = self.expect_ident()?;
        let name = name_token.ident().unwrap_or("").to_string();
        self.expect_op("{")?;
        let mut variants: Vec<String> = Vec::new();
        loop {
            self.skip_separators();
            let token = self.current();
            if token.op() == Some("}") {
                self.advance();
                break;
            }
            if matches!(token.tok, Tok::Eof) {
                return Err(self
                    .error("Не закрыт enum", &token)
                    .expected("}")
                    .hint("Варианты пишутся по одному: enum Color { Red Green Blue }."));
            }
            let variant = self.expect_ident()?;
            let text = variant.ident().unwrap_or("").to_string();
            if variants.iter().any(|known| known == &text) {
                return Err(self
                    .error(format!("Вариант {} уже объявлен", text), &variant)
                    .hint("Имена вариантов внутри enum должны быть уникальны."));
            }
            variants.push(text);
            if self.current().op() == Some(",") {
                self.advance();
            }
        }
        if variants.is_empty() {
            return Err(self
                .error("Пустое перечисление", &start)
                .hint("Добавь хотя бы один вариант: enum Color { Red }."));
        }
        Ok(EnumDecl {
            name,
            variants,
            line: start.line,
        })
    }

    /// `lambda(num:x) -> num { ... }` — функция без захвата внешних переменных.
    fn parse_lambda(&mut self) -> Result<Expr, KorError> {
        let start = self.current();
        self.expect_keyword("lambda")?;
        self.expect_op("(")?;
        let mut params: Vec<Param> = Vec::new();
        if self.current().op() != Some(")") {
            loop {
                let type_token = self.current();
                let ty = self.parse_type(false)?;
                self.expect_op(":")?;
                let name_token = self.expect_ident()?;
                params.push(Param {
                    name: name_token.ident().unwrap_or("").to_string(),
                    ty,
                    line: type_token.line,
                });
                if !self.match_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        if self.current().op() != Some("->") {
            return Err(self
                .error("После параметров лямбды нужен -> и тип результата", &self.current())
                .expected("-> тип")
                .received(self.current().describe())
                .hint("Пример: lambda(num:x) -> num { return x * 2 }"));
        }
        self.advance();
        let return_type = self.parse_type(true)?;
        let body = self.parse_block()?;
        Ok(Expr::Lambda {
            params,
            return_type,
            body,
            line: start.line,
        })
    }

    /// `do { ... } while условие` — тело выполняется хотя бы раз.
    fn parse_do_while(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("do")?;
        let body = self.parse_block()?;
        self.expect_keyword("while")?;
        let condition = self.parse_expr(0)?;
        Ok(Stmt::DoWhile {
            body,
            condition,
            label: None,
            line: start.line,
        })
    }

    /// `switch x { case 1 { ... } default { ... } }` — без провалов.
    fn parse_switch(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("switch")?;
        self.parse_switch_body(start.line)
    }

    /// `match` — то же, что `switch`: выполняется ровно один case.
    fn parse_match(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("match")?;
        self.parse_switch_body(start.line)
    }

    fn parse_switch_body(&mut self, line: usize) -> Result<Stmt, KorError> {
        let value = self.parse_expr(0)?;
        self.expect_op("{")?;
        let mut cases: Vec<(Expr, Block)> = Vec::new();
        let mut default: Option<Block> = None;
        loop {
            self.skip_newlines();
            let token = self.current();
            if token.op() == Some("}") {
                self.advance();
                break;
            }
            if matches!(token.tok, Tok::Eof) {
                return Err(self
                    .error("Не закрыт блок switch", &token)
                    .expected("}")
                    .hint("Каждый case пишется как case значение { ... }, default — необязателен."));
            }
            if token.keyword() == Some("case") {
                self.advance();
                let case_value = self.parse_expr(0)?;
                let case_body = self.parse_block()?;
                cases.push((case_value, case_body));
                continue;
            }
            if token.keyword() == Some("default") {
                self.advance();
                if default.is_some() {
                    return Err(self
                        .error("default уже указан", &token)
                        .hint("В switch может быть только один default."));
                }
                default = Some(self.parse_block()?);
                continue;
            }
            return Err(self
                .error("В switch ожидается case или default", &token)
                .expected("case | default | }")
                .received(token.describe())
                .hint("Пример: switch x { case 1 { print(1) } default { print(0) } }"));
        }
        if cases.is_empty() && default.is_none() {
            return Err(self
                .error("Пустой switch", &self.current())
                .hint("Добавь хотя бы один case."));
        }
        Ok(Stmt::Switch {
            value,
            cases,
            default,
            line,
        })
    }

    /// `for item in items { ... }` — обход списка по элементам.
    fn parse_for(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("for")?;
        let name_token = self.expect_ident()?;
        if self.current().keyword() != Some("in") {
            return Err(self
                .error("После переменной цикла ожидается in", &self.current())
                .expected("in")
                .received(self.current().describe())
                .hint("Пример: for item in items { print(item) }"));
        }
        self.advance(); // in
        let first = self.parse_expr(0)?;

        // `for i in 0..n` — диапазон чисел; `step k` — шаг.
        if self.current().op() == Some("..") {
            self.advance();
            let end = self.parse_expr(0)?;
            let mut step = None;
            if self.current().ident() == Some("step") {
                self.advance();
                step = Some(Box::new(self.parse_expr(0)?));
            }
            let body = self.parse_block()?;
            return Ok(Stmt::ForRange {
                var: name_token.ident().unwrap_or("").to_string(),
                start: Box::new(first),
                end: Box::new(end),
                step,
                body,
                label: None,
                line: start.line,
            });
        }

        let body = self.parse_block()?;
        Ok(Stmt::For {
            var: name_token.ident().unwrap_or("").to_string(),
            iterable: Box::new(first),
            body,
            label: None,
            line: start.line,
        })
    }

    fn parse_return(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("return")?;
        let token = self.current();
        let has_value = !matches!(token.tok, Tok::Newline | Tok::Eof)
            && token.op() != Some("}")
            && token.op() != Some(";");
        let value = if has_value {
            Some(self.parse_expr(0)?)
        } else {
            None
        };
        Ok(Stmt::Return {
            value,
            line: start.line,
        })
    }

    fn parse_print(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("print")?;
        self.expect_op("(")?;
        let mut args: Vec<Expr> = Vec::new();
        if self.current().op() != Some(")") {
            loop {
                args.push(self.parse_expr(0)?);
                if !self.match_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        if args.is_empty() {
            return Err(self
                .error("print требует хотя бы один аргумент", &start)
                .expected("значение")
                .received("пустой список аргументов"));
        }
        Ok(Stmt::Print {
            args,
            line: start.line,
        })
    }

    fn parse_free(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        self.expect_keyword("free")?;
        let name_token = self.expect_ident()?;
        Ok(Stmt::Free {
            name: name_token.ident().unwrap_or("").to_string(),
            line: start.line,
        })
    }

    fn parse_expr_stmt(&mut self) -> Result<Stmt, KorError> {
        let start = self.current();
        let expr = self.parse_expr(0)?;
        Ok(Stmt::ExprStmt {
            expr,
            line: start.line,
        })
    }

    // --- выражения --------------------------------------------------------

    /// Строка с интерполяцией: `"Привет, ${name}!"`. Части склеиваются той же
    /// операцией `+`, что и обычные строки, а нестроковые — через `to_str`,
    /// поэтому кодоген и владение не меняются.
    fn parse_interpolation(&mut self, text: &str, line: usize) -> Result<Expr, KorError> {
        let mut parts: Vec<Expr> = Vec::new();
        let mut literal = String::new();
        let mut rest = text;
        while let Some(start) = rest.find("${") {
            literal.push_str(&rest[..start]);
            if !literal.is_empty() {
                parts.push(Expr::Str {
                    value: std::mem::take(&mut literal),
                    line,
                });
            }
            let after = &rest[start + 2..];
            let close = match after.find('}') {
                Some(index) => index,
                None => {
                    return Err(self
                        .error("Не закрыта интерполяция ${", &self.current())
                        .expected("}")
                        .hint("Напиши ${выражение} — фигурная скобка обязательна."))
                }
            };
            let inner = &after[..close];
            if inner.trim().is_empty() {
                return Err(self
                    .error("Пустая интерполяция ${}", &self.current())
                    .hint("Внутри ${} должно быть выражение: ${name}."));
            }
            // Лексер получит выражение как отдельный «файл»; переводы строк
            // в начале сохраняют номер строки в сообщениях об ошибках.
            let prefixed = format!("{}{}", "\n".repeat(line.saturating_sub(1)), inner);
            let tokens = Lexer::new(&prefixed, &self.file).tokenize()?;
            let mut sub = Parser::new(tokens, &self.file);
            sub.struct_names = self.struct_names.clone();
            sub.skip_newlines();
            let expr = sub.parse_expr(0)?;
            sub.skip_newlines();
            if !matches!(sub.current().tok, Tok::Eof) {
                return Err(self
                    .error("Лишний текст в интерполяции ${}", &self.current())
                    .expected("}")
                    .received(sub.current().describe())
                    .hint("Внутри ${} должно быть одно выражение."));
            }
            parts.push(Expr::Call {
                name: "to_str".to_string(),
                args: vec![expr],
                line,
            });
            rest = &after[close + 1..];
        }
        if !rest.is_empty() {
            parts.push(Expr::Str {
                value: rest.to_string(),
                line,
            });
        }
        let mut result = match parts.first() {
            Some(first) => first.clone(),
            None => {
                return Ok(Expr::Str {
                    value: String::new(),
                    line,
                })
            }
        };
        for part in parts.iter().skip(1) {
            result = Expr::Binary {
                op: BinOp::Add,
                left: Box::new(result),
                right: Box::new(part.clone()),
                line,
            };
        }
        Ok(result)
    }
    /// Выражение: сначала бинарные операторы, затем тернарник `? :`.
    fn parse_expr(&mut self, min_precedence: u8) -> Result<Expr, KorError> {
        let condition = self.parse_binary(min_precedence)?;
        if min_precedence == 0 && self.current().op() == Some("?") {
            let line = self.current().line;
            self.advance(); // ?
            let then_branch = self.parse_expr(0)?;
            self.expect_op(":")?;
            let else_branch = self.parse_expr(0)?;
            return Ok(Expr::Ternary {
                condition: Box::new(condition),
                then_branch: Box::new(then_branch),
                else_branch: Box::new(else_branch),
                line,
            });
        }
        Ok(condition)
    }

    fn parse_binary(&mut self, min_precedence: u8) -> Result<Expr, KorError> {
        let left = self.parse_prefix()?;
        let mut left = self.parse_postfix(left)?;

        loop {
            let token = self.current();
            let operator = match &token.tok {
                Tok::Op(op) => match precedence(op) {
                    Some(p) => Some((op.as_str(), p)),
                    None => None,
                },
                Tok::Keyword(word) => match precedence(word) {
                    Some(p) => Some((word.as_str(), p)),
                    None => None,
                },
                _ => None,
            };

            let (op, op_precedence) = match operator {
                Some(value) => value,
                None => break,
            };
            if op_precedence < min_precedence {
                break;
            }
            self.advance();
            let right = self.parse_binary(op_precedence + 1)?;
            left = Expr::Binary {
                op: match op {
                    "+" => BinOp::Add,
                    "-" => BinOp::Sub,
                    "*" => BinOp::Mul,
                    "/" => BinOp::Div,
                    "%" => BinOp::Mod,
                    "div" => BinOp::IDiv,
                    "<<" => BinOp::Shl,
                    ">>" => BinOp::Shr,
                    ">>>" => BinOp::UShr,
                    "&" => BinOp::BitAnd,
                    "|" => BinOp::BitOr,
                    "^" => BinOp::BitXor,
                    "==" => BinOp::Eq,
                    "!=" => BinOp::Ne,
                    "<" => BinOp::Lt,
                    "<=" => BinOp::Le,
                    ">" => BinOp::Gt,
                    ">=" => BinOp::Ge,
                    "and" => BinOp::And,
                    "or" => BinOp::Or,
                    _ => unreachable!(),
                },
                left: Box::new(left),
                right: Box::new(right),
                line: token.line,
            };
        }

        Ok(left)
    }

    fn parse_prefix(&mut self) -> Result<Expr, KorError> {
        let token = self.current();

        match &token.tok {
            Tok::Int(value) => {
                self.advance();
                Ok(Expr::Num {
                    value: *value,
                    unit: token.unit.clone(),
                    line: token.line,
                })
            }
            Tok::Float(value) => {
                self.advance();
                Ok(Expr::Float {
                    value: *value,
                    line: token.line,
                })
            }
            Tok::Str(value) => {
                self.advance();
                if value.contains("${") {
                    return self.parse_interpolation(value, token.line);
                }
                Ok(Expr::Str {
                    value: value.clone(),
                    line: token.line,
                })
            }
            Tok::Keyword(word) => match word.as_str() {
                "true" | "false" => {
                    self.advance();
                    Ok(Expr::Bool {
                        value: word == "true",
                        line: token.line,
                    })
                }
                "none" => {
                    self.advance();
                    Ok(Expr::NoneLit { line: token.line })
                }
                "in" => {
                    self.advance();
                    Ok(Expr::Input { line: token.line })
                }
                "not" => {
                    self.advance();
                    let operand = self.parse_expr(NOT_PRECEDENCE)?;
                    Ok(Expr::Unary {
                        op: UnOp::Not,
                        operand: Box::new(operand),
                        line: token.line,
                    })
                }
                "alloc" => self.parse_alloc(),
                "await" => {
                    self.advance();
                    let value = self.parse_expr(0)?;
                    Ok(Expr::Call {
                        name: "task_await".to_string(),
                        args: vec![value],
                        line: token.line,
                    })
                }
                "lambda" => self.parse_lambda(),
                "list" | "dict" => self.parse_container_new(word),
                _ => Err(self
                    .error("Неожиданный элемент выражения", &token)
                    .expected("значение")
                    .received(token.describe())),
            },
            Tok::Op(op) => match op.as_str() {
                "-" | "+" | "~" => {
                    let operator = match op.as_str() {
                        "-" => UnOp::Neg,
                        "+" => UnOp::Pos,
                        _ => UnOp::BitNot,
                    };
                    self.advance();
                    let operand = self.parse_expr(UNARY_PRECEDENCE)?;
                    Ok(Expr::Unary {
                        op: operator,
                        operand: Box::new(operand),
                        line: token.line,
                    })
                }
                "(" => {
                    self.advance();
                    let expr = self.parse_expr(0)?;
                    self.expect_op(")")?;
                    Ok(expr)
                }
                _ => Err(self
                    .error("Неожиданный элемент выражения", &token)
                    .expected("значение")
                    .received(token.describe())),
            },
            Tok::Ident(name) => {
                self.advance();
                // `math::abs(x)` — вызов функции из подключённого модуля.
                if self.current().op() == Some("::") {
                    self.advance();
                    let member = self.expect_ident()?;
                    let member_name = member.ident().unwrap_or("").to_string();
                    if !self.modules.iter().any(|known| known == name.as_str()) {
                        return Err(self
                            .error(format!("Модуль {} не подключён", name), &token)
                            .expected(format!("add: {}", name))
                            .received(name.clone())
                            .hint("Подключи модуль в начале файла: add: math."));
                    }
                    if self.current().op() != Some("(") {
                        return Err(self
                            .error("После :: ожидается вызов функции", &member)
                            .expected("имя_функции(")
                            .hint("Пример: math::abs(x)."));
                    }
                    return self.parse_call(member_name, token.line);
                }
                if self.current().op() == Some("(") {
                    // Имя известной структуры со скобками — конструктор.
                    if self.is_struct_name(name) {
                        self.expect_op("(")?;
                        let mut args: Vec<Expr> = Vec::new();
                        if self.current().op() != Some(")") {
                            loop {
                                args.push(self.parse_expr(0)?);
                                if !self.match_op(",") {
                                    break;
                                }
                            }
                        }
                        self.expect_op(")")?;
                        return Ok(Expr::StructNew {
                            name: name.clone(),
                            args,
                            line: token.line,
                        });
                    }
                    return self.parse_call(name.clone(), token.line);
                }
                if self.current().op() == Some("[") {
                    self.advance();
                    let index = self.parse_expr(0)?;
                    self.expect_op("]")?;
                    return Ok(Expr::Index {
                        name: name.clone(),
                        index: Box::new(index),
                        line: token.line,
                    });
                }
                Ok(Expr::Var {
                    name: name.clone(),
                    line: token.line,
                })
            }
            _ => Err(self
                .error("Неожиданный элемент выражения", &token)
                .expected("значение")
                .received(token.describe())),
        }
    }

    fn parse_call(&mut self, name: String, line: usize) -> Result<Expr, KorError> {
        self.expect_op("(")?;
        let mut args: Vec<Expr> = Vec::new();
        if self.current().op() != Some(")") {
            loop {
                args.push(self.parse_expr(0)?);
                if !self.match_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        if name == "format" {
            return self.build_format(args, line);
        }
        Ok(Expr::Call { name, args, line })
    }

    /// `format("{} + {} = {}", a, b, c)` — склейка по месту `{}`. Шаблон
    /// должен быть строковым литералом: подстановки разрешаются на этапе
    /// разбора, кодоген получает обычные `+` со `to_str`.
    fn build_format(&mut self, args: Vec<Expr>, line: usize) -> Result<Expr, KorError> {
        let template = match args.first() {
            Some(Expr::Str { value, .. }) => value.clone(),
            _ => {
                return Err(self
                    .error(
                        "Первым аргументом format должен быть строковый литерал",
                        &self.current(),
                    )
                    .expected("\"{}\" шаблон")
                    .hint("Пример: format(\"{} + {} = {}\", a, b, a + b)"))
            }
        };
        let values = &args[1..];
        let pieces: Vec<&str> = template.split("{}").collect();
        let placeholders = pieces.len().saturating_sub(1);
        if placeholders != values.len() {
            return Err(self
                .error(
                    format!(
                        "В шаблоне {} мест {{}}, а значений {}",
                        placeholders,
                        values.len()
                    ),
                    &self.current(),
                )
                .expected(format!("{} значений", placeholders))
                .received(format!("{}", values.len()))
                .hint("Каждое {} заменяется следующим аргументом."));
        }
        let mut parts: Vec<Expr> = Vec::new();
        for (index, piece) in pieces.iter().enumerate() {
            if !piece.is_empty() {
                parts.push(Expr::Str {
                    value: piece.to_string(),
                    line,
                });
            }
            if index < values.len() {
                parts.push(Expr::Call {
                    name: "to_str".to_string(),
                    args: vec![values[index].clone()],
                    line,
                });
            }
        }
        let mut result = match parts.first() {
            Some(first) => first.clone(),
            None => {
                return Ok(Expr::Str {
                    value: String::new(),
                    line,
                })
            }
        };
        for part in parts.iter().skip(1) {
            result = Expr::Binary {
                op: BinOp::Add,
                left: Box::new(result),
                right: Box::new(part.clone()),
                line,
            };
        }
        Ok(result)
    }

    /// `items.append(1)`, `ages.keys().len()` — цепочка вызовов методов,
    /// а `p.x` — чтение поля структуры.
    fn parse_postfix(&mut self, mut expr: Expr) -> Result<Expr, KorError> {
        while self.current().op() == Some(".") {
            self.advance();
            let name_token = self.expect_ident()?;
            let name = name_token.ident().unwrap_or("").to_string();
            if self.current().op() != Some("(") {
                let line = expr.line();
                expr = Expr::Field {
                    object: Box::new(expr),
                    field: name,
                    line,
                };
                continue;
            }
            self.expect_op("(")?;
            let mut args: Vec<Expr> = Vec::new();
            if self.current().op() != Some(")") {
                loop {
                    args.push(self.parse_expr(0)?);
                    if !self.match_op(",") {
                        break;
                    }
                }
            }
            self.expect_op(")")?;
            let line = expr.line();
            expr = Expr::MethodCall {
                receiver: Box::new(expr),
                method: name,
                args,
                line,
            };
        }
        Ok(expr)
    }

    /// `list<num>()` — пустой список, `dict<str, num>()` — пустой словарь.
    fn parse_container_new(&mut self, container: &str) -> Result<Expr, KorError> {
        let start = self.current();
        self.expect_keyword(container)?;
        if self.current().op() != Some("<") {
            return Err(self
                .error(
                    format!("{} требует тип элемента в угловых скобках", container),
                    &self.current(),
                )
                .expected(if container == "dict" {
                    "dict<str, num>()".to_string()
                } else {
                    "list<num>()".to_string()
                })
                .received(self.current().describe())
                .hint(format!(
                    "Пример: {}:items = {}{}",
                    if container == "dict" {
                        "dict<str, num>".to_string()
                    } else {
                        "list<num>".to_string()
                    },
                    container,
                    if container == "dict" {
                        "<str, num>()"
                    } else {
                        "<num>()"
                    }
                )));
        }
        self.advance();
        let first = self.parse_type(false)?;
        if container == "dict" {
            if first != Type::Str {
                return Err(self
                    .error("Ключом словаря может быть только str", &self.current())
                    .expected("str")
                    .received(first.name())
                    .hint("Словарь создаётся так: dict<str, num>()."));
            }
            self.expect_op(",")?;
            let value = self.parse_type(false)?;
            if !value.is_scalar_element() {
                return Err(self
                    .error(
                        "Значением словаря может быть только num | float | str | bool | none",
                        &self.current(),
                    )
                    .expected("num | float | str | bool | none")
                    .received(value.name())
                    .hint("Вложенные контейнеры пока не поддерживаются."));
            }
            self.close_type()?;
            self.expect_op("(")?;
            self.expect_op(")")?;
            return Ok(Expr::DictNew {
                value: Box::new(value),
                line: start.line,
            });
        }
        if !first.is_scalar_element() {
            return Err(self
                .error(
                    "Элементом list может быть только num | float | str | bool | none",
                    &self.current(),
                )
                .expected("num | float | str | bool | none")
                .received(first.name())
                .hint("Вложенные контейнеры пока не поддерживаются."));
        }
        self.close_type()?;
        self.expect_op("(")?;
        // Необязательный запас памяти: list<num>(1024).
        let capacity = if self.current().op() == Some(")") {
            None
        } else {
            let value = self.parse_expr(0)?;
            Some(Box::new(value))
        };
        self.expect_op(")")?;
        Ok(Expr::ListNew {
            element: Box::new(first),
            capacity,
            line: start.line,
        })
    }

    /// `alloc(128)` или `alloc(4 KB)`.
    fn parse_alloc(&mut self) -> Result<Expr, KorError> {
        let start = self.current();
        self.expect_keyword("alloc")?;

        // alloc<num>(1024) — массив чисел, alloc(128) — блок байтов.
        let mut element: Option<Type> = None;
        if self.current().op() == Some("<") {
            self.advance();
            let ty = self.parse_type(false)?;
            if !ty.is_numeric() {
                return Err(self
                    .error("alloc<T> поддерживает только числовые типы", &self.current())
                    .expected("num | u8 | u16 | i32 | float")
                    .received(ty.name())
                    .hint("Пример: ptr<num>:data = alloc<num>(1024)"));
            }
            self.close_type()?;
            element = Some(ty);
        }

        self.expect_op("(")?;

        if self.current().op() == Some(")") {
            return Err(self
                .error("alloc требует размер блока", &start)
                .expected(if element.is_some() {
                    "количество элементов"
                } else {
                    "размер в байтах"
                })
                .received("пустой список аргументов")
                .hint("Пример: ptr:data = alloc(128) или ptr<num>:data = alloc<num>(1024)"));
        }

        let size = self.parse_expr(0)?;
        if self.current().op() == Some(",") {
            return Err(self
                .error("alloc принимает только размер блока", &start)
                .expected("1 аргумент")
                .received("несколько аргументов")
                .hint("Пример: ptr:data = alloc(128) или ptr:data = alloc(4 KB)."));
        }

        let mut unit: Option<String> = None;
        if let Expr::Num {
            unit: Some(inner),
            ..
        } = &size
        {
            unit = Some(inner.clone());
        }
        if let Some(word) = self.current().ident() {
            if UNITS.iter().any(|(name, _)| *name == word) {
                unit = Some(word.to_string());
                self.advance();
            }
        }

        self.expect_op(")")?;
        Ok(Expr::Alloc {
            size: Box::new(size),
            unit,
            element,
            line: start.line,
        })
    }
}

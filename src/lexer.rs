//! Лексер KOR.
//!
//! Превращает исходный код в поток токенов.
//!
//! Особенности:
//! - комментарии `//` до конца строки;
//! - числа с необязательной единицей измерения: `128`, `128B`, `4KB`, `2 MB`;
//! - строки с escape-последовательностями;
//! - `div` — целочисленное деление (`//` занят комментариями).

use crate::errors::KorError;

/// Токен KOR.
#[derive(Debug, Clone, PartialEq)]
pub enum Tok {
    Int(i64),
    Float(f64),
    Str(String),
    Ident(String),
    Keyword(String),
    Op(String),
    Newline,
    Eof,
}

/// Токен с позицией в исходном коде.
#[derive(Debug, Clone)]
pub struct Token {
    pub tok: Tok,
    pub line: usize,
    pub col: usize,
    /// Единица измерения числа (`B`, `KB`, `MB`, `GB`), если она была указана.
    pub unit: Option<String>,
}

impl Token {
    pub fn keyword(&self) -> Option<&str> {
        match &self.tok {
            Tok::Keyword(word) => Some(word.as_str()),
            _ => None,
        }
    }

    pub fn op(&self) -> Option<&str> {
        match &self.tok {
            Tok::Op(op) => Some(op.as_str()),
            _ => None,
        }
    }

    pub fn ident(&self) -> Option<&str> {
        match &self.tok {
            Tok::Ident(name) => Some(name.as_str()),
            _ => None,
        }
    }

    /// Человекочитаемое описание токена для сообщения об ошибке.
    pub fn describe(&self) -> String {
        match &self.tok {
            Tok::Int(value) => format!("число {}", value),
            Tok::Float(value) => format!("число {}", value),
            Tok::Str(_) => "строка".to_string(),
            Tok::Ident(name) => format!("имя {}", name),
            Tok::Keyword(word) => format!("ключевое слово {}", word),
            Tok::Op(op) => format!("оператор {}", op),
            Tok::Newline => "конец строки".to_string(),
            Tok::Eof => "конец файла".to_string(),
        }
    }
}

/// Ключевые слова языка KOR.
pub const KEYWORDS: &[&str] = &[
    "fc", "fn", "if", "elif", "else", "while", "for", "do", "break", "continue", "await", "return", "in", "true", "false", "none", "try", "except", "switch", "match", "case", "default", "enum",
    "alloc", "free", "print", "and", "or", "not", "div", "const", "num", "float", "str", "bool",
    "u8", "i8", "u16", "u32", "u64", "i32", "usize", "ptr", "void", "list", "dict", "struct", "enum", "fn", "lambda",
];

/// Единицы измерения памяти.
pub const UNITS: &[(&str, u64)] = &[
    ("B", 1),
    ("KB", 1024),
    ("MB", 1024 * 1024),
    ("GB", 1024 * 1024 * 1024),
];

/// Операторы, после которых выражение продолжается на следующей строке.
const CONTINUATION_OPS: &[&str] = &[
    "+", "-", "*", "/", "%", "=", "==", "!=", "<", ">", "<=", ">=", "and", "or", "not", ",", "(",
    "[", "|", "&", "^", "<<", ">>", ">>>",
];

/// Двухсимвольные операторы.
const TWO_CHAR_OPS: &[&str] = &[
    "==", "!=", ">=", "<=", "->", ":=", "..", "::", "+=", "-=", "*=", "%=", "<<", ">>",
];

/// Односимвольные операторы и разделители.
const ONE_CHAR_OPS: &[&str] = &[
    "+", "-", "*", "/", "%", "=", ":", ",", "(", ")", "{", "}", "[", "]", ";", "<", ">", ".",
    "&", "|", "^", "~", "?",
];

/// Лексер KOR.
pub struct Lexer {
    chars: Vec<char>,
    pos: usize,
    line: usize,
    col: usize,
    file: String,
    tokens: Vec<Token>,
}

impl Lexer {
    pub fn new(source: &str, file: &str) -> Self {
        Lexer {
            chars: source.chars().collect(),
            pos: 0,
            line: 1,
            col: 1,
            file: file.to_string(),
            tokens: Vec::new(),
        }
    }

    fn peek(&self, offset: usize) -> Option<char> {
        self.chars.get(self.pos + offset).copied()
    }

    fn advance(&mut self) -> char {
        let current = self.chars[self.pos];
        self.pos += 1;
        if current == '\n' {
            self.line += 1;
            self.col = 1;
        } else {
            self.col += 1;
        }
        current
    }

    fn push(&mut self, tok: Tok, line: usize, col: usize, unit: Option<String>) {
        self.tokens.push(Token {
            tok,
            line,
            col,
            unit,
        });
    }

    fn error(&self, message: impl Into<String>, line: usize) -> KorError {
        KorError::syntax(message).at(line).in_file(&self.file)
    }

    /// Разбирает исходный код в список токенов.
    pub fn tokenize(mut self) -> Result<Vec<Token>, KorError> {
        // Метка порядка байтов (BOM) в начале файла — пропускаем.
        if self.chars.first() == Some(&'\u{feff}') {
            self.advance();
        }

        while self.pos < self.chars.len() {
            let current = self.chars[self.pos];

            match current {
                ' ' | '\t' | '\r' => {
                    self.advance();
                }
                '\n' => {
                    let line = self.line;
                    let col = self.col;
                    self.advance();
                    self.push(Tok::Newline, line, col, None);
                }
                '/' if self.peek(1) == Some('/') => self.skip_comment(),
                '"' => self.read_string()?,
                '/' if self.peek(1) == Some('=') => {
                    let line = self.line;
                    let col = self.col;
                    self.advance();
                    self.advance();
                    self.push(Tok::Op("==".to_string()), line, col, None);
                }
                '!' if self.peek(1) == Some('=') => {
                    let line = self.line;
                    let col = self.col;
                    self.advance();
                    self.advance();
                    self.push(Tok::Op("!=".to_string()), line, col, None);
                }
                '>' | '<' if self.peek(1) == Some('=') => {
                    let line = self.line;
                    let col = self.col;
                    let op = format!("{}=", current);
                    self.advance();
                    self.advance();
                    self.push(Tok::Op(op), line, col, None);
                }
                _ if current.is_ascii_digit() => self.read_number()?,
                _ if current.is_alphabetic() || current == '_' => self.read_word(),
                _ => self.read_operator()?,
            }
        }

        let line = self.line;
        let col = self.col;
        self.push(Tok::Eof, line, col, None);
        Ok(self.finish())
    }

    /// Убирает переносы строк, которые продолжают выражение.
    fn finish(self) -> Vec<Token> {
        let mut result: Vec<Token> = Vec::with_capacity(self.tokens.len());
        for token in self.tokens {
            if matches!(token.tok, Tok::Newline) {
                if let Some(last) = result.last() {
                    let continues = match &last.tok {
                        Tok::Op(op) => CONTINUATION_OPS.contains(&op.as_str()),
                        Tok::Keyword(word) => matches!(word.as_str(), "not" | "and" | "or"),
                        _ => false,
                    };
                    if continues {
                        continue;
                    }
                }
            }
            result.push(token);
        }
        result
    }

    fn skip_comment(&mut self) {
        while let Some(current) = self.peek(0) {
            if current == '\n' {
                break;
            }
            self.advance();
        }
    }

    fn read_operator(&mut self) -> Result<(), KorError> {
        let line = self.line;
        let col = self.col;
        let current = self.chars[self.pos];
        // `>>>` — беззнаковый сдвиг, проверяем до двухсимвольных.
        let three: String = self.chars[self.pos..(self.pos + 3).min(self.chars.len())]
            .iter()
            .collect();
        if three == ">>>" {
            self.advance();
            self.advance();
            self.advance();
            self.push(Tok::Op(three), line, col, None);
            return Ok(());
        }
        let two: String = self.chars[self.pos..(self.pos + 2).min(self.chars.len())].iter().collect();
        if TWO_CHAR_OPS.contains(&two.as_str()) {
            self.advance();
            self.advance();
            self.push(Tok::Op(two), line, col, None);
            return Ok(());
        }
        if ONE_CHAR_OPS.contains(&current.to_string().as_str()) {
            self.advance();
            self.push(Tok::Op(current.to_string()), line, col, None);
            return Ok(());
        }
        self.advance();
        Err(self
            .error(format!("Неизвестный символ: {:?}", current), line)
            .hint("Возможно, это опечатка или неподдерживаемый символ.")
            .received(format!("{:?}", current)))
    }

    fn read_number(&mut self) -> Result<(), KorError> {
        let line = self.line;
        let col = self.col;
        let mut text = String::new();

        while let Some(current) = self.peek(0) {
            if current.is_ascii_digit() {
                text.push(current);
                self.advance();
            } else if current == '_' {
                self.advance();
            } else {
                break;
            }
        }

        let mut is_float = false;
        if self.peek(0) == Some('.') && matches!(self.peek(1), Some(c) if c.is_ascii_digit()) {
            is_float = true;
            text.push('.');
            self.advance();
            while let Some(current) = self.peek(0) {
                if current.is_ascii_digit() {
                    text.push(current);
                    self.advance();
                } else if current == '_' {
                    self.advance();
                } else {
                    break;
                }
            }
        }

        let mut unit: Option<String> = None;
        if matches!(self.peek(0), Some(c) if c.is_ascii_alphabetic()) {
            let mut suffix = String::new();
            while let Some(current) = self.peek(0) {
                if current.is_ascii_alphabetic() {
                    suffix.push(current);
                    self.advance();
                } else {
                    break;
                }
            }
            let upper = suffix.to_uppercase();
            if !UNITS.iter().any(|(name, _)| *name == upper) {
                return Err(self
                    .error(format!("Неизвестная единица измерения: {}", suffix), line)
                    .hint("Допустимые единицы: B, KB, MB, GB.")
                    .received(suffix));
            }
            unit = Some(upper);
        }

        if is_float {
            let value: f64 = text.parse().map_err(|_| {
                self.error(format!("Некорректное число: {}", text), line)
                    .received(text.clone())
            })?;
            self.push(Tok::Float(value), line, col, unit);
        } else {
            let value: i64 = text.parse().map_err(|_| {
                self.error(format!("Некорректное целое число: {}", text), line)
                    .received(text.clone())
            })?;
            self.push(Tok::Int(value), line, col, unit);
        }
        Ok(())
    }

    fn read_string(&mut self) -> Result<(), KorError> {
        let line = self.line;
        let col = self.col;
        self.advance(); // открывающая кавычка
        let mut chunks = String::new();

        loop {
            if self.pos >= self.chars.len() {
                return Err(self
                    .error("Строка не закрыта", line)
                    .hint("Добавь закрывающую кавычку."));
            }
            let current = self.advance();
            match current {
                '"' => break,
                '\n' => {
                    return Err(self
                        .error("Строка не закрыта до конца строки", line)
                        .hint("Добавь закрывающую кавычку в той же строке."));
                }
                '\\' => {
                    let escape = self.advance();
                    let decoded = match escape {
                        'n' => '\n',
                        't' => '\t',
                        'r' => '\r',
                        '0' => '\0',
                        '\\' => '\\',
                        '"' => '"',
                        other => {
                            return Err(self
                                .error(format!("Неизвестная escape-последовательность: \\{}", other), line)
                                .hint("Допустимы: \\n, \\t, \\r, \\0, \\\\, \\\"."))
                        }
                    };
                    chunks.push(decoded);
                }
                other => chunks.push(other),
            }
        }

        self.push(Tok::Str(chunks), line, col, None);
        Ok(())
    }

    fn read_word(&mut self) {
        let line = self.line;
        let col = self.col;
        let mut word = String::new();
        while let Some(current) = self.peek(0) {
            if current.is_alphanumeric() || current == '_' {
                word.push(current);
                self.advance();
            } else {
                break;
            }
        }
        if KEYWORDS.contains(&word.as_str()) {
            self.push(Tok::Keyword(word), line, col, None);
        } else {
            self.push(Tok::Ident(word), line, col, None);
        }
    }
}

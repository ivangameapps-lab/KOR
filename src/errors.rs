//! Ошибки и предупреждения KOR.
//!
//! Формат вывода задаётся спецификацией KOR 0.1, раздел 14:
//! `KOR ERROR` / `File` / `Line` / `Expected` / `Received` / `Variable` / подсказка.

use std::fmt;

/// Категория ошибки — определяет заголовок в отчёте.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ErrorKind {
    Syntax,
    Type,
    Compile,
    Runtime,
    Memory,
}

impl ErrorKind {
    pub fn title(self) -> &'static str {
        match self {
            ErrorKind::Syntax => "Синтаксическая ошибка",
            ErrorKind::Type => "Ошибка типов",
            ErrorKind::Compile => "Ошибка компиляции",
            ErrorKind::Runtime => "Ошибка времени выполнения",
            ErrorKind::Memory => "Ошибка памяти",
        }
    }
}

/// Ошибка KOR.
#[derive(Debug, Clone)]
pub struct KorError {
    pub kind: ErrorKind,
    pub message: String,
    pub line: Option<usize>,
    pub file: Option<String>,
    pub expected: Option<String>,
    pub received: Option<String>,
    pub variable: Option<String>,
    pub hint: Option<String>,
}

impl KorError {
    pub fn new(kind: ErrorKind, message: impl Into<String>) -> Self {
        KorError {
            kind,
            message: message.into(),
            line: None,
            file: None,
            expected: None,
            received: None,
            variable: None,
            hint: None,
        }
    }

    pub fn syntax(message: impl Into<String>) -> Self {
        KorError::new(ErrorKind::Syntax, message)
    }

    pub fn type_error(message: impl Into<String>) -> Self {
        KorError::new(ErrorKind::Type, message)
    }

    pub fn compile(message: impl Into<String>) -> Self {
        KorError::new(ErrorKind::Compile, message)
    }

    pub fn runtime(message: impl Into<String>) -> Self {
        KorError::new(ErrorKind::Runtime, message)
    }

    pub fn memory(message: impl Into<String>) -> Self {
        KorError::new(ErrorKind::Memory, message)
    }

    pub fn at(mut self, line: usize) -> Self {
        self.line = Some(line);
        self
    }

    pub fn in_file(mut self, file: &str) -> Self {
        self.file = Some(file.to_string());
        self
    }

    pub fn expected(mut self, value: impl Into<String>) -> Self {
        self.expected = Some(value.into());
        self
    }

    pub fn received(mut self, value: impl Into<String>) -> Self {
        self.received = Some(value.into());
        self
    }

    pub fn variable(mut self, name: impl Into<String>) -> Self {
        self.variable = Some(name.into());
        self
    }

    pub fn hint(mut self, hint: impl Into<String>) -> Self {
        self.hint = Some(hint.into());
        self
    }

    /// Текст ошибки в формате спецификации.
    pub fn render(&self) -> String {
        let mut out: Vec<String> = vec!["KOR ERROR".to_string(), String::new()];
        if let Some(file) = &self.file {
            out.push(format!("File: {}", file));
        }
        if let Some(line) = self.line {
            out.push(format!("Line: {}", line));
        }
        if self.file.is_some() || self.line.is_some() {
            out.push(String::new());
        }
        out.push(self.kind.title().to_string());
        out.push(String::new());
        if let Some(expected) = &self.expected {
            out.push(format!("Expected: {}", expected));
        }
        if let Some(received) = &self.received {
            out.push(format!("Received: {}", received));
        }
        if self.expected.is_some() || self.received.is_some() {
            out.push(String::new());
        }
        if let Some(variable) = &self.variable {
            out.push(format!("Variable: {}", variable));
            out.push(String::new());
        }
        out.push(self.message.clone());
        if let Some(hint) = &self.hint {
            out.push(String::new());
            out.push(format!("Подсказка: {}", hint));
        }
        out.join("\n")
    }
}

impl fmt::Display for KorError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{}", self.render())
    }
}

impl std::error::Error for KorError {}

/// Предупреждение компилятора (например, об утечке памяти).
#[derive(Debug, Clone)]
pub struct KorWarning {
    pub kind: ErrorKind,
    pub message: String,
    pub line: Option<usize>,
    pub file: Option<String>,
    pub hint: Option<String>,
}

impl KorWarning {
    pub fn new(kind: ErrorKind, message: impl Into<String>) -> Self {
        KorWarning {
            kind,
            message: message.into(),
            line: None,
            file: None,
            hint: None,
        }
    }

    pub fn at(mut self, line: usize) -> Self {
        self.line = Some(line);
        self
    }

    pub fn in_file(mut self, file: &str) -> Self {
        self.file = Some(file.to_string());
        self
    }

    pub fn hint(mut self, hint: impl Into<String>) -> Self {
        self.hint = Some(hint.into());
        self
    }

    pub fn render(&self) -> String {
        let mut out: Vec<String> = vec!["KOR WARNING".to_string(), String::new()];
        if let Some(file) = &self.file {
            out.push(format!("File: {}", file));
        }
        if let Some(line) = self.line {
            out.push(format!("Line: {}", line));
        }
        if self.file.is_some() || self.line.is_some() {
            out.push(String::new());
        }
        out.push(self.kind.title().to_string());
        out.push(String::new());
        out.push(self.message.clone());
        if let Some(hint) = &self.hint {
            out.push(String::new());
            out.push(format!("Подсказка: {}", hint));
        }
        out.join("\n")
    }
}

impl fmt::Display for KorWarning {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{}", self.render())
    }
}

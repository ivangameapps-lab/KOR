//! KOR — компилятор языка KOR.
//!
//! Конвейер: исходный код KOR → лексер → парсер → проверка типов → LLVM IR →
//! машинный код (сборку делает clang из LLVM).

pub mod ast;
pub mod console;
pub mod driver;
pub mod errors;
pub mod ir;
pub mod lexer;
pub mod parser;
pub mod runtime;
pub mod types;

use crate::errors::KorError;
use crate::lexer::Lexer;
use crate::parser::Parser;
use crate::runtime::Target;

/// Компилирует исходный код KOR в текст LLVM IR.
pub fn compile_to_ir(source: &str, file: &str, target: Target) -> Result<String, KorError> {
    let tokens = Lexer::new(source, file).tokenize()?;
    let program = Parser::new(tokens, file).parse_program()?;
    ir::generate(&program, file, target)
}

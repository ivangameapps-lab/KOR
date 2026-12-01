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

use std::path::{Path, PathBuf};

use crate::ast::{FuncDecl, Program};
use crate::errors::KorError;
use crate::lexer::Lexer;
use crate::parser::Parser;
use crate::runtime::Target;

/// Компилирует исходный код KOR в текст LLVM IR.
///
/// Импорты `add:` здесь не разрешаются: для них нужен файл на диске.
/// Для программ с импортами используй [`compile_file`].
pub fn compile_to_ir(source: &str, file: &str, target: Target) -> Result<String, KorError> {
    let tokens = Lexer::new(source, file).tokenize()?;
    let program = Parser::new(tokens, file).parse_program()?;
    if let Some(import) = program.imports.first() {
        return Err(KorError::compile("Импорт add: работает только при сборке из файла")
            .at(import.line)
            .in_file(file)
            .hint("Собери программу командой korc build, compile или run — тогда файл из add: будет прочитан."));
    }
    ir::generate(&program, file, target)
}

/// Компилирует файл KOR, подключая всё, что он импортирует через `add:`.
///
/// Путь в `add:` считается от файла, который его написал. Один и тот же файл
/// подключается сколько угодно раз, но его функции попадают в программу
/// только один раз; циклический импорт — ошибка.
pub fn compile_file(path: &Path, target: Target) -> Result<String, KorError> {
    let mut functions: Vec<FuncDecl> = Vec::new();
    let mut stack: Vec<PathBuf> = Vec::new();
    let mut loaded: Vec<PathBuf> = Vec::new();
    load_module(path, None, &mut stack, &mut loaded, &mut functions)?;

    let program = Program {
        functions,
        imports: Vec::new(),
    };
    ir::generate(&program, &path.to_string_lossy(), target)
}

/// Читает файл, его импорты и добавляет функции в общий список программы.
fn load_module(
    path: &Path,
    importer: Option<(&str, usize)>,
    stack: &mut Vec<PathBuf>,
    loaded: &mut Vec<PathBuf>,
    functions: &mut Vec<FuncDecl>,
) -> Result<(), KorError> {
    let canonical = path.canonicalize().unwrap_or_else(|_| path.to_path_buf());
    if stack.contains(&canonical) {
        return Err(module_error(
            format!("Циклический импорт: {}", path.display()),
            path,
            importer,
        )
        .hint("Файл подключает сам себя — прямо или через цепочку add:."));
    }
    if loaded.contains(&canonical) {
        return Ok(());
    }

    let display = path.to_string_lossy().to_string();
    let source = match std::fs::read(path) {
        Ok(bytes) => String::from_utf8_lossy(&bytes).to_string(),
        Err(error) => {
            return Err(module_error(
                format!("Не удалось прочитать файл {}: {}", display, error),
                path,
                importer,
            )
            .hint("Путь в add: считается от файла, который его подключает."))
        }
    };

    let tokens = Lexer::new(&source, &display).tokenize()?;
    let program = Parser::new(tokens, &display).parse_program()?;

    stack.push(canonical.clone());
    let base = path.parent().unwrap_or_else(|| Path::new("."));
    for import in &program.imports {
        let child = if Path::new(&import.path).is_absolute() {
            PathBuf::from(&import.path)
        } else {
            base.join(&import.path)
        };
        load_module(
            &child,
            Some((&display, import.line)),
            stack,
            loaded,
            functions,
        )?;
    }
    stack.pop();
    loaded.push(canonical);

    for function in program.functions {
        if functions.iter().any(|f| f.name == function.name) {
            return Err(KorError::compile(format!(
                "Функция {} уже объявлена",
                function.name
            ))
            .at(function.line)
            .in_file(&display)
            .hint("Имена функций общие для всех файлов: переименуй одну из них."));
        }
        functions.push(function);
    }
    Ok(())
}

/// Ошибка уровня файла: привязываем её к месту `add:`, если известно.
fn module_error(
    message: impl Into<String>,
    path: &Path,
    importer: Option<(&str, usize)>,
) -> KorError {
    let error = KorError::compile(message);
    match importer {
        Some((file, line)) => error
            .at(line)
            .in_file(file)
            .hint(format!("Импорт указывает на {}", path.display())),
        None => error.in_file(&path.to_string_lossy()),
    }
}

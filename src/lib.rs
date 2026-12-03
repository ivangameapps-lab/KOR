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

use crate::ast::{EnumDecl, FuncDecl, Program, StructDecl};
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
    require_mem_level(&program, file)?;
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
    let mut structs: Vec<StructDecl> = Vec::new();
    let mut enums: Vec<EnumDecl> = Vec::new();
    let mut stack: Vec<PathBuf> = Vec::new();
    let mut loaded: Vec<PathBuf> = Vec::new();
    let mut mem_level: Option<String> = None;
    let root_dir = path
        .parent()
        .filter(|parent| !parent.as_os_str().is_empty())
        .map(|parent| parent.to_path_buf())
        .unwrap_or_else(|| PathBuf::from("."));
    load_module(
        path,
        None,
        &root_dir,
        &mut stack,
        &mut loaded,
        &mut functions,
        &mut structs,
        &mut enums,
        &mut mem_level,
    )?;

    let program = Program {
        functions,
        structs,
        enums,
        imports: Vec::new(),
        encoding: None,
        mem_level: mem_level.clone(),
    };
    require_mem_level(&program, &path.to_string_lossy())?;
    ir::generate(&program, &path.to_string_lossy(), target)
}

/// Ищет файл импорта: рядом с текущим файлом, затем в `lib/` рядом с ним,
/// затем в `lib/` рядом с главной программой.
fn resolve_import(base: &Path, root_dir: &Path, import: &str) -> Option<PathBuf> {
    let raw = Path::new(import);
    if raw.is_absolute() {
        return raw.is_file().then(|| raw.to_path_buf());
    }
    let mut candidates = vec![
        base.join(raw),
        base.join("lib").join(raw),
        root_dir.join("lib").join(raw),
    ];
    // Стандартная библиотека проекта: lib/ рядом с рабочим каталогом.
    if let Ok(current) = std::env::current_dir() {
        candidates.push(current.join("lib").join(raw));
    }
    candidates.into_iter().find(|candidate| candidate.is_file())
}

/// Читает файл, его импорты и добавляет функции в общий список программы.
fn load_module(
    path: &Path,
    importer: Option<(&str, usize)>,
    root_dir: &Path,
    stack: &mut Vec<PathBuf>,
    loaded: &mut Vec<PathBuf>,
    functions: &mut Vec<FuncDecl>,
    structs: &mut Vec<StructDecl>,
    enums: &mut Vec<EnumDecl>,
    mem_level: &mut Option<String>,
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
        Ok(bytes) => match String::from_utf8(bytes) {
            Ok(text) => text,
            Err(_) => {
                return Err(module_error(
                    format!("Файл {} не в кодировке UTF-8", display),
                    path,
                    importer,
                )
                .hint("KOR читает только UTF-8: пересохрани файл в UTF-8 или укажи set_encoding := utf-8."))
            }
        },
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
    if let Some(level) = &program.mem_level {
        match mem_level {
            None => *mem_level = Some(level.clone()),
            Some(existing) if existing == level => {}
            Some(existing) => {
                return Err(module_error(
                    format!("level_mem := {} не совпадает с level_mem := {} главного файла", level, existing),
                    path,
                    importer,
                )
                .hint("Уровень памяти задаётся один раз — в главном файле программы."))
            }
        }
    }

    stack.push(canonical.clone());
    let base = path.parent().unwrap_or_else(|| Path::new("."));
    for import in &program.imports {
        let child = match resolve_import(base, root_dir, &import.path) {
            Some(child) => child,
            None => {
                return Err(module_error(
                    format!("Не найден файл импорта: {}", import.path),
                    Path::new(&import.path),
                    Some((&display, import.line)),
                )
                .hint(format!(
                    "Искал: {}/{} , {}/lib/{} , {}/lib/{}",
                    base.display(),
                    import.path,
                    base.display(),
                    import.path,
                    root_dir.display(),
                    import.path
                )))
            }
        };
        load_module(
            &child,
            Some((&display, import.line)),
            root_dir,
            stack,
            loaded,
            functions,
            structs,
            enums,
            mem_level,
        )?;
    }
    stack.pop();
    loaded.push(canonical);

    for declaration in program.enums {
        if enums.iter().any(|e| e.name == declaration.name) {
            return Err(KorError::compile(format!(
                "Перечисление {} уже объявлено",
                declaration.name
            ))
            .at(declaration.line)
            .in_file(&display)
            .hint("Имена перечислений общие для всех файлов: переименуй одно из них."));
        }
        enums.push(declaration);
    }
    for declaration in program.structs {
        if structs.iter().any(|s| s.name == declaration.name) {
            return Err(KorError::compile(format!(
                "Структура {} уже объявлена",
                declaration.name
            ))
            .at(declaration.line)
            .in_file(&display)
            .hint("Имена структур общие для всех файлов: переименуй одну из них."));
        }
        structs.push(declaration);
    }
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

/// `level_mem := auto | manual` обязателен: без него неясно, кто освобождает
/// строки и контейнеры.
fn require_mem_level(program: &Program, file: &str) -> Result<(), KorError> {
    if program.mem_level.is_some() {
        return Ok(());
    }
    Err(KorError::compile("Не указан level_mem")
        .at(1)
        .in_file(file)
        .expected("level_mem := auto | level_mem := manual")
        .hint("Первой строкой программы напиши level_mem := auto (строки и контейнеры освобождаются сами) или level_mem := manual (память живёт до конца программы)."))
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

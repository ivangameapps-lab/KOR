//! korc — компилятор языка KOR.
//!
//! Использование:
//! ```text
//! korc build   <файл.kor>   — проверить типы и сгенерировать LLVM IR (.ll)
//! korc compile <файл.kor>   — сгенерировать .ll и собрать исполняемый файл
//! korc run     <файл.kor> [-- аргументы] — собрать и запустить программу
//! ```

use std::path::{Path, PathBuf};
use std::process::ExitCode;

use korc::compile_file;
use korc::console::ConsoleUtf8;
use korc::driver;
use korc::runtime::Target;

fn main() -> ExitCode {
    // Русские сообщения компилятора — в UTF-8, а консоль Windows по умолчанию
    // однобайтовая. Переключаем на UTF-8 на время работы, потом вернём как было.
    let _console = ConsoleUtf8::enable();

    let args: Vec<String> = std::env::args().skip(1).collect();

    if args.is_empty() {
        print_usage();
        return ExitCode::SUCCESS;
    }

    match args[0].as_str() {
        "--help" | "-h" | "help" => {
            print_usage();
            ExitCode::SUCCESS
        }
        "--version" | "-V" | "version" => {
            println!("korc {}", env!("CARGO_PKG_VERSION"));
            ExitCode::SUCCESS
        }
        "build" | "compile" | "run" => {
            let command = args[0].clone();
            let rest = &args[1..];
            let mut target = Target::host();
            let mut native = false;
            let mut source_path: Option<PathBuf> = None;
            let mut program_args: Vec<String> = Vec::new();

            let mut index = 0;
            while index < rest.len() {
                match rest[index].as_str() {
                    "--" => {
                        program_args = rest[index + 1..].to_vec();
                        break;
                    }
                    "--native" => {
                        native = true;
                        index += 1;
                    }
                    "--target" => {
                        let value = match rest.get(index + 1) {
                            Some(value) => value,
                            None => {
                                eprintln!(
                                    "KOR ERROR\n\nОшибка компиляции\n\nПосле --target нужно указать платформу: windows или linux.\n"
                                );
                                return ExitCode::FAILURE;
                            }
                        };
                        target = match value.as_str() {
                            "windows" => Target::Windows,
                            "linux" => Target::Linux,
                            other => {
                                eprintln!(
                                    "KOR ERROR\n\nОшибка компиляции\n\nНеизвестная платформа: {}\n\nПодсказка: поддерживаются windows и linux.\n",
                                    other
                                );
                                return ExitCode::FAILURE;
                            }
                        };
                        index += 2;
                    }
                    other => {
                        if source_path.is_none() {
                            source_path = Some(PathBuf::from(other));
                        }
                        index += 1;
                    }
                }
            }

            let source_path = match source_path {
                Some(path) => path,
                None => {
                    eprintln!(
                        "KOR ERROR\n\nОшибка компиляции\n\nНе указан файл программы.\n"
                    );
                    return ExitCode::FAILURE;
                }
            };
            run_command(&command, &source_path, target, native, &program_args)
        }
        other => {
            eprintln!(
                "KOR ERROR\n\nОшибка компиляции\n\nНеизвестная команда: {}\n\nПодсказка: используй build, compile или run.\n",
                other
            );
            ExitCode::FAILURE
        }
    }
}

fn run_command(command: &str, source_path: &Path, target: Target, native: bool, program_args: &[String]) -> ExitCode {
    let ir = match compile_file(source_path, target) {
        Ok(ir) => ir,
        Err(error) => {
            eprintln!("{}", error.render());
            return ExitCode::FAILURE;
        }
    };

    let stem = source_path
        .file_stem()
        .map(|s| s.to_string_lossy().to_string())
        .unwrap_or_else(|| "program".to_string());
    let directory = source_path
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .map(|p| p.to_path_buf())
        .unwrap_or_else(|| PathBuf::from("."));
    let ir_path = directory.join(format!("{}.ll", stem));

    if let Err(error) = std::fs::write(&ir_path, &ir) {
        eprintln!(
            "KOR ERROR\n\nОшибка компиляции\n\nНе удалось записать {}: {}\n",
            ir_path.display(),
            error
        );
        return ExitCode::FAILURE;
    }
    println!("IR: {}", ir_path.display());

    if command == "build" {
        return ExitCode::SUCCESS;
    }

    let exe_path = directory.join(format!("{}.exe", stem));
    if let Err(error) = driver::link_executable(&ir_path, &exe_path, native) {
        eprintln!("KOR ERROR\n\nОшибка сборки\n\n{}\n", error);
        return ExitCode::FAILURE;
    }
    println!("EXE: {}", exe_path.display());

    if command == "compile" {
        return ExitCode::SUCCESS;
    }

    match driver::run_executable(&exe_path, program_args) {
        Ok(code) => {
            if code == 0 {
                ExitCode::SUCCESS
            } else {
                ExitCode::from(code as u8)
            }
        }
        Err(error) => {
            eprintln!("KOR ERROR\n\nОшибка запуска\n\n{}\n", error);
            ExitCode::FAILURE
        }
    }
}

fn print_usage() {
    println!(
        "korc {} — компилятор языка KOR\n\
         \n\
         Использование:\n  \
         korc build   <файл.kor> [--target windows|linux] [--native]   проверить типы и сгенерировать LLVM IR (.ll)\n  \
         korc compile <файл.kor> [--target windows|linux]   сгенерировать .ll и собрать исполняемый файл\n  \
         korc run     <файл.kor> [--target windows|linux]   собрать и запустить программу\n",
        env!("CARGO_PKG_VERSION")
    );
}

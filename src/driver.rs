//! Запуск инструментов LLVM: сборка `.ll` в исполняемый файл.
//!
//! korc не зависит от установленного LLVM на этапе компиляции — LLVM нужен
//! только для финальной сборки машинного кода.

use std::path::{Path, PathBuf};
use std::process::Command;

/// Найденный C-компилятор фронтенда LLVM.
pub struct Toolchain {
    pub clang: PathBuf,
}

/// Ищет clang: сначала в PATH, потом в стандартных местах установки LLVM.
pub fn find_toolchain() -> Option<Toolchain> {
    if let Some(clang) = find_in_path("clang") {
        return Some(Toolchain { clang });
    }
    if let Some(clang) = find_in_path("clang-cl") {
        return Some(Toolchain { clang });
    }
    let candidates = [
        "C:\\Program Files\\LLVM\\bin\\clang.exe",
        "C:\\Program Files (x86)\\LLVM\\bin\\clang.exe",
        "/usr/bin/clang",
        "/usr/local/bin/clang",
    ];
    for candidate in candidates {
        let path = PathBuf::from(candidate);
        if path.exists() {
            return Some(Toolchain { clang: path });
        }
    }
    None
}

fn find_in_path(program: &str) -> Option<PathBuf> {
    let path = std::env::var_os("PATH")?;
    let extensions: Vec<String> = if cfg!(windows) {
        vec![".exe".to_string(), ".bat".to_string(), String::new()]
    } else {
        vec![String::new()]
    };
    for directory in std::env::split_paths(&path) {
        for extension in &extensions {
            let candidate = directory.join(format!("{}{}", program, extension));
            if candidate.is_file() {
                return Some(candidate);
            }
        }
    }
    None
}

/// Собирает `.ll` в исполняемый файл.
pub fn link_executable(ir_path: &Path, exe_path: &Path, native: bool) -> Result<(), String> {
    let toolchain = find_toolchain().ok_or_else(|| {
        "Не найден clang — он нужен, чтобы собрать .ll в исполняемый файл.\n\
         Установи LLVM (https://llvm.org) и добавь его bin в PATH."
            .to_string()
    })?;

    let mut command = Command::new(&toolchain.clang);
    command
        .arg(ir_path)
        .arg("-o")
        .arg(exe_path)
        // KOR — язык для скорости: программы собираются с оптимизацией.
        .arg("-O3")
        .arg("-Wno-override-module");
    if native {
        // Сборка под конкретный процессор: AVX2/AVX-512 и прочие наборы команд.
        command.arg("-march=native");
    }

    if cfg!(windows) {
        command.arg("-fuse-ld=lld");
        // Сеть KOR использует Winsock2.
        command.arg("-lws2_32");
    }

    let status = command
        .status()
        .map_err(|error| format!("Не удалось запустить clang: {}", error))?;

    if !status.success() {
        return Err(format!(
            "Сборка не удалась (код {}). Подробности — выше.",
            status.code().unwrap_or(-1)
        ));
    }
    Ok(())
}

/// Запускает собранную программу, передавая ввод-вывод пользователю.
pub fn run_executable(exe_path: &Path, args: &[String]) -> Result<i32, String> {
    let status = Command::new(exe_path)
        .args(args)
        .status()
        .map_err(|error| format!("Не удалось запустить программу: {}", error))?;
    Ok(status.code().unwrap_or(-1))
}

/// Запускает программу с заданным вводом и возвращает вывод.
/// Используется в тестах.
pub fn run_executable_with_input(
    exe_path: &Path,
    input: &str,
) -> Result<(String, String, i32), String> {
    use std::io::Write;
    use std::process::Stdio;

    let mut child = Command::new(exe_path)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .map_err(|error| format!("Не удалось запустить программу: {}", error))?;

    if let Some(stdin) = child.stdin.as_mut() {
        let _ = stdin.write_all(input.as_bytes());
    }
    drop(child.stdin.take());

    let output = child
        .wait_with_output()
        .map_err(|error| format!("Не удалось дождаться завершения программы: {}", error))?;

    Ok((
        String::from_utf8_lossy(&output.stdout).to_string(),
        String::from_utf8_lossy(&output.stderr).to_string(),
        output.status.code().unwrap_or(-1),
    ))
}

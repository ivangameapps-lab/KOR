//! Сравнение контрольных сумм KOR, C++ и Rust на одних и тех же задачах.
//!
//! Тест собирает `bench/bench4.kor` настоящим компилятором, `bench4.cpp` —
//! clang++, `bench4.rs` — rustc, запускает несколько задач и требует, чтобы
//! контрольные суммы совпали (по модулю 2^64: KOR печатает num как i64,
//! Rust считает в u64).

use std::path::{Path, PathBuf};
use std::process::Command;

use korc::compile_file;
use korc::driver;
use korc::runtime::Target;

fn build_kor(root: &Path, dir: &Path) -> PathBuf {
    let source = root.join("bench").join("bench4.kor");
    let ir = compile_file(&source, Target::host())
        .unwrap_or_else(|error| panic!("bench4.kor не собрался:\n{}", error.render()));
    let ll = dir.join("bench4.ll");
    let exe = dir.join(if cfg!(windows) {
        "bench4_kor.exe"
    } else {
        "bench4_kor"
    });
    std::fs::write(&ll, ir).expect("не записал .ll");
    driver::link_executable(&ll, &exe, false).expect("не слинковал bench4.kor");
    exe
}

fn tool(name: &str, fallback: &Path) -> PathBuf {
    let candidate = fallback.with_file_name(if cfg!(windows) {
        format!("{name}.exe")
    } else {
        name.to_string()
    });
    if candidate.exists() {
        candidate
    } else {
        PathBuf::from(name)
    }
}

fn checksum(exe: &Path, task: &str, size: u64) -> String {
    let output = Command::new(exe)
        .arg(task)
        .arg(size.to_string())
        .output()
        .unwrap_or_else(|error| panic!("не запустил {}: {error}", exe.display()));
    assert!(
        output.status.success(),
        "{} упал на задаче {task}",
        exe.display()
    );
    let text = String::from_utf8_lossy(&output.stdout);
    let line = text.lines().next().unwrap_or("");
    line.split('\t')
        .nth(2)
        .unwrap_or("")
        .trim()
        .to_string()
}

fn same_sum(left: &str, right: &str) -> bool {
    if left == right {
        return true;
    }
    let (Ok(x), Ok(y)) = (left.parse::<i128>(), right.parse::<i128>()) else {
        return false;
    };
    let modulus = 1i128 << 64;
    (x - y).rem_euclid(modulus) == 0
}

#[test]
fn сравнение_контрольных_сумм_с_cpp_и_rust() {
    let toolchain = driver::find_toolchain().expect("нужен clang");
    let root = Path::new(env!("CARGO_MANIFEST_DIR"));
    let dir = std::env::temp_dir().join(format!("kor_compare_{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).expect("не создал каталог");

    let kor = build_kor(root, &dir);

    let clangpp = tool("clang++", &toolchain.clang);
    let cpp = dir.join(if cfg!(windows) {
        "bench4_cpp.exe"
    } else {
        "bench4_cpp"
    });
    let mut cxx_flags: Vec<String> = vec!["-O3".to_string(), "-std=c++17".to_string()];
    if cfg!(windows) {
        // MSVC STL из VS 2026 требует Clang 22+; этот макрос снимает проверку
        // версии, иначе clang 15-21 не может собрать bench4.cpp.
        cxx_flags.push("-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH".to_string());
    }
    let status = Command::new(&clangpp)
        .args(&cxx_flags)
        .arg(root.join("bench").join("bench4.cpp"))
        .arg("-o")
        .arg(&cpp)
        .status()
        .unwrap_or_else(|error| panic!("не запустил {}: {error}", clangpp.display()));
    assert!(status.success(), "bench4.cpp не собрался");

    let rs = dir.join(if cfg!(windows) {
        "bench4_rs.exe"
    } else {
        "bench4_rs"
    });
    let status = Command::new("rustc")
        .args(["-O", "--edition", "2021"])
        .arg(root.join("bench").join("bench4.rs"))
        .arg("-o")
        .arg(&rs)
        .status()
        .expect("не запустил rustc");
    assert!(status.success(), "bench4.rs не собрался");

    let tasks: [(&str, u64); 4] = [
        ("sum", 1_000_000),
        ("fib_iter", 100_000),
        ("primes", 10_000),
        ("sort_num", 10_000),
    ];
    for (task, size) in tasks {
        let kor_sum = checksum(&kor, task, size);
        let cpp_sum = checksum(&cpp, task, size);
        let rs_sum = checksum(&rs, task, size);
        assert!(
            same_sum(&kor_sum, &cpp_sum),
            "{task}: KOR {kor_sum} != C++ {cpp_sum}"
        );
        assert!(
            same_sum(&kor_sum, &rs_sum),
            "{task}: KOR {kor_sum} != Rust {rs_sum}"
        );
    }

    let _ = std::fs::remove_dir_all(&dir);
}

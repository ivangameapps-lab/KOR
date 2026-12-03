# Contributing to KOR (Simple C)

Thanks for looking. KOR is a small language; small, tested, readable changes
are the most welcome kind.

## Requirements

- Rust 1.70+ (`rustup`).
- LLVM/clang 15+ for running programs and execution tests (`korc build` works
  without clang).
- Windows or Linux.

## Build and test

```bash
cargo build --release
cargo test --release          # 210 tests, ~8 minutes, needs clang
```

Fast checks without clang:

```bash
cargo test --release -- проверка_типов
```

Self-host compiler checks (needs clang):

```powershell
powershell -ExecutionPolicy Bypass -File selfhost/run.ps1
```

## Repository layout

- `src/lexer.rs`, `src/parser.rs`, `src/ast.rs`, `src/types.rs` — front end.
- `src/ir.rs` — type checking and LLVM IR generation.
- `src/runtime.rs`, `src/*.ll`, `tools/*.c` — runtime (strings, containers,
  I/O, sockets, threads, subprocesses).
- `src/driver.rs` — clang discovery, linking, running.
- `lib/` — standard library written in KOR.
- `selfhost/` — KOR compiler for a KOR subset, written in KOR.
- `tests/language.rs` — the whole language/runtime test suite.
- `examples/`, `bench/`, `SPEC.md`, `GUIDE.md`, `CHEATSHEET.md`.

## Rules

1. Diagnostics are in Russian and follow one style: message, then
   `.expected(...)`, `.received(...)`, and `.hint(...)` / `.variable(...)` when
   useful. Keep them precise; error messages are part of the product.
2. A new language construct means: lexer, parser, AST, type check, codegen, a
   positive test, a negative test, and an update to `SPEC.md`.
3. A new standard-library function: `lib/<name>.kor` plus a test in
   `tests/language.rs` using `stdlib("<name>.kor")` and `run_project`.
4. Tests must not depend on the network beyond localhost or on execution order.
5. Commits: short imperative Russian subject, body explaining what and why
   (e.g. `Строки: исправлено сравнение по порядку`).
6. Do not commit `*.ll`, `*.exe`, `target/`, `selfhost/out/`, or scratch files.

## Reporting bugs

- Compiler crash or "Внутренняя ошибка" — attach the `.kor` file, `korc build`
  output and `korc --version`.
- Program crash — attach the `.kor` file, platform, and the output before the
  crash.
- Selfhost problems — attach the full `selfhost/run.ps1` output (it compares
  two compiler generations against the reference `korc`).

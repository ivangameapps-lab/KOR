# KOR — a simple C-like language with an LLVM backend

KOR is a small, statically typed, compiled language. It looks intentionally
boring — like a simplified C — but ships modern conveniences: UTF-8 strings
with automatic memory management, lists and dictionaries, structs with
methods, exceptions, modules, and first-class functions.

The compiler (`korc`) is written in Rust. It type-checks the whole program and
emits **LLVM IR**; `clang` turns that into a native executable. There is no
bytecode, no VM, and no hidden runtime dependency: a KOR program is one
self-contained binary.

```
main.kor ──► lexer ──► parser ──► type check ──► LLVM IR ──► clang ──► main.exe
```

- **Repository:** `github.com/ivangameapps-lab/KOR`
- **Status:** v0.22.0, first public alpha. 210 tests, Windows and Linux.
- **License:** MIT.

## Why it may be interesting

- Small language you can read end-to-end: `src/` is a hand-written lexer,
  recursive-descent parser, type checker and IR emitter.
- **No garbage collector.** Strings and containers are reference-counted;
  destructuring is deterministic. `level_mem := manual` turns automatic
  releases off for tight loops or manual memory experiments.
- **Fast by construction.** Compiled to native code with `clang -O3`; the
  benchmark suite in `bench/` compares KOR with C++ and Rust on 30 tasks.
- **Self-hosted subset.** `selfhost/korc.kor` is a compiler for a subset of
  KOR written in KOR. It compiles itself: generation 1 builds generation 2,
  and both produce identical output on the test suite.

## Requirements

| What | Why | Install |
| --- | --- | --- |
| Rust 1.70+ | builds `korc` | https://rustup.rs |
| LLVM / clang 15+ | compiles `.ll` into native code | Windows: `winget install LLVM.LLVM`; Linux: `apt install llvm clang` |

`korc build` works without clang; only `compile`/`run` need it.

## Quick start

```bash
git clone https://github.com/ivangameapps-lab/KOR.git
cd KOR
cargo build --release
```

Create `hello.kor`:

```
level_mem := auto

fc main() -> void {
    print("Hello, KOR!")
}
```

Run it:

```bash
./target/release/korc run hello.kor      # Linux
target\release\korc.exe run hello.kor    # Windows
```

## Commands

```
korc build   <file.kor>   — type-check and emit LLVM IR (.ll), no clang needed
korc compile <file.kor>   — emit .ll and build a native executable
korc run     <file.kor> [-- args...] — build and run, passing program arguments
korc --version | version  — print the compiler version
korc --help               — usage
```

Options: `--target linux|windows`, `--native` (build for the current CPU).

## Language tour

### Variables and types

```
num:age = 15
age = 16

str:name = "Ivan"
bool:ready = true
float:ratio = 0.5

u8:byte = 200
u16:port = 8080
u32:hash = to_u32(-1)
i32:delta = -1000
i8:small = to_i8(200)          // -56
u64:big = to_u64(1) << 63
usize:size = to_usize(10)
```

`num` is a signed 64-bit integer. `num` and `float` never mix implicitly; use
`to_float` / `to_num` explicitly. Narrow integer types wrap on assignment.

### Control flow

```
if age >= 18 {
    print("adult")
} elif age >= 13 {
    print("teen")
} else {
    print("child")
}

num:i = 0
while i < 10 {
    i += 1
}

for item in items {
    print(item)
}

for index in 0..10 step 2 {
    print(index)
}

do {
    i -= 1
} while i > 0

switch value {
    case 1 { print("one") }
    case 2 { print("two") }
    default { print("other") }
}
```

Loops can be labeled: `outer: while ... { break outer }`.

### Functions

```
fc gcd(num:a, num:b) -> num {
    while b != 0 {
        num:t = b
        b = a % b
        a = t
    }
    return a
}

fc hello(str:name) -> void {
    print("Hello, " + name)
}
```

### Containers

```
list<num>:numbers = list<num>()
numbers.append(1)
numbers.append(2)
numbers[0] = 10
print(len(numbers))

dict<str, num>:ages = dict<str, num>()
ages.set("ivan", 30)
print(ages.get("ivan"))
print(ages.has("olga"))
```

Lists are growable arrays of one element type; dictionaries map `str` to a
scalar value. Indexing is bounds-checked.

### Structs and methods

```
struct Point {
    num:x
    num:y
}

fc length(Point:p) -> num {
    return p.x * p.x + p.y * p.y
}

Point:p = Point(3, 4)
p.x = 5
print(p.length())          // method = function with Point as first parameter
```

Structs are passed and returned by value; they cannot be compared as a whole,
and their fields are limited to `num`, `float`, `bool`.

### Enums

```
enum Color { Red Green Blue }

Color:c = Color.Green
if c == Color.Green {
    print("green")
}
print(to_str(c))           // Green
```

### Strings

Strings are immutable UTF-8 byte strings.

```
str:name = "Ivan"
print("Hello, ${name}!")                 // interpolation
print(format("{} + {} = {}", 2, 3, 5))   // format: {} placeholders
print("abc" + "def")                     // concatenation
print(str_slice("abcdef", 1, 4))         // bcd
print(str_find("abc", "b"))              // 1 (or -1)
print(str_split("a,b", ","))             // list<str>
print(str_join(parts, "-"))
print(to_num("42") + 1)
print(str_lower("ABC"))
print(str_trim("  x  "))
```

### Errors

```
try {
    str:text = read_file("missing.txt")
} except (e) {
    print("caught: " + e)
}
```

`try`/`except` catches runtime errors (file errors, division by zero, bad
index, dictionary key misses, failed conversions…). Catching requires
`level_mem` to be specified; `except (e)` exposes the error text.

### Modules

```
add: math

print(math::abs(-5))
```

Modules are plain `.kor` files in `lib/`; imported functions are visible as if
they were declared in the same file.

### Functions as values

```
fn:square = lambda(num:x) -> num { return x * x }
print(square(5))

fn:twice = gcd          // named function as a value
```

Lambdas do not capture outer variables.

## Memory management

Every KOR program must declare a memory level as its first directive:

```
level_mem := auto
```

`level_mem` is mandatory (a missing directive is a compile error); imported
modules may omit it, but if they declare one it must match the main file.
There are two levels.

### `level_mem := auto` — reference counting

Reference types (`str`, `list<T>`, `dict<str, T>`) are reference-counted:

- assigning or passing a value **shares** the same buffer and increments the
  reference count;
- when the last owner leaves scope, the buffer is released — deterministically,
  at that point, with no garbage collector and no pauses;
- copying is cheap (a pointer plus a counter), mutation is visible through all
  aliases (lists and dictionaries are mutable).

```
level_mem := auto

str:a = "hello"
str:b = a                 // same buffer, rc = 2
b = "world"               // "hello" still alive through a

list<num>:items = list<num>()
items.append(1)
list<num>:same = items    // same list
same.append(2)
print(len(items))         // 2

list<num>:preallocated = list<num>(1024)   // reserve capacity up front
```

Value types (`num`, `float`, `bool`, `none`, structs) live on the stack,
are copied on assignment, and never touch the heap. Structs cannot contain
references (their fields are limited to `num`, `float`, `bool`).

### `level_mem := manual` — no automatic releases

In manual mode the compiler emits no retains/releases for reference types:
strings, lists and dictionaries live until the process exits. This is useful
for short-lived CLIs and benchmarks; the leak report at exit still shows raw
`alloc` blocks that were never freed.

### Raw memory: `ptr` and `ptr<T>`

Raw heap blocks are separate from reference counting and are always manual:

| Type | Meaning |
| --- | --- |
| `ptr` | byte block: `alloc(4096)`, `alloc(4 KB)`, `alloc(1 MB)`; indexing reads/writes bytes |
| `ptr<T>` | typed array for numeric `T`: `alloc<num>(1024)`, `alloc<u8>(256)` |

```
ptr<num>:buffer = alloc<num>(1024)
buffer[0] = 7
print(buffer[0])
free buffer
```

Typed arrays are bounds-checked (index out of range is a runtime error caught
by `try`/`except`); byte blocks know their size and are checked too. `free`
releases the block; a double free or use after free is reported as a runtime
error. There is no automatic ownership analysis: freeing raw pointers is the
programmer's job, while `auto` handles strings and containers.

### Summary

| Kind | Memory | Copy semantics | Released |
| --- | --- | --- | --- |
| `num`, `float`, `bool`, `none` | stack | value | at scope exit |
| `struct` | stack | value | at scope exit |
| `str`, `list<T>`, `dict<str, T>` (`auto`) | heap, refcounted | shared, cheap | when the last owner leaves scope |
| `str`, `list<T>`, `dict<str, T>` (`manual`) | heap | shared | at process exit |
| `ptr`, `ptr<T>` | heap | pointer | manual `free` |

Readers coming from C++ may find this close to `std::shared_ptr` for strings
and containers (but with no cycles/mark-and-sweep) plus raw `new`/`delete`
for `ptr`. Readers coming from Rust may miss the borrow checker: KOR is
memory-safe for reference types and checked for raw arrays, but it does not
prove ownership at compile time.

## Standard library

Everything in `lib/` is written in KOR and can be read or modified.

| Module | What it gives |
| --- | --- |
| `io` | `read_numbers()`, `read_count()`, `read_text()` |
| `math` | `abs`, `min`, `max`, `clamp`, `gcd`, `pow_int` |
| `sort` | `sort_desc`, `is_sorted` |
| `strings` | `starts_with`, `ends_with`, `contains`, `index_of`, `count_of`, `replace_all`, `trim`, `pad_left/right`, `reverse`, `substr`, `is_number`, `lines` |
| `collections` | `sum`, `product`, `min_of/max_of`, `average`, `unique_num`, `range_list`, `fill_list`, `contains_str`, … |
| `random` | `rng_new`, `rand_int`, `rand_unit`, `shuffle`, `pick` (state passed explicitly) |
| `paths` | `path_join`, `path_base`, `path_dir`, `path_ext`, `path_stem`, `path_is_absolute` |
| `fmt` | `pad_int`, `pad_zero`, `human_bytes`, `duration_ms`, `percent`, `ratio` |
| `json` | flat JSON objects (`dict<str, str>`) |
| `net` | TCP client/server, simple HTTP client |
| `threading_cores` | thread pool helpers |
| `tensor` | dense tensors on `list<float>`: matmul, softmax, sigmoid, exp/log, MSE |
| `nn` | linear layer, softmax + cross-entropy, SGD, accuracy |
| `transformer` | embeddings, QKV, multi-head attention, causal mask, dropout, LayerNorm, FFN |

There is no operator overloading and no nested containers, so tensors are flat
buffers with explicit shapes (`t_matmul(a, rows, inner, b, inner2, cols)`).
`examples/tensor_demo.kor` trains a linear regression with gradient descent;
`examples/nn_and.kor` trains a classifier; `examples/transformer_forward.kor`
runs a transformer block forward.

## Examples

- `examples/hello.kor` — hello world.
- `examples/calculator.kor` — input, arithmetic, output.
- `examples/structs.kor` — structs and methods.
- `examples/syntax.kor` — a tour of most language features.
- `examples/tensor_demo.kor`, `examples/nn_and.kor`,
  `examples/transformer_forward.kor` — ML building blocks.

## Tests and benchmarks

```bash
cargo test --release         # 210 tests, needs clang
powershell -File bench/bench4_run.ps1 -Runs 5
```

The test suite covers type checking, integers, structs, containers, imports,
encodings, loops, memory and `level_mem`, files, sockets, HTTP, strings, error
handling, the standard library, diagnostics, self-host compilation, and the
full `KOR → IR → native → run` cycle.

`bench/RESULTS.md` compares KOR with C++ and Rust on 30 tasks (median times).

## Comparison tests

`bench/compare.ps1` builds the same task set in KOR, C++ and Rust, checks that
the checksums match (modulo 2^64: KOR prints `num` as signed i64, Rust computes
in u64) and prints a markdown table. A fast subset also runs in the test suite:

```bash
cargo test --release --test compare
```

CI (`.github/workflows/compare.yml`) runs the quick comparison on Windows and
Linux and publishes the table to the workflow summary. A sample result is in
`bench/COMPARISON.md`.

## Self-hosted subset

`selfhost/korc.kor` is a KOR compiler for a subset of KOR (no structs, enums,
`for`, `switch`, `try`, `float`, pointers, so far). It compiles **itself**:

```powershell
powershell -ExecutionPolicy Bypass -File selfhost/run.ps1
```

Generation 1 (built by the Rust `korc`) compiles `korc.kor` into generation 2;
both must produce identical output on all tests.

## Limitations (honest list)

- No global variables, no generics, no nested containers (`list<list<num>>` is
  rejected).
- Struct fields are limited to `num`, `float`, `bool`; structs contain no
  references.
- Lambdas do not capture; `fn` parameters are not supported.
- The compiler is single-threaded and has no incremental builds.
- Tensors and transformers are forward-pass only; autograd (backpropagation) is
  planned. There is no PyTorch compatibility.
- The full language specification (`SPEC.md`) is currently in Russian; this
  README is the English language tour.

## Contributing

See `CONTRIBUTING.en.md` (English) or `CONTRIBUTING.md` (Russian), and the CI in `.github/workflows/ci.yml`.
Small, tested changes are very welcome.

## License

MIT — see `LICENSE`.

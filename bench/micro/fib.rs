use std::time::Instant;

fn fib(n: u64) -> u64 {
    if n <= 1 { return n; }
    fib(n - 1) + fib(n - 2)
}

fn main() {
    // n берётся из аргумента, иначе fib(42) свернётся в константу.
    let n: u64 = std::env::args()
        .nth(1)
        .and_then(|value| value.parse().ok())
        .unwrap_or(42);
    let start = Instant::now();
    let res = fib(n);
    println!("fib(42) = {} | Time: {} us", res, start.elapsed().as_micros());
}

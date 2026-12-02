use std::time::Instant;

fn main() {
    let n: u64 = std::env::args().nth(1).and_then(|v| v.parse().ok()).unwrap_or(100_000_000);
    let start = Instant::now();
    let n = std::hint::black_box(n);
    let mut sum: u64 = 0;
    for i in 1..=n {
        sum = sum.wrapping_add(i.wrapping_mul(i) ^ (i >> 2));
    }
    println!("Result: {} | Time: {} us", sum, start.elapsed().as_micros());
}

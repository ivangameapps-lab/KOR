use std::time::Instant;

fn main() {
    let n: u64 = std::env::args()
        .nth(1)
        .and_then(|value| value.parse().ok())
        .unwrap_or(100_000_000);
    let start = Instant::now();
    // black_box: без него чистый цикл уезжает выше start и «стоит 0 мкс».
    let n = std::hint::black_box(n);
    let mut sum: u64 = 0;
    for i in 1..=n {
        sum = sum.wrapping_add(i.wrapping_mul(i));
    }
    println!("Result: {} | Time: {} us", sum, start.elapsed().as_micros());
}

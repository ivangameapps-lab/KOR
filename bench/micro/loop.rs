use std::time::Instant;

fn main() {
    let start = Instant::now();
    let mut acc: u64 = 0;
    for i in 0..20_000_000u64 {
        acc = acc.wrapping_add((i.wrapping_mul(3)) ^ (i >> 2));
    }
    println!("Result: {} | Time: {} us", acc, start.elapsed().as_micros());
}

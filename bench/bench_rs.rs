// 30 базовых задач на Rust — те же, что в bench2/bench3.
// Сборка: rustc -O bench_rs.rs -o bench_rs.exe

use std::collections::HashMap;
use std::fs;
use std::time::Instant;

fn is_prime(value: u64) -> bool {
    if value < 2 { return false; }
    let mut divisor = 2u64;
    while divisor * divisor <= value {
        if value % divisor == 0 { return false; }
        divisor += 1;
    }
    true
}

fn fib_iter(n: u64) -> u64 {
    let (mut a, mut b) = (0u64, 1u64);
    for _ in 0..n { let next = a + b; a = b; b = next; }
    a
}

fn fib_rec(n: u64) -> u64 {
    if n < 2 { return n; }
    fib_rec(n - 1) + fib_rec(n - 2)
}

fn gcd(a: u64, b: u64) -> u64 {
    let (mut a, mut b) = (a, b);
    while b != 0 { let t = b; b = a % b; a = t; }
    a
}

fn rec_sum(values: &[u64], index: usize) -> u64 {
    if index == 0 { return values[0]; }
    values[index] + rec_sum(values, index - 1)
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let name = args.get(1).map(|s| s.as_str()).unwrap_or("");
    let limit: u64 = args.get(2).map(|s| s.parse().unwrap_or(0)).unwrap_or(0);
    let mut result: u64 = 0;
    let started = Instant::now();

    match name {
        "sum" => { let mut total = 0u64; for i in 0..limit { total = total.wrapping_add(i); } result = total; }
        "primes" => { let mut count = 0u64; for v in 2..=limit { if is_prime(v) { count += 1; } } result = count; }
        "fib_iter" => result = fib_iter(limit),
        "fib_rec" => result = fib_rec(limit),
        "sort_num" => {
            let mut values: Vec<u64> = Vec::with_capacity(limit as usize);
            let mut seed: u64 = 42;
            for _ in 0..limit { seed = (seed.wrapping_mul(1103515245).wrapping_add(12345)) % 2147483648; values.push(seed); }
            values.sort();
            result = values[(limit / 2) as usize];
        }
        "list_append" => { let mut values: Vec<u64> = Vec::new(); for i in 0..limit { values.push(i); } result = values.len() as u64; }
        "list_pop" => {
            let mut values: Vec<u64> = (0..limit).collect();
            let mut total = 0u64;
            while let Some(v) = values.pop() { total = total.wrapping_add(v); }
            result = total;
        }
        "dict" => {
            let mut data: HashMap<String, u64> = HashMap::new();
            for i in 0..limit { data.insert(i.to_string(), i); }
            let mut total = 0u64;
            for i in 0..limit { total = total.wrapping_add(*data.get(&i.to_string()).unwrap()); }
            result = total;
        }
        "concat" => { let mut text = String::new(); for _ in 0..limit { text.push('x'); } result = text.len() as u64; }
        "join" => {
            let parts: Vec<&str> = (0..limit).map(|_| "item").collect();
            result = parts.join(",").len() as u64;
        }
        "sort_str" => {
            let mut parts: Vec<String> = Vec::with_capacity(limit as usize);
            let mut seed: u64 = 7;
            for _ in 0..limit { seed = (seed.wrapping_mul(1103515245).wrapping_add(12345)) % 2147483648; parts.push(format!("k{}", seed)); }
            parts.sort();
            result = parts[(limit / 2) as usize].len() as u64;
        }
        "split" => {
            let base: Vec<&str> = (0..1000).map(|_| "chunk").collect();
            let big = base.join(",");
            for _ in 0..limit { result = result.wrapping_add(big.split(',').count() as u64); }
        }
        "nested" => { let mut total = 0u64; for r in 0..limit { for c in 0..limit { total = total.wrapping_add((r * c) % 7); } } result = total; }
        "gcd" => { let mut total = 0u64; for i in 1..=limit { total = total.wrapping_add(gcd(i, 7919)); } result = total; }
        "structs" => { let mut total = 0u64; for i in 0..limit { let x = i; let y = i * 2; total = total.wrapping_add(x + y); } result = total; }
        "file" => {
            let chunk: String = "0123456789".repeat(10000);
            fs::write("bench_tmp.txt", &chunk).unwrap();
            let text = fs::read_to_string("bench_tmp.txt").unwrap();
            for _ in 0..limit { result = result.wrapping_add(text.len() as u64); }
            fs::remove_file("bench_tmp.txt").unwrap();
        }
        "recursion" => { let values: Vec<u64> = (0..limit).collect(); result = rec_sum(&values, (limit - 1) as usize); }
        "find" => { let haystack: String = "abcdefghij".repeat(100); for _ in 0..limit { result = result.wrapping_add(haystack.find("jkl").unwrap_or(0) as u64 + 1); } }
        "json" => {
            for i in 0..limit {
                let encoded = format!("{{\"k\":\"{}\"}}", i);
                let start = encoded.find(":\"").unwrap() + 2;
                let end = encoded[start..].find('"').unwrap() + start;
                result = result.wrapping_add((end - start) as u64);
            }
        }
        "upper" => { for _ in 0..limit { let word = "ABCDEFGH".to_lowercase(); result = result.wrapping_add(word.len() as u64); } }
        "find200" => { let haystack: String = "abcdefghij".repeat(100); for _ in 0..limit { result = result.wrapping_add(haystack.find("jkl").unwrap_or(0) as u64 + 1); } }
        "slice" => { let text: String = "abcdefghij".repeat(100); for _ in 0..limit { result = result.wrapping_add(text[0..5].len() as u64); } }
        "insert_front" => { let mut values: Vec<u64> = Vec::new(); for i in 0..limit { values.insert(0, i); } result = values.len() as u64; }
        "remove_mid" => { let mut values: Vec<u64> = (0..limit).collect(); for _ in 0..limit { values.remove(0); } result = values.len() as u64; }
        "dict_remove" => {
            let mut data: HashMap<String, u64> = HashMap::new();
            for i in 0..limit { data.insert(i.to_string(), i); }
            for i in 0..limit { data.remove(&i.to_string()); }
            result = data.len() as u64;
        }
        "to_str" => { for i in 0..limit { result = result.wrapping_add(i.to_string().len() as u64); } }
        "sort_sorted" => { let mut values: Vec<u64> = (0..limit).collect(); values.sort(); result = values[(limit / 2) as usize]; }
        "nested3" => {
            let mut total = 0u64;
            for a in 0..limit { for b in 0..limit { for c in 0..limit { total = total.wrapping_add((a + b + c) % 7); } } }
            result = total;
        }
        "sum_squares" => { let mut total = 0u64; for i in 0..limit { total = total.wrapping_add(i * i); } result = total; }
        _ => { eprintln!("unknown: {}", name); std::process::exit(1); }
    }

    let elapsed = started.elapsed().as_micros();
    println!("{}\t{}\t{}", name, elapsed, result);
}

// 50 базовых задач на Rust — те же, что в bench4.kor.
// Сборка: rustc -O bench4.rs -o bench4_rs.exe

use std::collections::HashMap;
use std::fs;
use std::time::Instant;

fn t_sum(n: u64) -> u64 { let mut t = n % 7; for i in 0..n { t = (t + i) % 1000000007; } t }

fn t_sum_sq(n: u64) -> u64 {
    let mut t = n % 7;
    for i in 0..n { t = (t + i.wrapping_mul(i)) % 1000000007; }
    t
}

fn t_collatz(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 1..=n {
        let mut x = i;
        let mut steps = 0u64;
        while x != 1 {
            x = if x % 2 == 0 { x / 2 } else { 3 * x + 1 };
            steps += 1;
        }
        total += steps;
    }
    total
}

fn t_fact(n: u64) -> u64 {
    let mut total = 0u64;
    for _ in 0..n {
        let mut f = 1 + n % 7;
        for k in 1..=10u64 { f = (f * k) % 1000000007; }
        total += f;
    }
    total
}

fn t_fib_iter(n: u64) -> u64 {
    let (mut a, mut b) = (0u64, 1u64);
    for _ in 0..n { let next = a.wrapping_add(b); a = b; b = next; }
    a
}

fn t_prime_one(value: u64) -> bool {
    if value < 2 { return false; }
    let mut d = 2u64;
    while d * d <= value {
        if value % d == 0 { return false; }
        d += 1;
    }
    true
}

fn t_primes(n: u64) -> u64 { let mut c = 0u64; for i in 2..=n { if t_prime_one(i) { c += 1; } } c }

fn t_gcd_one(a: u64, b: u64) -> u64 {
    let (mut a, mut b) = (a, b);
    while b != 0 { let t = b; b = a % b; a = t; }
    a
}

fn t_gcd(n: u64) -> u64 { let mut t = 0u64; for i in 1..=n { t += t_gcd_one(i, 7919); } t }

fn t_nested(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n { for j in 0..n { total += (i * j) % 7; } }
    total
}

fn t_nested3(n: u64) -> u64 {
    let mut total = 0u64;
    for a in 0..n { for b in 0..n { for c in 0..n { total += (a + b + c) % 7; } } }
    total
}

fn t_prng(n: u64) -> u64 {
    let mut x = 12345u64;
    let mut total = 0u64;
    for _ in 0..n { x = (x * 48271) % 2147483647; total += x % 1000; }
    total
}

fn t_popcount(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n {
        let mut x = i;
        let mut bits = 0u64;
        while x != 0 { bits += x & 1; x >>= 1; }
        total += bits;
    }
    total
}

fn t_revbits(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n {
        let mut x = i;
        let mut r = 0u64;
        for _ in 0..32 { r = r * 2 + (x & 1); x >>= 1; }
        total += r % 1000;
    }
    total
}

fn t_isqrt(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 1..=n {
        let mut r = 0u64;
        while (r + 1) * (r + 1) <= i { r += 1; }
        total += r;
    }
    total
}

fn t_digit_sum(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n {
        let mut x = i;
        while x > 0 { total += x % 10; x /= 10; }
    }
    total
}

fn t_mod_chain(n: u64) -> u64 {
    let mut x = 42u64;
    let mut total = 0u64;
    for _ in 0..n { x = (x * 1103515245 + 12345) % 2147483648; total += x % 1000; }
    total
}

fn t_harmonic(n: u64) -> u64 {
    let mut sum = 0.0f64;
    for i in 1..=n { sum += 1.0 / i as f64; }
    (sum * 1000000.0) as u64
}

fn t_float_mul(n: u64) -> u64 {
    let mut x = 1.0f64;
    for _ in 0..n { x *= 1.000001; }
    x as u64
}

fn t_sqrt_sum(n: u64) -> u64 {
    let mut sum = 0.0f64;
    for i in 1..=n { sum += i as f64 / 2.0; }
    sum as u64
}

fn t_concat(n: u64) -> u64 {
    let mut s = String::new();
    for _ in 0..n { s.push('x'); }
    s.len() as u64
}

fn t_join(n: u64) -> u64 {
    let parts: Vec<&str> = (0..n).map(|_| "item").collect();
    parts.join(",").len() as u64
}

fn t_split(n: u64) -> u64 {
    let base: Vec<&str> = (0..1000).map(|_| "chunk").collect();
    let big = base.join(",");
    let mut total = 0u64;
    for _ in 0..n { total += big.split(',').count() as u64; }
    total
}

fn t_lower(n: u64) -> u64 {
    let word = "ABCDEFGH".repeat((n % 3 + 1) as usize);
    let mut total = 0u64;
    for _ in 0..n { total += word.to_lowercase().len() as u64; }
    total
}

fn t_slice(n: u64) -> u64 {
    let text = "abcdefghij".repeat(100);
    let mut total = 0u64;
    for i in 0..n {
        let start = (i % 5) as usize;
        let length = (3 + i % 7) as usize;
        total += text[start..start + length].len() as u64;
    }
    total
}

fn t_trim(n: u64) -> u64 {
    let text = "   padded text   ";
    let mut total = 0u64;
    for _ in 0..n { total += text.trim().len() as u64; }
    total
}

fn t_find(n: u64) -> u64 {
    let haystack = "abcdefghij".repeat(100);
    let mut total = 0u64;
    for i in 0..n { let needle = format!("{}jkl", i % 10); total += haystack.find(&needle).map(|p| p as u64 + 1).unwrap_or(0); }
    total
}

fn t_replace(n: u64) -> u64 {
    let text = "a-b-c-d-e-".repeat(50);
    let mut total = 0u64;
    for _ in 0..n {
        let out: String = text.chars().map(|c| if c == '-' { '_' } else { c }).collect();
        total += out.len() as u64;
    }
    total
}

fn t_to_str(n: u64) -> u64 { let mut t = 0u64; for i in 0..n { t += i.to_string().len() as u64; } t }

fn t_parse(n: u64) -> u64 { let mut t = 0u64; for i in 0..n { t += i.to_string().parse::<u64>().unwrap(); } t }

fn t_strcmp(n: u64) -> u64 {
    let a = format!("{}tail", n);
    let b = format!("{}tail", n);
    let mut total = 0u64;
    for _ in 0..n { if a == b { total += 1; } }
    total
}

fn t_repeat(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n { total += "ab".repeat((i % 8 + 1) as usize).len() as u64; }
    total
}

fn t_list_append(n: u64) -> u64 { let mut v: Vec<u64> = Vec::with_capacity(n as usize); for i in 0..n { v.push(i); } v.len() as u64 }

fn t_list_pop(n: u64) -> u64 {
    let mut v: Vec<u64> = (0..n).collect();
    let mut total = 0u64;
    while let Some(x) = v.pop() { total = total.wrapping_add(x); }
    total
}

fn t_insert_front(n: u64) -> u64 { let mut v: Vec<u64> = Vec::new(); for i in 0..n { v.insert(0, i); } v[0] }

fn t_remove_front(n: u64) -> u64 {
    let mut v: Vec<u64> = (0..n).collect();
    let mut total = 0u64;
    for _ in 0..n { total += v[0]; v.remove(0); }
    total
}

fn t_index_sum(n: u64) -> u64 {
    let v: Vec<u64> = (0..n).map(|i| i % 1000).collect();
    let mut total = 0u64;
    for i in 0..n { total += v[i as usize]; }
    total
}

fn t_sort_num(n: u64) -> u64 {
    let mut values: Vec<u64> = Vec::with_capacity(n as usize);
    let mut seed = 42u64;
    for _ in 0..n { seed = (seed.wrapping_mul(1103515245).wrapping_add(12345)) % 2147483648; values.push(seed); }
    values.sort();
    values[(n / 2) as usize]
}

fn t_sort_sorted(n: u64) -> u64 {
    let mut values: Vec<u64> = (0..n).collect();
    values.sort();
    values[(n / 2) as usize]
}

fn t_reverse(n: u64) -> u64 {
    let mut v: Vec<u64> = (0..n).collect();
    let (mut left, mut right) = (0usize, (n - 1) as usize);
    while left < right { v.swap(left, right); left += 1; right -= 1; }
    v[0] + v[(n - 1) as usize]
}

fn t_dict(n: u64) -> u64 {
    let mut d: HashMap<String, u64> = HashMap::new();
    for i in 0..n { d.insert(i.to_string(), i); }
    let mut total = 0u64;
    for i in 0..n { total += d[&i.to_string()]; }
    total
}

fn t_dict_remove(n: u64) -> u64 {
    let mut d: HashMap<String, u64> = HashMap::new();
    for i in 0..n { d.insert(i.to_string(), i); }
    for i in 0..n { d.remove(&i.to_string()); }
    d.len() as u64
}

fn t_dict_keys(n: u64) -> u64 {
    let mut d: HashMap<String, u64> = HashMap::new();
    for i in 0..n { d.insert(format!("key{}", i), i); }
    let mut total = 0u64;
    for key in d.keys() { total += key.len() as u64; }
    total
}

fn t_dict_str(n: u64) -> u64 {
    let mut d: HashMap<String, String> = HashMap::new();
    for i in 0..n { d.insert(i.to_string(), "v".repeat((i % 5 + 1) as usize)); }
    let mut total = 0u64;
    for i in 0..n { total += d[&i.to_string()].len() as u64; }
    total
}

fn t_json(n: u64) -> u64 {
    let mut total = 0u64;
    for i in 0..n {
        let encoded = format!("{{\"k\":\"{}\"}}", i);
        let start = encoded.find(":\"").unwrap() + 2;
        let end = encoded[start..].find('"').unwrap() + start;
        total += (end - start) as u64;
    }
    total
}

fn t_rec_sum(values: &[u64], index: usize) -> u64 {
    if index == 0 { return values[0]; }
    values[index] + t_rec_sum(values, index - 1)
}

fn t_recursion(n: u64) -> u64 {
    let values: Vec<u64> = (0..n).collect();
    t_rec_sum(&values, (n - 1) as usize)
}

fn t_fib_rec(n: u64) -> u64 { if n < 2 { return n; } t_fib_rec(n - 1) + t_fib_rec(n - 2) }

fn t_matmul(n: u64) -> u64 {
    let cells = (n * n) as usize;
    let mut a = vec![0i64; cells];
    let mut b = vec![0i64; cells];
    let mut c = vec![0i64; cells];
    for i in 0..cells { a[i] = (i as i64) % 97; b[i] = ((i as i64) * 3) % 89; }
    for row in 0..n {
        for col in 0..n {
            let mut acc = 0i64;
            for k in 0..n { acc += a[(row * n + k) as usize] * b[(k * n + col) as usize]; }
            c[(row * n + col) as usize] = acc % 1000003;
        }
    }
    let mut total = 0u64;
    for v in c { total += v as u64; }
    total
}

fn t_file(n: u64) -> u64 {
    let chunk = "0123456789".repeat(10000);
    fs::write("bench4_tmp.txt", &chunk).unwrap();
    let text = fs::read_to_string("bench4_tmp.txt").unwrap();
    let mut total = 0u64;
    for _ in 0..n { total += text.len() as u64; }
    fs::remove_file("bench4_tmp.txt").unwrap();
    total
}

fn t_sieve(n: u64) -> u64 {
    let mut flags = vec![1u8; (n + 1) as usize];
    flags[0] = 0;
    flags[1] = 0;
    let mut p = 2u64;
    while p * p <= n {
        if flags[p as usize] == 1 {
            let mut m = p * p;
            while m <= n { flags[m as usize] = 0; m += p; }
        }
        p += 1;
    }
    let mut count = 0u64;
    for f in flags { count += f as u64; }
    count
}

fn t_bst(n: u64) -> u64 {
    let mut left = vec![-1i64; n as usize];
    let mut right = vec![-1i64; n as usize];
    let mut key = vec![0i64; n as usize];
    let mut used = 0usize;
    let mut found = 0u64;
    for i in 0..n {
        let value = ((i * 7919) % 100003) as i64;
        if used == 0 { key[0] = value; used = 1; }
        else {
            let mut node = 0usize;
            loop {
                if value < key[node] {
                    if left[node] < 0 { left[node] = used as i64; key[used] = value; used += 1; break; }
                    node = left[node] as usize;
                } else {
                    if right[node] < 0 { right[node] = used as i64; key[used] = value; used += 1; break; }
                    node = right[node] as usize;
                }
            }
        }
    }
    for i in 0..n {
        let value = ((i * 7919) % 100003) as i64;
        let mut node = 0usize;
        let mut hit = 0u64;
        loop {
            if key[node] == value { hit = 1; break; }
            let next = if value < key[node] { left[node] } else { right[node] };
            if next < 0 { break; }
            node = next as usize;
        }
        found += hit;
    }
    found
}

fn t_builder(n: u64) -> u64 {
    let mut text = String::new();
    for i in 0..n { text.push_str("item"); text.push_str(&i.to_string()); text.push(';'); }
    text.len() as u64
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let name = args.get(1).map(|s| s.as_str()).unwrap_or("");
    let limit: u64 = args.get(2).map(|s| s.parse().unwrap_or(0)).unwrap_or(0);
    let started = Instant::now();
    let result: u64 = match name {
        "sum" => t_sum(limit),
        "sum_sq" => t_sum_sq(limit),
        "collatz" => t_collatz(limit),
        "fact" => t_fact(limit),
        "fib_iter" => t_fib_iter(limit),
        "primes" => t_primes(limit),
        "gcd" => t_gcd(limit),
        "nested" => t_nested(limit),
        "nested3" => t_nested3(limit),
        "prng" => t_prng(limit),
        "popcount" => t_popcount(limit),
        "revbits" => t_revbits(limit),
        "isqrt" => t_isqrt(limit),
        "digit_sum" => t_digit_sum(limit),
        "mod_chain" => t_mod_chain(limit),
        "harmonic" => t_harmonic(limit),
        "float_mul" => t_float_mul(limit),
        "sqrt_sum" => t_sqrt_sum(limit),
        "concat" => t_concat(limit),
        "join" => t_join(limit),
        "split" => t_split(limit),
        "lower" => t_lower(limit),
        "slice" => t_slice(limit),
        "trim" => t_trim(limit),
        "find" => t_find(limit),
        "replace" => t_replace(limit),
        "to_str" => t_to_str(limit),
        "parse" => t_parse(limit),
        "strcmp" => t_strcmp(limit),
        "repeat" => t_repeat(limit),
        "list_append" => t_list_append(limit),
        "list_pop" => t_list_pop(limit),
        "insert_front" => t_insert_front(limit),
        "remove_front" => t_remove_front(limit),
        "index_sum" => t_index_sum(limit),
        "sort_num" => t_sort_num(limit),
        "sort_sorted" => t_sort_sorted(limit),
        "reverse" => t_reverse(limit),
        "dict" => t_dict(limit),
        "dict_remove" => t_dict_remove(limit),
        "dict_keys" => t_dict_keys(limit),
        "dict_str" => t_dict_str(limit),
        "json" => t_json(limit),
        "recursion" => t_recursion(limit),
        "fib_rec" => t_fib_rec(limit),
        "matmul" => t_matmul(limit),
        "file" => t_file(limit),
        "sieve" => t_sieve(limit),
        "bst" => t_bst(limit),
        "builder" => t_builder(limit),
        _ => { eprintln!("unknown: {}", name); std::process::exit(1); }
    };
    println!("{}\t{}\t{}", name, started.elapsed().as_micros(), result);
}

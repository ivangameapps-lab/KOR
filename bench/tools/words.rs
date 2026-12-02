use std::time::Instant;

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let show: usize = args.get(2).and_then(|v| v.parse().ok()).unwrap_or(15);
    let start = Instant::now();
    let text = std::fs::read_to_string(&args[1]).unwrap().to_lowercase();

    let mut counts: std::collections::HashMap<&str, u64> = std::collections::HashMap::new();
    counts.reserve(8192);
    let mut total: u64 = 0;
    for word in text.split_whitespace() {
        *counts.entry(word).or_insert(0) += 1;
        total += 1;
    }

    let mut top: Vec<(u64, &str)> = counts.iter().map(|(w, c)| (*c, *w)).collect();
    let limit = show.min(top.len());
    top.select_nth_unstable_by(limit.saturating_sub(1), |a, b| b.0.cmp(&a.0));
    top[..limit].sort_unstable_by(|a, b| b.0.cmp(&a.0));

    println!("words: {}, unique: {}, time: {} us", total, counts.len(), start.elapsed().as_micros());
    let maximum = top.first().map(|t| t.0).unwrap_or(0);
    for (count, word) in top.iter().take(limit) {
        let width = ((count * 40 / maximum) as usize).max(1);
        println!("{}\t{} {}", count, "#".repeat(width), word);
    }
}

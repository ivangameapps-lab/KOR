use std::io::Write;
use std::time::Instant;

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 3 {
        println!("usage: korsort <input> <output>");
        return;
    }
    let start = Instant::now();
    let text = match std::fs::read_to_string(&args[1]) {
        Ok(text) => text,
        Err(_) => {
            println!("korsort: no such file: {}", args[1]);
            return;
        }
    };
    let mut lines: Vec<&str> = text.lines().collect();
    lines.sort_unstable();
    let mut out = std::io::BufWriter::new(std::fs::File::create(&args[2]).unwrap());
    for line in &lines {
        out.write_all(line.as_bytes()).unwrap();
        out.write_all(b"\n").unwrap();
    }
    out.flush().unwrap();
    println!("lines {} time {} us", lines.len(), start.elapsed().as_micros());
}

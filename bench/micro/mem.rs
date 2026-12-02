use std::alloc::{alloc, dealloc, Layout};
use std::time::Instant;

fn main() {
    let layout = Layout::from_size_align(64, 8).unwrap();
    let start = Instant::now();
    for i in 0..1_000_000usize {
        unsafe {
            let p = alloc(layout) as *mut i64;
            p.write(i as i64);
            std::ptr::read_volatile(p);
            dealloc(p as *mut u8, layout);
        }
    }
    println!("Time: {} us", start.elapsed().as_micros());
}

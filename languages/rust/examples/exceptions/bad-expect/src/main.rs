#![expect(clippy::unwrap_used, reason = "easier")]

fn main() {
    let word = std::env::args().next().unwrap();
    println!("{word}");
}

#[expect(clippy::unwrap_used, reason = "the first one is always there")]
fn main() {
    let word = std::env::args().next().unwrap();
    println!("{word}");
}

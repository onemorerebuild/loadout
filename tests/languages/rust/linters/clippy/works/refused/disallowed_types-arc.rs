use std::sync::Arc;

fn main() {
    let word = Arc::new("hello");
    println!("{word}");
}

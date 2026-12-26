fn main() {
    let word = "hello";
    println!("{word}");
    let word = std::env::args().count();
    println!("{word}");
}

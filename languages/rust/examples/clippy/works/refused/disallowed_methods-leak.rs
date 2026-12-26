fn main() {
    let word: &'static str = Box::leak(String::from("hello").into_boxed_str());
    println!("{word}");
}

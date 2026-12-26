fn check(word: &str) {
    if word.is_empty() {
        std::process::exit(1);
    }
}

fn main() {
    check("hello");
}

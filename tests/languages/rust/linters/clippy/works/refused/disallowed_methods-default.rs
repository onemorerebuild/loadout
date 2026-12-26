fn main() {
    let text = std::fs::read_to_string("settings.json").unwrap_or_default();
    println!("{text}");
}

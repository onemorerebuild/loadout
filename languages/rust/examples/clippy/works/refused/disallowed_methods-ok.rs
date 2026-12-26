fn main() {
    let text = std::fs::read_to_string("settings.json").ok();
    println!("{text:?}");
}

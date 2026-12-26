fn main() {
    match std::env::args().count() {
        1 => println!("one"),
        _ => unreachable!(),
    }
}

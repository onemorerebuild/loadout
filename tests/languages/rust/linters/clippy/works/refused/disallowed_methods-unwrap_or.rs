fn main() {
    let port: u16 = std::env::args().collect::<String>().parse().unwrap_or(80);
    println!("{port}");
}

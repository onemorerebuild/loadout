fn port(text: &str) -> Result<u16, String> {
    text.parse().map_err(|_| "wrong".to_owned())
}

fn main() {
    println!("{:?}", port("80"));
}

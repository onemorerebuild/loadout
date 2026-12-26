fn main() {
    println!("hello");
}

#[test]
fn reads() {
    assert!("7".parse::<u8>().is_ok());
}

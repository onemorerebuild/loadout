fn main() {
    println!("hello");
}

#[test]
#[should_panic]
fn crashes() {
    let words: Vec<u8> = Vec::new();
    println!("{}", words[0]);
}

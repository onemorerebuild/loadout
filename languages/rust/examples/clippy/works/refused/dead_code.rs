fn main() {
    println!("hello");
}

fn double(number: u32) -> u32 {
    number * 2
}

#[test]
fn doubles() {
    assert_eq!(double(3), 6);
}

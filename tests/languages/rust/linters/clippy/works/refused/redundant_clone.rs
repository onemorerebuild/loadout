#[expect(clippy::disallowed_methods, reason = "only to see the other rule")]
fn main() {
    let words = vec![String::from("hello")];
    println!("{:?}", words.clone().into_boxed_slice());
}

#[expect(clippy::disallowed_methods, reason = "each list changes on its own")]
fn main() {
    let words = vec![String::from("hello")];
    let copy = words.clone();
    println!("{words:?} {copy:?}");
}

use std::cell::Cell;

fn main() {
    let count = Cell::new(1);
    count.set(2);
    println!("{}", count.get());
}

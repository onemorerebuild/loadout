#[derive(Clone, Copy)]
enum Kind {
    One,
    Two,
    Three,
    Four,
    Five,
    Six,
    Seven,
    Eight,
}

fn name(kind: Kind) -> &'static str {
    match kind {
        Kind::One => "one",
        Kind::Two => "two",
        Kind::Three => "three",
        Kind::Four => "four",
        Kind::Five => "five",
        Kind::Six => "six",
        Kind::Seven => "seven",
        Kind::Eight => "eight",
    }
}

fn main() {
    for kind in [
        Kind::One,
        Kind::Two,
        Kind::Three,
        Kind::Four,
        Kind::Five,
        Kind::Six,
        Kind::Seven,
        Kind::Eight,
    ] {
        println!("{}", name(kind));
    }
}

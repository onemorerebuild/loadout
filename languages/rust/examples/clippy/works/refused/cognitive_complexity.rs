fn kind(number: i32) -> &'static str {
    if number < 0 {
        return "negative";
    }
    if number == 0 {
        return "zero";
    }
    for divider in 2..number {
        if number % divider == 0 && divider > 2 || number > 100 {
            return "composite";
        }
        if divider > 50 || number > 900 {
            return "big";
        }
    }
    if number > 10 && number < 20 {
        "teen"
    } else if number > 1000 {
        "huge"
    } else {
        "prime"
    }
}

fn main() {
    println!("{}", kind(7));
}

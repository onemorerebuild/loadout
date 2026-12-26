#[derive(Clone, Copy)]
enum Answer {
    Yes,
    No,
    Maybe,
}

fn is_yes(answer: Answer) -> bool {
    match answer {
        Answer::Yes => true,
        _ => false,
    }
}

fn main() {
    for answer in [Answer::Yes, Answer::No, Answer::Maybe] {
        println!("{}", is_yes(answer));
    }
}

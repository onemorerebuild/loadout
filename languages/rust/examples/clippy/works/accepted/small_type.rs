#[derive(Clone, Copy)]
enum Answer {
    Yes,
    No,
}

fn say(answer: Answer) {
    match answer {
        Answer::Yes => println!("yes"),
        Answer::No => println!("no"),
    }
}

fn main() {
    say(Answer::Yes);
    say(Answer::No);
}

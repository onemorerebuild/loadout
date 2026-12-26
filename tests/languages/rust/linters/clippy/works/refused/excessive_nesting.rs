fn main() {
    for one in 0..3 {
        if one > 0 {
            for two in 0..3 {
                if two > 0 {
                    println!("{one} {two}");
                }
            }
        }
    }
}

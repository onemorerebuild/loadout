use std::collections::HashMap;

fn main() {
    let ports = HashMap::from([("wiki", 443), ("mail", 25)]);
    for (name, port) in &ports {
        println!("{name} {port}");
    }
}

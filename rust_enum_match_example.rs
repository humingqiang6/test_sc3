// Define an enum to demonstrate match usage
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Function that uses match to handle different enum variants
fn handle_message(msg: Message) {
    match msg {
        Message::Quit => {
            println!("Received Quit message");
        },
        Message::Move { x, y } => {
            println!("Moving to position x: {}, y: {}", x, y);
        },
        Message::Write(text) => {
            println!("Received text message: {}", text);
        },
        Message::ChangeColor(r, g, b) => {
            println!("Changing color to RGB({}, {}, {})", r, g, b);
        },
    }
}

// Another example with a simple enum
#[derive(Debug)]
enum Coin {
    Penny,
    Nickel,
    Dime,
    Quarter,
}

fn value_in_cents(coin: Coin) -> u8 {
    match coin {
        Coin::Penny => 1,
        Coin::Nickel => 5,
        Coin::Dime => 10,
        Coin::Quarter => 25,
    }
}

fn main() {
    // Example 1: Handling complex enum variants
    let quit_msg = Message::Quit;
    let move_msg = Message::Move { x: 10, y: 20 };
    let write_msg = Message::Write(String::from("Hello, Rust!"));
    let color_msg = Message::ChangeColor(255, 128, 0);

    handle_message(quit_msg);
    handle_message(move_msg);
    handle_message(write_msg);
    handle_message(color_msg);

    // Example 2: Simple enum matching
    println!("Penny value: {} cents", value_in_cents(Coin::Penny));
    println!("Quarter value: {} cents", value_in_cents(Coin::Quarter));
    
    // Example 3: Matching with Option<T>
    let some_number = Some(5);
    let no_number: Option<i32> = None;

    match some_number {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }

    match no_number {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }
}
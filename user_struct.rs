use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define the User struct with name and age fields
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new user instance
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename
    let random_suffix = generate_random_filename();
    let filename = format!("user_data_{}.txt", random_suffix);

    // Write user data to the file
    let mut file = File::create(&filename).expect("Unable to create file");
    writeln!(file, "User: {:?}", user).expect("Unable to write to file");
    
    println!("User data saved to file: {}", filename);
}

// Function to generate a pseudo-random string for the filename using current time
fn generate_random_filename() -> String {
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("{}", since_the_epoch.as_nanos())
}
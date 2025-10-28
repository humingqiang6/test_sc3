fn main() {
    // Basic ownership example
    println!("=== Ownership Demo ===");
    
    // Creating a string (heap allocated)
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);
    
    // Demonstrating ownership with functions
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile error!
    
    // Demonstrating borrowing
    let s4 = String::from("borrowed");
    let len = calculate_length(&s4); // &s4 creates a reference to s4
    println!("The length of '{}' is {}.", s4, len); // s4 is still valid here
    
    // Demonstrating mutable borrowing
    let mut s5 = String::from("hello");
    println!("Before mutation: {}", s5);
    change(&mut s5); // Pass a mutable reference
    println!("After mutation: {}", s5);
    
    // Demonstrating scope and drop
    {
        let s6 = String::from("inner scope");
        println!("In inner scope: {}", s6);
    } // s6 goes out of scope and is dropped here
    
    println!("Exited inner scope");
}

// Function that takes ownership of a string
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
} // some_string goes out of scope and is dropped here

// Function that borrows a string (takes a reference)
fn calculate_length(s: &String) -> usize {
    s.len() // We can use s but don't own it
} // s goes out of scope but nothing happens since we borrowed it

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // We can modify the original string
} // The mutable reference goes out of scope here
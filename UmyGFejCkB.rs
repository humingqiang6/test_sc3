// Rust Ownership Demo
// This code demonstrates Rust's ownership concepts including:
// 1. Ownership transfer
// 2. Borrowing (immutable and mutable)
// 3. Move semantics

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership
    println!("1. Basic Ownership:");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error
    println!("s2: {}", s2);
    println!();

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call, s3: {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("After function call, s3: {}", s3); // This would cause a compile error
    
    let x = 5; // integers are Copy types, so they don't get moved
    println!("Before function call, x: {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call, x: {}", x);
    println!();

    // 3. Return values and ownership
    println!("3. Return Values and Ownership:");
    let s4 = String::from("hello");
    println!("Original s4: {}", s4);
    
    let (s5, len) = calculate_length_with_return(s4);
    println!("Returned s5: {}, length: {}", s5, len);
    println!();

    // 4. Borrowing (immutable references)
    println!("4. Borrowing (Immutable References):");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    println!();

    // 5. Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // 6. Multiple references rules
    println!("6. Multiple References Rules:");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s8; // Now we can have an immutable reference
    let r3 = &s8; // And another immutable reference
    println!("Immutable references r2: {}, r3: {}", r2, r3);
    
    let r4 = &mut s8; // Now we can have a mutable reference again
    println!("Mutable reference r4: {}", r4);
    println!();

    // 7. Dangling references prevention
    println!("7. Dangling References Prevention:");
    let reference_to_nothing = dangle(); // This returns a valid String
    println!("Received from dangle function: {}", reference_to_nothing);
    println!();

    println!("=== End of Demo ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (integer)
fn make_copy(some_integer: i32) {
    println!("Function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope here, but since it's Copy, nothing special happens
}

// Function that calculates length by taking a reference
fn calculate_length(s: &String) -> usize {
    s.len()
} // s is a reference, so nothing is dropped here

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// Function that would return a dangling reference if we tried to return &String
// Instead, we return an owned String
fn dangle() -> String {
    let s = String::from("hello");
    // &s // This would be a dangling reference!
    s // Return the owned String instead
}

// Function that returns both the String and its length
fn calculate_length_with_return(s: String) -> (String, usize) {
    let length = s.len();
    (s, length)
}
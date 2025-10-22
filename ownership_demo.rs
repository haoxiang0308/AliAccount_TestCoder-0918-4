// Rust Ownership Demonstration
// This program shows how Rust's ownership system works

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    
    // The following line would cause a compile-time error:
    // println!("{}", s3); // Error: value borrowed here after move
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still valid after make_copy: {}", x); // This works fine

    // Example 3: Functions that return values
    println!("\n=== Example 3: Functions that Return Values ===");
    let s4 = String::from("hello");
    let s5 = take_and_return(s4); // s4 is moved to the function, which returns a new value
    println!("Returned string: {}", s5);
    
    // The following line would cause a compile-time error:
    // println!("{}", s4); // Error: value borrowed here after move

    // Example 4: References and borrowing
    println!("\n=== Example 4: References and Borrowing ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After change: {}", s7);
    
    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Preventing Multiple Mutable References ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // This is allowed
        println!("Mutable reference: {}", r1);
    } // r1 goes out of scope here, so we can create a new reference
    
    let r2 = &mut s8; // This is now allowed since r1 is out of scope
    println!("New mutable reference: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not a move) because integers are Copy types
fn make_copy(some_integer: i32) {
    println!("Made a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return(some_string: String) -> String {
    println!("Taking ownership and returning: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that takes a reference (borrows) instead of taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // We can use s here but we don't own it
} // s goes out of scope, but since we don't own it, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // We can modify the original string through the mutable reference
}
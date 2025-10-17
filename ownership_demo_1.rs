// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    makes_copy(x); // x is copied (i32 implements Copy trait)
    println!("x is still valid after function call: {}", x);

    // 3. Return values and scope
    println!("\n=== Return Values and Scope ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4: {}", s4);

    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    println!("s6: {}", s6);

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before mutation: {}", s8);
    change(&mut s8); // Pass mutable reference
    println!("After mutation: {}", s8);

    // 6. Multiple immutable references OR one mutable reference (but not both)
    println!("\n=== Borrowing Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now we can create a mutable reference (after immutable refs go out of scope)
    let r3 = &mut s9;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (i32 implements Copy)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it implements Copy, nothing special happens
}

// Function that gives ownership back to caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to caller
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that takes a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No drop happens here since we don't own the value
}

// Function that modifies through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}
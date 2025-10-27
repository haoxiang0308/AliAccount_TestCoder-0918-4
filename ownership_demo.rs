fn main() {
    // Ownership demonstration in Rust
    
    // 1. Basic ownership transfer
    println!("=== Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error
    println!("s2: {}", s2);
    
    // 2. Ownership with functions
    println!("\n=== Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after function call: {}", x);
    
    // 3. Returning values and ownership
    println!("\n=== Returning Values and Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);
    
    // 4. Borrowing
    println!("\n=== Borrowing ===");
    let s6 = String::from("hello");
    let len2 = calculate_length_with_reference(&s6); // &s6 creates a reference
    println!("The length of '{}' is {}.", s6, len2); // s6 is still valid
    
    // 5. Mutable borrowing
    println!("\n=== Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After change: {}", s7);
    
    // 6. Multiple immutable references or one mutable reference
    println!("\n=== Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // A mutable reference is allowed only when no immutable references exist
    let r3 = &mut s8;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that takes a reference to avoid taking ownership
fn calculate_length_with_reference(s: &String) -> usize {
    s.len() // We can use the reference just like the original value
} // s is a reference so nothing is dropped

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
}
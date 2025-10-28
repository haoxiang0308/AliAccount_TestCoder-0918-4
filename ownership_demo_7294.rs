// Rust Ownership Demo
// This program demonstrates Rust's ownership system, which is one of its most unique and important features.

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic ownership transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("{}", s1);  // This would cause a compile-time error because s1 is no longer valid
    
    println!("s2: {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function ownership transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3's ownership is moved to the function
    // println!("{}", s3);  // This would cause a compile-time error
    
    let x = 5;
    makes_copy(x);  // x is copied (not moved) because it's an integer (Copy type)
    println!("x is still valid after function call: {}", x);  // This works fine

    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);  // s4 is moved to the function, and s5 is returned
    println!("The length of '{}' is {}.", s5, len);

    // Example 4: Borrowing (reference)
    println!("\n=== Example 4: Borrowing (reference) ===");
    let s6 = String::from("hello");
    let len2 = calculate_length_with_reference(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len2);  // s6 is still valid here because we only borrowed it

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After modification: {}", s7);

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Preventing multiple mutable references ===");
    let mut s8 = String::from("hello");
    {
        let r1 = &mut s8;  // First mutable reference
        println!("First mutable reference: {}", r1);
    }  // r1 goes out of scope here, so we can create a new reference
    
    let r2 = &mut s8;  // This is allowed because r1 is out of scope
    println!("Second mutable reference: {}", r2);

    // Example 7: Mixing mutable and immutable references
    println!("\n=== Example 7: Mixing mutable and immutable references ===");
    let mut s9 = String::from("hello");
    let r3 = &s9;  // immutable reference
    let r4 = &s9;  // another immutable reference
    println!("Immutable references: {} and {}", r3, r4);
    
    // After this point, we can't create a mutable reference until r3 and r4 go out of scope
    let r5 = &mut s9;  // mutable reference
    println!("Mutable reference: {}", r5);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (integers implement the Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but nothing special happens since integers implement Copy
}

// Function that takes ownership of a string, calculates its length, and returns both
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of the string
    (s, length)
}

// Function that takes a reference to a string (borrowing)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}  // s goes out of scope here, but since it doesn't have ownership of the underlying value, nothing happens

// Function that takes a mutable reference to modify the string
fn change_string(s: &mut String) {
    s.push_str(", world!");  // append a string literal to the String
}
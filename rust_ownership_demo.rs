// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // 1. Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1: {}", s1);  // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. When the owner goes out of scope, the value will be dropped
    let s3 = String::from("world");
    takes_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3: {}", s3);  // This would cause a compile error!

    let x = 5;  // Integer types implement Copy trait
    makes_copy(x);  // x is copied, not moved
    println!("x is still available: {}", x);  // This works fine

    // 4. Returning values can transfer ownership back
    let s4 = gives_ownership();  // s4 receives ownership
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5 is moved to function, s6 receives ownership
    println!("s4: {}, s6: {}", s4, s6);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with copy types (like integers)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it implements Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // Return ownership to caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to caller
}
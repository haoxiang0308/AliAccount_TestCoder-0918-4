// Rust Ownership Concept Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("{}", s1);  // This would cause a compile error!
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("{}", s3);  // This would cause a compile error!

    let s4 = String::from("Rust");
    let s5 = gives_ownership(s4);  // s4 is moved to the function, and returned value is assigned to s5
    println!("s5: {}", s5);

    // Example 3: References and borrowing
    println!("\n=== Example 3: References and Borrowing ===");
    let s6 = String::from("borrowed");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6 (no ownership transfer)
    println!("The length of '{}' is {}.", s6, len);

    // Example 4: Mutable references
    println!("\n=== Example 4: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After modification: {}", s7);

    // Example 5: Multiple immutable references or one mutable reference
    println!("\n=== Example 5: Borrowing Rules ===");
    let mut s8 = String::from("test");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this would cause an error if r1 and r2 were still in scope)
    {
        let r1 = &s8;
        let r2 = &s8;
        println!("Inside scope - r1: {}, r2: {}", r1, r2);
    } // r1 and r2 go out of scope here
    
    let r3 = &mut s8;  // Now we can have a mutable reference
    println!("r3: {}", r3);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved to this function.", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that returns ownership of a string
fn gives_ownership(some_string: String) -> String {
    // some_string comes into scope
    some_string  // some_string is returned, transferring ownership
}

// Function that calculates length using a reference
// This function borrows the string without taking ownership
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference to a String, so no ownership is transferred
}          // The string is not dropped here because this function didn't have ownership

// Function that modifies a string using a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");  // Append to the string
}
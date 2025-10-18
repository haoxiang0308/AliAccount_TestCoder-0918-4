// Rust Ownership Demo
// This program demonstrates the three key ownership rules in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    let len = calculate_length(s3); // s3 is moved to the function
    // println!("{}", s3); // This would cause an error - s3 is no longer valid
    println!("Length: {}", len);

    // Example 3: Borrowing (using references)
    println!("\n=== Example 3: Borrowing (References) ===");
    let s4 = String::from("hello");
    let len2 = calculate_length_with_reference(&s4); // s4 is borrowed, not moved
    println!("s4: {}, Length: {}", s4, len2); // s4 is still valid

    // Example 4: Mutable borrowing
    println!("\n=== Example 4: Mutable Borrowing ===");
    let mut s5 = String::from("hello");
    println!("Before mutation: {}", s5);
    change_string(&mut s5); // Pass a mutable reference
    println!("After mutation: {}", s5);

    // Example 5: Multiple immutable references or one mutable reference
    println!("\n=== Example 5: Borrowing Rules ===");
    let mut s6 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this would cause an error if we uncomment r1 or r2):
    // println!("r1: {}, r2: {}, s6: {}", r1, r2, s6); // This would cause an error
    let r3 = &mut s6;
    println!("r3: {}", r3);
    
    // Example 6: Dangling references (this is prevented by Rust)
    println!("\n=== Example 6: Preventing Dangling References ===");
    let s7 = create_string();
    println!("Created string: {}", s7);
    // The function below would cause a compile-time error if uncommented
    // let dangling = dangle(); // This would not compile
}

// Function that takes ownership of a string
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that borrows a string (takes a reference)
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when it goes out of scope
}

// Function that mutates a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// Function that creates and returns a string (transferring ownership)
fn create_string() -> String {
    let s = String::from("I'm created in a function!");
    s // Transfer ownership to the caller
}

// This function would cause a compile-time error because it tries to return a reference
// to a value that will be dropped when the function ends
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // s will be dropped at the end of the function, so returning a reference to it would be dangerous
// }
fn main() {
    // Demonstrating ownership in Rust
    println!("=== Rust Ownership Demo ===");

    // 1. Ownership transfer with String
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile-time error
    
    println!("s2: {}", s2);

    // 2. Function taking ownership
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile-time error

    // 3. Function returning ownership
    let s4 = gives_ownership(); // s4 receives ownership
    println!("s4: {}", s4);

    // 4. Borrowing (references)
    let len = calculate_length(&s4); // &s4 creates a reference to s4
    println!("Length of '{}' is {}", s4, len);

    // 5. Mutable borrowing
    let mut s5 = String::from("Hello");
    println!("Before mutation: {}", s5);
    change_string(&mut s5); // Pass a mutable reference
    println!("After mutation: {}", s5);

    // 6. Demonstrating borrowing rules
    let r1 = &s5; // immutable reference
    let r2 = &s5; // another immutable reference
    println!("r1 and r2: {} {}", r1, r2); // Both are valid
    
    let r3 = &mut s5; // mutable reference
    println!("r3: {}", r3); // Only the mutable reference is valid now
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("The string '{}' was moved into this function", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that returns ownership of a String
fn gives_ownership() -> String {
    let some_string = String::from("I was created and returned");
    some_string // Return ownership of the string
}

// Function that calculates length by borrowing
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the owner
    s.len() // We can use s but we don't own it
} // s goes out of scope, but since it doesn't own the data, nothing happens

// Function that mutates a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!"); // We can modify the string through the mutable reference
} // s goes out of scope, but since it's just a reference, nothing happens to the original string
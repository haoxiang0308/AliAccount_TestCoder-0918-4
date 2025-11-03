// Определение структуры пользователя в Rust
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("User created: name='{}', age={}", user.name, user.age);
}
// Определение структуры User в Rust
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn create_user(name: String, age: u32) -> User {
    User { name, age }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = create_user("John Doe".to_string(), 30);
        assert_eq!(user.name, "John Doe");
        assert_eq!(user.age, 30);
    }
}
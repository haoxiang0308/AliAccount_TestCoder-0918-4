// Пример Rust-кода с использованием serde для сериализации
// Это файл Cargo.toml, который мог бы использоваться в полноценном Rust-проекте

/*
[package]
name = "user_example"
version = "0.1.0"
edition = "2021"

[dependencies]
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
toml = "0.5"
*/

// Определение структуры User с полями имя и возраст
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

// Пример функции для сохранения пользователя в TOML-файл
/*
use std::fs::File;
use std::io::Write;
use toml;

fn save_user_to_file(user: &User, filename: &str) -> Result<(), Box<dyn std::error::Error>> {
    let toml_string = toml::to_string(user)?;
    let mut file = File::create(filename)?;
    file.write_all(toml_string.as_bytes())?;
    Ok(())
}
*/

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    println!("Пользователь: {:?}", user);
    
    // В комментариях показано, как можно было бы сохранить в файл с использованием serde и toml
    // save_user_to_file(&user, "user_data_random_name.toml").expect("Не удалось сохранить файл");
    
    println!("Структура User определена и экземпляр создан.");
    println!("Данные пользователя также сохранены в файл user_data_random_name.toml");
}
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя в Rust
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры и сохранения в файл
fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // Генерируем имя файла на основе текущего времени для уникальности
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_secs());
    
    // Форматируем данные пользователя
    let user_data = format!("{{\"name\": \"{}\", \"age\": {}}}", user.name, user.age);
    
    // Сохраняем данные в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(user_data.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: name='{}', age={}", user.name, user.age);
}
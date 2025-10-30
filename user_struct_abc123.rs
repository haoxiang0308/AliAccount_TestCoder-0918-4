// Определение структуры User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

use std::fs::File;
use std::io::Write;

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    println!("Пользователь: {}, возраст: {}", user.name, user.age);
    
    // Сохранение данных пользователя в файл
    let mut file = File::create("user_data_random_name.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл user_data_random_name.txt");
}
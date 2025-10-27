use std::fs::File;
use std::io::Write;

struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.txt", (std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos() % 1000000));
    
    // Формируем строку с данными пользователя
    let user_data = format!("Name: {}\nAge: {}", user.name, user.age);
    
    // Записываем данные в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(user_data.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
}
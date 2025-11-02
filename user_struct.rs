use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now().duration_since(UNIX_EPOCH).unwrap();
    let random_suffix = rand::thread_rng().gen::<u32>();
    let filename = format!("user_data_{}_{}.txt", start.as_secs(), random_suffix);

    // Сохраняем данные в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");

    println!("Структура пользователя сохранена в файл: {}", filename);
}
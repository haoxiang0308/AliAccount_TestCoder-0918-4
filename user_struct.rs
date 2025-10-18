#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("Created user: {:?}", user);
    
    // Генерация случайного имени файла
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    
    let filename = format!("user_data_{}.txt", timestamp);
    
    // Запись данных пользователя в файл
    let mut file = File::create(&filename).expect("Unable to create file");
    writeln!(file, "Name: {}", user.name).expect("Unable to write name");
    writeln!(file, "Age: {}", user.age).expect("Unable to write age");
    
    println!("User data saved to file: {}", filename);
}
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени в наносекундах
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());

    // Сохраняем структуру в файл
    let mut file = File::create(&random_filename)?;
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}
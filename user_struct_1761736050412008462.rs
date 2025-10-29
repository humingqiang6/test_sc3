use std::fs::File;
use std::io::Write;

// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    // Вывод информации о пользователе
    println!("Пользователь: {}, Возраст: {}", user.name, user.age);
    
    // Сохранение информации о пользователе в файл
    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл user_data.txt");
}
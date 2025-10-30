// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Выводим информацию о пользователе
    println!("Пользователь: {}, возраст: {}", user.name, user.age);

    // Сохраняем структуру в файл со случайным именем
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерируем "случайное" имя файла на основе текущего времени
    let time = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должна быть после эпохи UNIX");
    let random_filename = format!("user_data_{}.rs", time.as_nanos());
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    
    writeln!(file, "struct User {{").expect("Не удалось записать в файл");
    writeln!(file, "    name: String,").expect("Не удалось записать в файл");
    writeln!(file, "    age: u32,").expect("Не удалось записать в файл");
    writeln!(file, "}}").expect("Не удалось записать в файл");
    
    writeln!(file, "").expect("Не удалось записать в файл");
    writeln!(file, "let user = User {{").expect("Не удалось записать в файл");
    writeln!(file, "    name: String::from(\"{}\"),", user.name).expect("Не удалось записать в файл");
    writeln!(file, "    age: {},").expect("Не удалось записать в файл");
    writeln!(file, "}};").expect("Не удалось записать в файл");
    
    println!("Структура сохранена в файл: {}", random_filename);
}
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
    println!("Пользователь: {:?}, Возраст: {}", user, user.age);
    
    // Сохранение в файл (с использованием serde для сериализации)
    // Закомментировано, так как требует дополнительных зависимостей
    /*
    use std::fs::File;
    use std::io::Write;
    
    let serialized = format!("{:#?}", user);
    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    file.write_all(serialized.as_bytes()).expect("Не удалось записать в файл");
    */
}
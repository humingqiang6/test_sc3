#!/bin/bash

# Функция для создания резервной копии файла со случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли исходный файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует"
        exit 1
    fi
    
    # Генерируем случайное имя файла, используя дату и случайное число
    random_name=$(date +%s%N)_$RANDOM
    extension="${source_file##*.}"
    
    # Если у исходного файла было расширение, добавляем его к новому имени
    if [[ "$extension" != "$source_file" ]]; then
        backup_file="${random_name}.${extension}"
    else
        backup_file="$random_name"
    fi
    
    # Создаем резервную копию
    cp "$source_file" "$backup_file"
    
    echo "Резервная копия файла создана: $backup_file"
}

# Проверяем, передан ли аргумент
if [[ $# -eq 0 ]]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

create_backup "$1"
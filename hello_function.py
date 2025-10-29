import random
import string

def print_hello():
    print('Привет, мир!')

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Сохраняем функцию в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write("def print_hello():\n    print('Привет, мир!')\n")

print(f"Функция сохранена в файл: {random_filename}")
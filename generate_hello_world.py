#!/usr/bin/env python3
import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла с расширением .py"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def hello_world():
    """Функция, которая выводит 'Привет, мир!'"""
    print('Привет, мир!')

# Генерируем случайное имя файла
filename = generate_random_filename()

# Создаем содержимое файла с функцией
content = '''def hello_world():
    print('Привет, мир!')

hello_world()
'''

# Сохраняем функцию в файл со случайным именем
with open(filename, 'w', encoding='utf-8') as f:
    f.write(content)

print(f"Файл '{filename}' создан с функцией, выводящей 'Привет, мир!'")
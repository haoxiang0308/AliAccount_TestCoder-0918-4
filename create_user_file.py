import json
import random
import string
from datetime import datetime

# Определяем структуру пользователя с помощью словаря
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("John Doe", 30)

# Генерируем случайное имя файла
random_filename = f"user_data_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}_{int(datetime.now().timestamp())}.json"

# Сохраняем данные пользователя в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump({"name": user.name, "age": user.age}, f)

print(f"User data saved to file: {random_filename}")
print(f"User: name='{user.name}', age={user.age}")
import random
import string
import os

# Определяем структуру точки
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"

# Создаем экземпляр точки
point = Point(3.5, 7.2)
print(f"Created: {point}")

# Генерируем случайное имя файла
random_name = "point_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".dat"

# Сохраняем информацию о точке в файл
with open(random_name, 'w') as f:
    f.write(f"{point.x},{point.y}")

print(f"Point data saved to file: {random_name}")

# Проверяем, что файл создан
if os.path.exists(random_name):
    print(f"File {random_name} exists and contains:")
    with open(random_name, 'r') as f:
        print(f.read())
import random
import json
import struct

# Определяем "структуру" точки (аналог структуры на Zig)
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

# Создаем экземпляр точки
point = Point(3.14, 2.71)

# Генерируем случайное имя файла
random_number = random.randint(100000, 999999)
filename = f"point_data_{random_number}.txt"

# Сохраняем информацию о точке в файл
with open(filename, 'w') as file:
    file.write(f"Point coordinates:\nx: {point.x}\ny: {point.y}\n")

print(f"Point data saved to file: {filename}")
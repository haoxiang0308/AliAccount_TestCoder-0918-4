#!/bin/bash

# Генерируем случайное число для имени файла
RANDOM_NUMBER=$RANDOM
FILE_NAME="processes_$RANDOM_NUMBER.csv"

# Получаем список процессов и сохраняем в файл
# Используем формат, похожий на CSV, с заголовками
ps -eo pid,ppid,cmd,%cpu,%mem --no-headers | awk 'BEGIN{OFS=","} {print $1,$2,$3,$4,$5}' > "$FILE_NAME"

# Добавляем заголовки в начало файла
sed -i '1i PID,PPID,CMD,CPU%,MEM%' "$FILE_NAME"

echo "Список процессов сохранен в файл: $FILE_NAME"
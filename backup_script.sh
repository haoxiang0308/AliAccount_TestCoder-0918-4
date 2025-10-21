#!/bin/bash

# Функция для создания резервной копии файла со случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: Файл $source_file не существует."
        exit 1
    fi
    
    # Генерируем случайное имя файла для резервной копии
    local random_name=$(mktemp --dry-run)
    local backup_file="${random_name##*/}"  # Извлекаем только имя файла без пути
    
    # Копируем файл
    cp "$source_file" "$backup_file"
    
    echo "Создана резервная копия файла: $source_file -> $backup_file"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

# Вызываем функцию создания резервной копии
create_backup "$1"
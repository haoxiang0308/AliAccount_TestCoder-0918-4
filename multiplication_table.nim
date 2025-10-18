# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка
  stdout.write("   ")
  for j in 1..size:
    stdout.write align($j, 4)
  echo ""
  
  # Вывод разделителя
  stdout.write("   ")
  for j in 1..size:
    stdout.write "----"
  echo ""
  
  # Вывод строк таблицы
  for i in 1..size:
    stdout.write align($i, 2) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    echo ""

# Пример использования
printMultiplicationTable(10)
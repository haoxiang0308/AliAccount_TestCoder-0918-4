import strutils

# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Выводим заголовок
  stdout.write("    ")
  for i in 1..size:
    stdout.write($i & repeat(" ", 6 - len($i)))
  echo ""
  
  # Выводим разделитель
  stdout.write("    ")
  for i in 1..size:
    stdout.write "------"
  echo ""
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(($i) & repeat(" ", 4 - len($i)))
    for j in 1..size:
      let result = $(i * j)
      stdout.write(result & repeat(" ", 6 - len(result)))
    echo ""

# Пример использования
printMultiplicationTable(10)
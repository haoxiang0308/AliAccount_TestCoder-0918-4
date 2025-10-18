# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Выводим заголовок
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j, " ")
  stdout.write("\n")
  
  # Выводим разделитель
  stdout.write("   ")
  for j in 1..size:
    stdout.write("---")
  stdout.write("\n")
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write((i * j).align(2), " ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)
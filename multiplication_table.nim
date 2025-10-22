import strutils

proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Печатаем заголовок
  stdout.write("   ")
  for j in 1..n:
    stdout.write(($j).align(4))
  echo ""
  
  # Печатаем разделитель
  stdout.write("   ")
  for j in 1..n:
    stdout.write("----")
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..n:
    stdout.write(($i).align(2) & "|")
    for j in 1..n:
      stdout.write(($(i * j)).align(4))
    echo ""

# Пример использования
printMultiplicationTable(10)
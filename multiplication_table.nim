# Процедура для вывода таблицы умножения
import strutils

proc printMultiplicationTable(size: int) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("   |")
  for i in 1..size:
    stdout.write((($i).align(4)))
  echo ""
  
  # Печатаем разделитель
  stdout.write("---|")
  for i in 1..size:
    stdout.write(("----").align(4))
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(($i).align(3) & "|")
    for j in 1..size:
      stdout.write(($(i * j)).align(4))
    echo ""

# Пример использования
printMultiplicationTable(10)
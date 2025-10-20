proc printMultiplicationTable() =
  ## Выводит таблицу умножения 10x10
  for i in 1..10:
    for j in 1..10:
      stdout.write((i * j).align(4))
    echo ""

# Вызов процедуры для демонстрации
printMultiplicationTable()
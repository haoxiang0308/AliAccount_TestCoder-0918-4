# Генерируем случайное число для имени файла
$randomNumber = Get-Random
$fileName = "processes_$randomNumber.csv"

# Получаем список процессов и сохраняем в CSV-файл
Get-Process | Export-Csv -Path $fileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $fileName"
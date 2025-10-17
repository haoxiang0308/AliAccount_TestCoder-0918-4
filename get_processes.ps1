# Генерируем случайное число для имени файла
$randomNumber = Get-Random
$fileName = "processes_$randomNumber.txt"

# Получаем список процессов и сохраняем в файл
Get-Process | Out-File -FilePath $fileName

Write-Output "Список процессов сохранен в файл: $fileName"
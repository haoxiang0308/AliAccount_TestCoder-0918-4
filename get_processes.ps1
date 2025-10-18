# PowerShell-скрипт для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $randomFileName

Write-Host "Список процессов сохранен в файл: $randomFileName"
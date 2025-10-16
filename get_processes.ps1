# Получить список процессов
$processes = Get-Process

# Сгенерировать случайное имя файла
$randomFileName = [System.Guid]::NewGuid().ToString() + ".csv"

# Сохранить список процессов в файл
$processes | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"
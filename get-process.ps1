# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерируем случайное имя файла
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$fileName = "$randomName.txt"

# Путь к файлу (в текущей директории)
$filePath = Join-Path -Path $PSScriptRoot -ChildPath $fileName

# Получаем список процессов и сохраняем в файл
Get-Process | Format-Table -AutoSize | Out-File -FilePath $filePath

Write-Host "Список процессов сохранен в файл: $filePath"

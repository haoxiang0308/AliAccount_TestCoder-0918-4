# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random -Maximum 1000000) + ".csv"
$processes | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Output "Process list saved to $randomFileName"
# PowerShell script to get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$userInfo | Out-File -FilePath "user-info.txt" -Encoding UTF8
Write-Host "User information saved to user-info.txt"
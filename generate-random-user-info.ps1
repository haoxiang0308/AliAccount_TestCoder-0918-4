# PowerShell script to get current user information and save to a randomly named .ps1 file
$randomName = [System.IO.Path]::GetRandomFileName() -replace '\.', ''  # Remove the extension part from the random filename
$outputFileName = "$randomName.ps1"

# Get user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain

# Save user information to the randomly named file
$userInfo | Out-File -FilePath $outputFileName -Encoding UTF8

Write-Host "User information saved to $outputFileName"
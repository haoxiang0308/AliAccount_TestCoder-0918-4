# PowerShell脚本：获取当前用户信息

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = $env:USERDNSDOMAIN
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    OSVersion = [System.Environment]::OSVersion.VersionString
    CurrentDirectory = Get-Location
}

# 显示用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomName = "userinfo_" + (Get-Random -Maximum 100000) + ".ps1"

# 将信息保存到随机命名的.ps1文件
$outputPath = Join-Path $PSScriptRoot $randomName
$currentUserInfo | Out-File -FilePath $outputPath -Encoding UTF8
Write-Host "用户信息已保存到随机命名的文件: $outputPath" -ForegroundColor Yellow
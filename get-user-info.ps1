# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "HomePath" = $env:HOMEPATH
    "HomeDrive" = $env:HOMEDRIVE
    "LogonServer" = $env:LOGONSERVER
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 创建包含用户信息的新脚本
$newScriptContent = @"
# 生成时间: $(Get-Date)
# 用户信息脚本

`$userInfo = @{
    "UserName" = "$($currentUserInfo["UserName"])"
    "UserDomain" = "$($currentUserInfo["UserDomain"])"
    "ComputerName" = "$($currentUserInfo["ComputerName"])"
    "UserProfile" = "$($currentUserInfo["UserProfile"])"
    "HomePath" = "$($currentUserInfo["HomePath"])"
    "HomeDrive" = "$($currentUserInfo["HomeDrive"])"
    "LogonServer" = "$($currentUserInfo["LogonServer"])"
}

Write-Host "用户信息:" -ForegroundColor Green
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key : `$(`$userInfo[`$key])"
}
"@

# 保存到随机命名的.ps1文件
$newScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName" -ForegroundColor Yellow
# 获取当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户全名: $([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)"
Write-Host "用户SID: $([System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value)"
Write-Host "用户目录: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
Write-Host ""

# 获取当前用户详细信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "当前用户主体名称: $($currentUser.Name)"
Write-Host "当前用户身份类型: $($currentUser.AuthenticationType)"
Write-Host "是否为Windows身份验证: $($currentUser.IsAuthenticated)"
Write-Host ""

# 获取当前用户的组成员信息
Write-Host "当前用户所属组:"
$currentUser.Groups | ForEach-Object {
    try {
        $groupName = $_.Translate([System.Security.Principal.NTAccount]).Value
        Write-Host "  - $groupName"
    } catch {
        Write-Host "  - $($_.Value) (无法转换为账户名)"
    }
}

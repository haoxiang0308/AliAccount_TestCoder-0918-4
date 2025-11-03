import os
import random
import string

def generate_random_filename():
    """生成随机的.ps1文件名"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.ps1"

def create_powershell_script():
    """创建PowerShell脚本来获取当前用户信息"""
    powershell_code = """# 获取当前用户信息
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
"""
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 将PowerShell代码写入文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_code)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    create_powershell_script()
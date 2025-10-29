# PowerShell script to generate another PowerShell script that gets current user info with random name

# Function to generate a random filename
function Get-RandomFileName {
    $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
    $randomName = -join ((1..10) | ForEach-Object { $chars | Get-Random })
    return "user_info_$randomName.ps1"
}

# Content for the user info script
$userInfoScriptContent = @'
# Get current user information
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentUserInfo.Name
$displayName = $currentUserInfo.Name.Split('\')[-1]
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUserInfo)
$isAdministrator = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

# Create a custom object with user information
$userInfo = [PSCustomObject]@{
    Username = $username
    DisplayName = $displayName
    IsAdministrator = $isAdministrator
    UserPrincipal = $userPrincipal.Identity.Name
}

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $($userInfo.Username)"
Write-Host "DisplayName: $($userInfo.DisplayName)"
Write-Host "Is Administrator: $($userInfo.IsAdministrator)"
Write-Host "User Principal: $($userInfo.UserPrincipal)"

# Save to file as well
$userInfo | Export-Csv -Path "current_user_info.csv" -NoTypeInformation
Write-Host "User information also saved to current_user_info.csv" -ForegroundColor Green
'@

# Generate random filename
$randomFileName = Get-RandomFileName

# Write the content to the randomly named file
$userInfoScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Created user info script: $randomFileName" -ForegroundColor Yellow
Write-Host "To execute the script, run: .\$randomFileName" -ForegroundColor Cyan
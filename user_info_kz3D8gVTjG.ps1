# Get current user information
$username = $env:USERNAME
$computername = $env:COMPUTERNAME
$userdomain = $env:USERDOMAIN

# For Windows systems, we can also get more detailed user information
if (Get-Command Get-WmiObject -ErrorAction SilentlyContinue) {
    try {
        $userDetails = Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username' AND Domain='$userdomain'"
        $fullName = $userDetails.FullName
        $SID = $userDetails.SID
    } catch {
        $fullName = "N/A"
        $SID = "N/A"
    }
} else {
    $fullName = "N/A"
    $SID = "N/A"
}

# Create a custom object with user information
$userInfo = [PSCustomObject]@{
    Username = $username
    ComputerName = $computername
    UserDomain = $userdomain
    FullName = $fullName
    SID = $SID
    CurrentDirectory = $PWD.Path
    PowerShellVersion = $PSVersionTable.PSVersion.ToString()
}

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $($userInfo.Username)"
Write-Host "Computer Name: $($userInfo.ComputerName)"
Write-Host "User Domain: $($userInfo.UserDomain)"
Write-Host "Full Name: $($userInfo.FullName)"
Write-Host "SID: $($userInfo.SID)"
Write-Host "Current Directory: $($userInfo.CurrentDirectory)"
Write-Host "PowerShell Version: $($userInfo.PowerShellVersion)"

# Export user information to CSV
$userInfo | Export-Csv -Path "current_user_info.csv" -NoTypeInformation
Write-Host "User information also saved to current_user_info.csv" -ForegroundColor Green

#!/usr/bin/env python3
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .ps1 extension"""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"user_info_{random_chars}.ps1"

def create_powershell_script():
    """Create a PowerShell script that gets current user information"""
    powershell_content = '''# Get current user information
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
'''

    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the PowerShell content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(powershell_content)
    
    print(f"Created PowerShell script: {random_filename}")
    print(f"Script content saved successfully.")

if __name__ == "__main__":
    create_powershell_script()
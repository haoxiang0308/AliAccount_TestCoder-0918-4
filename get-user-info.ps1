# Get current user information (cross-platform approach)
$username = if ($env:USERNAME) { $env:USERNAME } else { $env:USER }
$fullName = if ($env:FULLNAME) { $env:FULLNAME } else { if ($env:USER) { $env:USER } else { $username } }
$userDomain = if ($env:USERDOMAIN) { $env:USERDOMAIN } else { if ($env:HOSTNAME) { $env:HOSTNAME } else { "Unknown" } }

# Create a random filename
$randomName = "user_info_" + (Get-Random -Maximum 9999) + ".ps1"
$outputPath = Join-Path $PSScriptRoot $randomName

# Prepare the content to save
$content = @"
# User Information
Username: $username
Full Name: $fullName
Domain/Host: $userDomain
"@

# Write the content to the random-named file
Set-Content -Path $outputPath -Value $content

Write-Host "User information saved to: $outputPath"
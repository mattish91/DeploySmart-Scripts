<#
.SYNOPSIS
Brief one-line description of the script.

.DESCRIPTION
Detailed description of what this script does, how it works, and any important notes.

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : YYYY-MM-DD
Modified    : YYYY-MM-DD
Version     : 1.0.0
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later
- Administrator privileges
- Internet connection

.EXAMPLE
.\ScriptName.ps1

Description of what this example does.

.OUTPUTS
None

.EXITCODES
0 = Success
1 = General Error
2 = Download Failed
3 = Installation Failed

.CHANGELOG

1.0.0
- Initial release
#>

$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Define temp path
$tp = "C:\DeploySmart\TempPath"
if (-not (Test-Path $tp)) {
    New-Item -Path $tp -ItemType Directory -Force | Out-Null
}

# Download URL and installer name
$Url = "https://example.com/installer.exe"
$Installer = "installer.exe"

# Download installer
Invoke-WebRequest -Uri $Url -OutFile "$tp\$Installer" -ErrorAction Stop

# Install silently
Start-Process -FilePath "$tp\$Installer" -ArgumentList "/quiet /norestart" -Wait

# Wait for installation to complete
Start-Sleep -Seconds 30

# Cleanup
Remove-Item -Path "$tp\$Installer" -Force -ErrorAction SilentlyContinue
<#
.SYNOPSIS
Automate the installation of Cleanup.

.DESCRIPTION
Downloads and installs the latest available version of Cleanup. Designed for unattended deployments and remote management systems.

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : 2026-12-02
Modified    : 2026-12-02
Version     : 1.0.0
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later
- Administrator privileges
- Internet connection

.EXAMPLE
.\Cleanup.ps1

Installs the latest version of Cleanup using default settings.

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
if (Test-Path "C:\Windows.old") {
Remove-Item -Path "C:\Windows.old" -Recurse -Force
}

# Delete C:\TempPath if it exists.
if (Test-Path "C:\DeploySmart\TempPath") {
Remove-Item -Path "C:\DeploySmart\TempPath" -Recurse -Force
}

# Clean up the Dell CCTK Toolkit left behind after BIOS password is set. (If ever used)
msiexec.exe /x "{C8EA30FC-B20B-465E-9D8A-CDDC09EA72D4}" /qn /norestart

# Cleanup sensitive leftovers from deployment.
if (Test-Path "C:\Windows\Setup\Scripts") {
Move-Item -Path "C:\Windows\Setup\Scripts\*.log" -Destination "C:\DeploySmart\logs\" -Force
Remove-Item -Path "C:\Windows\Setup\Scripts" -Recurse -Force
}


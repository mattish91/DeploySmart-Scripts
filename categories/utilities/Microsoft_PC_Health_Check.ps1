<#
.SYNOPSIS
Automate the installation of Microsoft_PC_Health_Check.

.DESCRIPTION
Downloads and installs the latest available version of Microsoft_PC_Health_Check. Designed for unattended deployments and remote management systems.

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
.\Microsoft_PC_Health_Check.ps1

Installs the latest version of Microsoft_PC_Health_Check using default settings.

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
$msiUrl = "https://aka.ms/GetPCHealthCheckApp"
$downloadPath = "C:\DeploySmart\TempPath\PCHealthCheckSetup.msi"

# Download the MSI
Invoke-WebRequest -Uri $msiUrl -OutFile $downloadPath

# Install silently
Start-Process "msiexec.exe" -ArgumentList "/i `"$downloadPath`" /quiet /norestart" -Wait

# Optionally delete the installer
Remove-Item $downloadPath -Force


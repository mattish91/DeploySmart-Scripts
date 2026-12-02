<#
.SYNOPSIS
Automate the installation of Brave.

.DESCRIPTION
Downloads and installs the latest available version of Brave. Designed for unattended deployments and remote management systems.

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
.\Brave.ps1

Installs the latest version of Brave using default settings.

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
# Script made by Mattias Magnusson 2025-08-22
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath" 
mkdir $tp -EA SilentlyContinue
$Url = "https://brave-browser-downloads.s3.brave.com/latest/brave_installer-x64.exe"
$Installer = "brave_installer-x64.exe"
Invoke-WebRequest -Uri $Url -OutFile $tp\$Installer
Start-Process -FilePath $tp\$Installer -ArgumentList "--install --silent --system-level" -Wait
Start-Sleep -Seconds 30
del $tp\$Installer


<#
.SYNOPSIS
Automate the installation of NTLite.

.DESCRIPTION
Downloads and installs the latest available version of NTLite. Designed for unattended deployments and remote management systems.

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
.\NTLite.ps1

Installs the latest version of NTLite using default settings.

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
# Script made by Mattias Magnusson 2025-09-23
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath" 
mkdir $tp -EA SilentlyContinue
$Url = "https://downloads.ntlite.com/files/NTLite_setup_x64.exe"
$Installer = "NTLite_setup_x64.exe"
Invoke-WebRequest -Uri $Url -OutFile $tp\$Installer
Start-Process -FilePath $tp\$Installer -ArgumentList "/SP /SILENT /NORESTART /CLOSEAPPLICATIONS" -Wait
Start-Sleep -Seconds 30
del $tp\$Installer


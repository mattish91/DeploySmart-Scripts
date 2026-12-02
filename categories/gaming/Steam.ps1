<#
.SYNOPSIS
Automate the installation of Steam.

.DESCRIPTION
Downloads and installs the latest available version of Steam. Designed for unattended deployments and remote management systems.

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
.\Steam.ps1

Installs the latest version of Steam using default settings.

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
# Installs Steam (latest)
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath" 
$Installer = "SteamSetup.exe"
mkdir $tp -EA SilentlyContinue
$Url1 = "https://cdn.akamai.steamstatic.com/client/installer/SteamSetup.exe"
Invoke-WebRequest -Uri $Url1 -OutFile $tp\$Installer
Start-Process $tp\$Installer -Wait -ArgumentList "/S"
Start-Sleep -Seconds 30
del $tp\$Installer


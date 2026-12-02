<#
.SYNOPSIS
Automate the installation of EA_App.

.DESCRIPTION
Downloads and installs the latest available version of EA_App. Designed for unattended deployments and remote management systems.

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
.\EA_App.ps1

Installs the latest version of EA_App using default settings.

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
# Installs EA App (latest)
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath" 
$Installer = "EAappInstaller.exe"
mkdir $tp -EA SilentlyContinue
$Url1 = "https://origin-a.akamaihd.net/EA-Desktop-Client-Download/installer-releases/EAappInstaller.exe"
Invoke-WebRequest -Uri $Url1 -OutFile $tp\$Installer
Start-Process $tp\$Installer -Wait -ArgumentList "/S"
Start-Sleep -Seconds 30
del $tp\$Installer


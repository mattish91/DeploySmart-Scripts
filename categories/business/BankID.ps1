<#
.SYNOPSIS
Automate the installation of BankID.

.DESCRIPTION
Downloads and installs the latest available version of BankID. Designed for unattended deployments and remote management systems.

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
.\BankID.ps1

Installs the latest version of BankID using default settings.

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
# Script made by Mattias Magnusson 2026-02-14
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath" 
mkdir $tp -EA SilentlyContinue
$Url = "https://install.bankid.com/api/v1/latest/win"
$Installer = "BankID_installation.exe"
Invoke-WebRequest -Uri $Url -OutFile $tp\$Installer
Start-Process -FilePath $tp\$Installer -ArgumentList "/L1053 /qn" -Wait
Start-Sleep -Seconds 10
del $tp\$Installer


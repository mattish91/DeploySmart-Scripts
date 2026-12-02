<#
.SYNOPSIS
Automate the installation of Google_Chrome.

.DESCRIPTION
Downloads and installs the latest available version of Google_Chrome. Designed for unattended deployments and remote management systems.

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
.\Google_Chrome.ps1

Installs the latest version of Google_Chrome using default settings.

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
# Script made by Mattias Magnusson 2025-05-20
$ProgressPreference = 'SilentlyContinue'
$tp = "C:\DeploySmart\TempPath"
if (-not (Test-Path $tp)) {
    New-Item -Path $tp -ItemType Directory -Force | Out-Null
}
$Url = "https://dl.google.com/dl/chrome/install/googlechromestandaloneenterprise64.msi"
$Installer = "googlechromestandaloneenterprise64.msi"
Invoke-WebRequest -Uri $Url -OutFile $tp\$Installer
Start-Process -FilePath $tp\$Installer -ArgumentList "/qn" -Wait
Start-Sleep -Seconds 10
del $tp\$Installer


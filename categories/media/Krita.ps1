<#
.SYNOPSIS
Automate the installation of Krita.

.DESCRIPTION
Downloads and installs the latest available version of Krita. Designed for unattended deployments and remote management systems.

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
.\Krita.ps1

Installs the latest version of Krita using default settings.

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
# Script made by Mattias Magnusson 2025-06-09
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath"
mkdir $tp
$htmlContent = Invoke-WebRequest -Uri "https://krita.org/en/download/"
$downloadUrl = $htmlContent.Content | Select-String -Pattern 'https://download\.kde\.org/stable/krita/.*?/krita-x64-.*?-setup\.exe' | ForEach-Object { $_.Matches.Groups[0].Value }
$installerPath = "$tp\KritaInstaller.exe"
Invoke-WebRequest -Uri $downloadUrl -OutFile $installerPath
Start-Process -FilePath $installerPath -ArgumentList "/S /AllUsers /norestart" -Wait
Start-Sleep -Seconds 10
del $installerPath


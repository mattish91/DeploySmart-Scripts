<#
.SYNOPSIS
Automate the installation of Notepad_PlusPlus.

.DESCRIPTION
Downloads and installs the latest available version of Notepad_PlusPlus. Designed for unattended deployments and remote management systems.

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
.\Notepad_PlusPlus.ps1

Installs the latest version of Notepad_PlusPlus using default settings.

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
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$baseLink = "https://notepad-plus-plus.org" + (Invoke-WebRequest -Uri "https://notepad-plus-plus.org" -UseBasicParsing | Select-Object -ExpandProperty Links | Where-Object { $_.outerHTML -like '*Current Version*' }).href
$dlLink = (Invoke-WebRequest -Uri $baseLink -UseBasicParsing | Select-Object -ExpandProperty Links | Where-Object {$_.href -like "*npp.*.Installer.x64.exe"}).href | Select-Object -First 1
$file = $dlLink -Split "/" | Select-Object -Last 1
$InstallerPath = "C:\DeploySmart\TempPath\$file"
(New-Object System.Net.WebClient).DownloadFile($dlLink, $InstallerPath)
Start-Process $InstallerPath -Wait -ArgumentList "/S" -Verb RunAs
Remove-Item $InstallerPath


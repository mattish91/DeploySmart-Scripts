<#
.SYNOPSIS
Automate the installation of Google_Drive.

.DESCRIPTION
Downloads and installs the latest available version of Google_Drive. Designed for unattended deployments and remote management systems.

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
.\Google_Drive.ps1

Installs the latest version of Google_Drive using default settings.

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
# Script made by Mattias Magnusson 2026-02-12
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tp = "C:\DeploySmart\TempPath"
if (-not (Test-Path $tp)) {
    New-Item -Path $tp -ItemType Directory -Force | Out-Null
}
$file = "GoogleDriveSetup.exe"
$dlLink = "https://dl.google.com/drive-file-stream/$file"
$InstallerPath = Join-Path $tp $file
(New-Object System.Net.WebClient).DownloadFile($dlLink, $InstallerPath)
Start-Process $InstallerPath -Wait -ArgumentList "--silent" -Verb RunAs
Start-Process taskkill.exe -Wait -ArgumentList "/F /IM GoogleDriveFS.exe"
Remove-Item $InstallerPath


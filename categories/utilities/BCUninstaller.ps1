<#
.SYNOPSIS
Automate the installation of BCUninstaller.

.DESCRIPTION
Downloads and installs the latest available version of BCUninstaller. Designed for unattended deployments and remote management systems.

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
.\BCUninstaller.ps1

Installs the latest version of BCUninstaller using default settings.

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
$tp = "C:\DeploySmart\TempPath"
if (-not (Test-Path $tp)) {
    New-Item -Path $tp -ItemType Directory -Force | Out-Null
}
$owner = "Klocman"
$repo = "Bulk-Crap-Uninstaller"
$latestRelease = Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases/latest"
$asset = $latestRelease.assets | Where-Object { $_.name -like "BCUninstaller_*_setup.exe" } | Select-Object -First 1
$assetUrl = $asset.browser_download_url
$installerPath = "$tp\$($asset.name)"
Invoke-WebRequest -Uri $assetUrl -OutFile $installerPath
Start-Process -FilePath $installerPath -ArgumentList "/silent /suppressmsgboxes /norestart" -Wait
Start-Sleep -Seconds 10
del $installerPath


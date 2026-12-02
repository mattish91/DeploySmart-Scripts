<#
.SYNOPSIS
Automate the installation of OpenShot.

.DESCRIPTION
Downloads and installs the latest available version of OpenShot. Designed for unattended deployments and remote management systems.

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
.\OpenShot.ps1

Installs the latest version of OpenShot using default settings.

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
mkdir $tp -ErrorAction SilentlyContinue
$owner = "OpenShot"
$repo = "openshot-qt"
$latestRelease = Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$repo/releases/latest"
$asset = $latestRelease.assets | Where-Object { $_.name -like "*x86_64.exe" } | Select-Object -First 1
$assetUrl = $asset.browser_download_url
$installerPath = "$tp\$($asset.name)"
Invoke-WebRequest -Uri $assetUrl -OutFile $installerPath
Start-Process -FilePath $installerPath -ArgumentList "/verysilent /suppressmsgboxes /norestart /restartapplications /allusers" -Wait
Start-Sleep -Seconds 10
Remove-Item $installerPath -Force


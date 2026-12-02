<#
.SYNOPSIS
Automate the installation of Microsoft_Office_PP_2024_LTSC.

.DESCRIPTION
Downloads and installs the latest available version of Microsoft_Office_PP_2024_LTSC. Designed for unattended deployments and remote management systems.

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
.\Microsoft_Office_PP_2024_LTSC.ps1

Installs the latest version of Microsoft_Office_PP_2024_LTSC using default settings.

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
$tp ="C:\DeploySmart\TempPath"
Invoke-WebRequest -Uri "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=O365ProPlusRetail&language=en-us&platform=def&version=O16GA&source=MktDownloadForWinPage" -OutFile $tp\OfficeSetup.exe
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/mattish91/DeploySmart-Scripts/main/categories/office/assets/O24LTSC-configuration.xml" -OutFile "$tp\O24LTSC-configuration.xml"
Start-Process -FilePath "$tp\OfficeSetup.exe" -ArgumentList "/configure `"$tp\O24LTSC-configuration.xml`"" -Wait
Start-Sleep -s 10
Remove-Item -LiteralPath "$tp\OfficeSetup.exe", "$tp\O24LTSC-configuration.xml" -Force


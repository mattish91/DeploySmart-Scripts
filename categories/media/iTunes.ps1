<#
.SYNOPSIS
Automate the installation of iTunes.

.DESCRIPTION
Downloads and installs the latest available version of iTunes. Designed for unattended deployments and remote management systems.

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
.\iTunes.ps1

Installs the latest version of iTunes using default settings.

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
$redirectLink = "https://www.apple.com/itunes/download/win64"
$request = [System.Net.WebRequest]::Create($redirectLink)
$request.AllowAutoRedirect=$false
$response=$request.GetResponse()
$dlLink = $response.GetResponseHeader("Location")
$file = "iTunes64Setup.exe"
$tp = "C:\DeploySmart\TempPath"
$InstallerPath = Join-Path $tp $file
(New-Object System.Net.WebClient).DownloadFile($dlLink, $InstallerPath)
# First extract the files we need:
Start-Process $InstallerPath -Wait -ArgumentList "/extract $tp" -Verb RunAs
# Run the remaining setup files for iTunes:
Start-Process msiexec.exe -Wait -ArgumentList "/i $tp\AppleMobileDeviceSupport64.msi /qn"
Start-Process msiexec.exe -Wait -ArgumentList "/i $tp\iTunes64.msi REBOOT=ReallySuppress /qn"
Remove-Item -Path "$tp\AppleMobileDeviceSupport64.msi"
Remove-Item -Path "$tp\AppleSoftwareUpdate.msi"
Remove-Item -Path "$tp\Bonjour64.msi"
Remove-Item -Path "$tp\iTunes64.msi"
Remove-Item -Path "$tp\$file"
Remove-Item -Path "$tp\SetupAdmin.exe"


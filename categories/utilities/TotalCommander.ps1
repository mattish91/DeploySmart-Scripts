<#
.SYNOPSIS
Automate the installation of TotalCommander.

.DESCRIPTION
Downloads and installs the latest available version of TotalCommander. Designed for unattended deployments and remote management systems.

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
.\TotalCommander.ps1

Installs the latest version of TotalCommander using default settings.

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
<#
DEPLOYSMART

Name=Total Commander
Description=Downloads and installs the latest available version of Total Commander silently.
Author=Mattias Magnusson
Version=1.0.0

Created=2025-08-22
Modified=2026-11-16

Category=Utilities

Tags=File Manager,Explorer Replacement,Productivity

Publisher=C. Ghisler & Co.
Website=https://www.ghisler.com

RequiresAdmin=true
RequiresInternet=true

License=Commercial

END DEPLOYSMART
#>
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$installerUrl = "https://totalcommander.ch/115801/tcmd115801x64.exe"
$installerPath = "C:\DeploySmart\TempPath\tcmd115801x64.exe"
Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath -UseBasicParsing
Start-Process -FilePath $installerPath -ArgumentList "/AHN*" -Wait -NoNewWindow
Remove-Item -Path $installerPath -Force


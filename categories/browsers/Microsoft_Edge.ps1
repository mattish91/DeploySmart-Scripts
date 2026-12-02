<#
.SYNOPSIS
Automate the installation of Microsoft_Edge.

.DESCRIPTION
Downloads and installs the latest available version of Microsoft_Edge. Designed for unattended deployments and remote management systems.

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
.\Microsoft_Edge.ps1

Installs the latest version of Microsoft_Edge using default settings.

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
    New-Item -ItemType Directory -Path $tp | Out-Null
}
Invoke-WebRequest -Uri "https://go.microsoft.com/fwlink/?linkid=2093437" -OutFile "$tp\MicrosoftEdgeEnterpriseX64.msi"
$file = "MicrosoftEdgeEnterpriseX64.msi"
$InstallerPath = Join-Path $tp $file
Start-Process msiexec.exe -Wait -ArgumentList "/i `"$InstallerPath`" /qn" -Verb RunAs
Remove-Item $InstallerPath


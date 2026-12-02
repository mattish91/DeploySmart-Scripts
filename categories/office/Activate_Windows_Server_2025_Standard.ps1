<#
.SYNOPSIS
Automate the installation of Activate_Windows_Server_2025_Standard.

.DESCRIPTION
Downloads and installs the latest available version of Activate_Windows_Server_2025_Standard. Designed for unattended deployments and remote management systems.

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
.\Activate_Windows_Server_2025_Standard.ps1

Installs the latest version of Activate_Windows_Server_2025_Standard using default settings.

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
# Activates Windows Server 2025 Standard through your authorized KMS host.
#
# .DESCRIPTION
# Before use, edit $KmsServer below in DeploySmart under Custom Scripts and
# replace the placeholder with your organization's authorized KMS host. If you
# do not use KMS activation, remove this script from your custom scripts.
# Script made by Mattias Magnusson 2025-09-10
$KmsServer = 'REPLACE_WITH_YOUR_AUTHORIZED_KMS_SERVER'

if ($KmsServer -eq 'REPLACE_WITH_YOUR_AUTHORIZED_KMS_SERVER') {
    throw 'Edit $KmsServer in DeploySmart under Custom Scripts and set your authorized KMS host before running this activation script.'
}

$slmgr = Join-Path $env:WINDIR 'System32\slmgr.vbs'
cscript.exe /nologo $slmgr /ipk TVRH6-WHNXV-R9WG3-9XRFY-MY832
if ($LASTEXITCODE -ne 0) { throw 'Unable to install the Windows Server KMS client key.' }
cscript.exe /nologo $slmgr /skms:$KmsServer
if ($LASTEXITCODE -ne 0) { throw 'Unable to set the Windows KMS host.' }
cscript.exe /nologo $slmgr /ato
if ($LASTEXITCODE -ne 0) { throw 'Windows Server activation failed.' }


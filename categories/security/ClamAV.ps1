<#
.SYNOPSIS
Automate the installation of ClamAV.

.DESCRIPTION
Downloads and installs the latest available version of ClamAV. Designed for unattended deployments and remote management systems.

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
.\ClamAV.ps1

Installs the latest version of ClamAV using default settings.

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
# Script made by Mattias Magnusson 2025-08-26
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
# Set working directory
$ClamAVDir = "C:\ClamAV\"
$ClamAVDirtwo = "C:\ClamAV\clamav-1.4.3.win.x64"
$LogFile = "$ClamAVDir\scan-log.txt"

# Create directory if it doesn't exist
if (!(Test-Path $ClamAVDir)) {
    New-Item -ItemType Directory -Path $ClamAVDir
}

# Download ClamAV for Windows
$InstallerUrl = "https://www.clamav.net/downloads/production/clamav-1.4.3.win.x64.zip"
$ZipPath = "$ClamAVDir\clamav.zip"

Invoke-WebRequest -Uri $InstallerUrl -OutFile $ZipPath

# Extract the zip file
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::ExtractToDirectory($ZipPath, $ClamAVDir)

# Configure ClamAV
#Copy-Item "$ClamAVDir\conf_examples\freshclam.conf.sample" "$ClamAVDir\freshclam.conf"
$FreshClamConfigUrl = "https://raw.githubusercontent.com/mattish91/DeploySmart-Scripts/main/categories/security/assets/freshclam.conf"
Invoke-WebRequest -Uri $FreshClamConfigUrl -OutFile "$ClamAVDirtwo\freshclam.conf"
#mkdir "C:\Program Files\ClamAV\"

# Update virus definitions
Start-Process -FilePath "$ClamAVDirtwo\freshclam.exe" -Wait

# Run full system scan
Start-Process -FilePath "$ClamAVDirtwo\clamscan.exe" -ArgumentList "--recursive --infected C:\", "--log=$LogFile" -Wait


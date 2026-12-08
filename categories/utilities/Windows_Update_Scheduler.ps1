<#
.SYNOPSIS
Schedules a background, self-cleaning Windows Update task for DeploySmart.

.DESCRIPTION
Downloads the main Windows_Update.ps1 script from the DeploySmart-Scripts repository,
registers a one-time SYSTEM scheduled task to execute it silently in the background,
and automatically removes both the scheduled task and script files upon completion.

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : 2026-12-08
Modified    : 2026-12-08
Version     : 1.0.0
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later
- Administrator privileges
- Internet connection

.EXAMPLE
.\Windows_Update_Scheduler.ps1

Downloads Windows_Update.ps1 and schedules a one-time background execution in 2 minutes.

.OUTPUTS
None

.EXITCODES
0 = Success (Task Scheduled)
1 = General Error
2 = Download Failed
3 = Task Registration Failed

.CHANGELOG
1.0.0
- Initial release
#>

param(
    [int]$DelayMinutes = 2,
    [string]$ScriptUrl = "https://raw.githubusercontent.com/mattish91/DeploySmart-Scripts/refs/heads/main/categories/utilities/Windows_Update.ps1"
)

$ErrorActionPreference = "Stop"

$baseDir       = "C:\DeploySmart"
$scriptsDir    = "$baseDir\scripts"
$logsDir       = "$baseDir\logs"
$targetScript  = "$scriptsDir\Windows_Update.ps1"
$wrapperScript = "$scriptsDir\Run_And_Cleanup_WU.ps1"
$taskName      = "DeploySmart-WindowsUpdate"
$logPath       = "$logsDir\WindowsUpdate_Scheduler.log"

function Write-Log {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "$timestamp - $Message"
    if (Test-Path $logsDir) {
        $entry | Out-File -FilePath $logPath -Append -Encoding UTF8
    }
    Write-Output $entry
}

try {
    # Ensure required directories exist
    foreach ($dir in @($baseDir, $scriptsDir, $logsDir)) {
        if (-not (Test-Path $dir)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
        }
    }

    Write-Log "Starting Windows Update Scheduler setup..."

    # Force TLS 1.2 for GitHub download compatibility
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    # Step 1: Download the main Windows_Update.ps1 script
    Write-Log "Downloading Windows_Update.ps1 from repository..."
    try {
        Invoke-WebRequest -Uri $ScriptUrl -OutFile $targetScript -UseBasicParsing
        if (-not (Test-Path $targetScript) -or (Get-Item $targetScript).Length -eq 0) {
            throw "Downloaded file is missing or empty."
        }
        Write-Log "Successfully saved Windows_Update.ps1 to $targetScript"
    } catch {
        Write-Log "ERROR: Failed to download Windows_Update.ps1 - $($_.Exception.Message)"
        exit 2
    }

    # Step 2: Create a self-destructing runner script that executes Windows_Update.ps1 and cleans up
    Write-Log "Generating self-cleaning runner script at $wrapperScript..."
    $runnerContent = @"
`$ErrorActionPreference = 'SilentlyContinue'
`$taskName      = '$taskName'
`$targetScript  = '$targetScript'
`$wrapperScript = '$wrapperScript'

try {
    if (Test-Path `$targetScript) {
        & powershell.exe -NoProfile -ExecutionPolicy Bypass -File "`$targetScript"
    }
} finally {
    # Remove scheduled task and clean up script files (logs are preserved)
    Unregister-ScheduledTask -TaskName `$taskName -Confirm:`$false -ErrorAction SilentlyContinue
    if (Test-Path `$targetScript) {
        Remove-Item -Path `$targetScript -Force -ErrorAction SilentlyContinue
    }
    if (Test-Path `$wrapperScript) {
        Remove-Item -Path `$wrapperScript -Force -ErrorAction SilentlyContinue
    }
}
"@
    $runnerContent | Out-File -FilePath $wrapperScript -Encoding UTF8 -Force

    # Step 3: Register the one-time SYSTEM Scheduled Task at next boot
    Write-Log "Registering scheduled task '$taskName' to run at next startup (Delay: $DelayMinutes minute(s))..."
    try {
        $action    = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$wrapperScript`""
        $trigger   = New-ScheduledTaskTrigger -AtStartup
        $trigger.Delay = "PT${DelayMinutes}M"

        $principal = New-ScheduledTaskPrincipal -UserId "NT AUTHORITY\SYSTEM" -LogonType ServiceAccount -RunLevel Highest
        $settings  = New-ScheduledTaskSettingsSet `
            -AllowStartIfOnBatteries `
            -DontStopIfGoingOnBatteries `
            -StartWhenAvailable `
            -ExecutionTimeLimit (New-TimeSpan -Hours 4)

        Register-ScheduledTask `
            -TaskName $taskName `
            -Action $action `
            -Trigger $trigger `
            -Principal $principal `
            -Settings $settings `
            -Description "DeploySmart one-time background Windows Update task at startup (auto-removes after completion)." `
            -Force | Out-Null

        Write-Log "Scheduled task '$taskName' successfully registered for next startup (+$DelayMinutes min delay)."
    } catch {
        Write-Log "ERROR: Failed to register scheduled task - $($_.Exception.Message)"
        exit 3
    }

    Write-Log "Setup complete. Exiting with code 0."
    exit 0

} catch {
    Write-Log "FATAL ERROR: $($_.Exception.Message)"
    exit 1
}
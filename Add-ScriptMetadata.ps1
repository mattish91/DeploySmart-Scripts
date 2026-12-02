<#
.SYNOPSIS
Add standardized metadata headers to all PowerShell scripts in the categories directory.

.DESCRIPTION
This script scans all .ps1 files in the categories directory and adds standardized
comment-based help metadata if not already present. It preserves existing code while
adding proper .SYNOPSIS, .DESCRIPTION, .NOTES, .REQUIREMENTS, .EXAMPLE, .OUTPUTS,
.EXITCODES, and .CHANGELOG sections.

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : 2026-12-02
Modified    : 2026-12-02
Version     : 1.0.0
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later

.EXAMPLE
.\Add-ScriptMetadata.ps1

Processes all .ps1 files in categories subdirectories.

.EXAMPLE
.\Add-ScriptMetadata.ps1 -WhatIf

Shows what would be changed without making modifications.

.OUTPUTS
None

.EXITCODES
0 = Success
1 = General Error
#>

[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter()]
    [string]$RootPath = "J:\dev\DeploySmart-Scripts\categories",
    
    [Parameter()]
    [switch]$Force
)

# Metadata template
$metadataTemplate = @'
<#
.SYNOPSIS
{0}

.DESCRIPTION
{1}

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : {2}
Modified    : {3}
Version     : {4}
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later
- Administrator privileges
- Internet connection

.EXAMPLE
.\{5}

{6}

.OUTPUTS
None

.EXITCODES
0 = Success
1 = General Error
2 = Download Failed
3 = Installation Failed

.CHANGELOG

{4}
- Initial release
#>
'@

# Function to extract basic info from existing script
function Get-ScriptInfo {
    param([string]$FilePath)
    
    $content = Get-Content $FilePath -Raw
    $fileName = [IO.Path]::GetFileNameWithoutExtension($FilePath)
    $category = Split-Path (Split-Path $FilePath -Parent) -Leaf
    
    # Try to extract existing synopsis/description from first comment line
    $synopsis = ""
    $description = ""
    $created = (Get-Item $FilePath).CreationTime.ToString('yyyy-MM-dd')
    $modified = (Get-Item $FilePath).LastWriteTime.ToString('yyyy-MM-dd')
    $version = "1.0.0"
    
    # Look for existing comment-based help
    if ($content -match '<#\s*(.+?)\s*#>') {
        $help = $matches[1]
        if ($help -match '\.SYNOPSIS\s*(.+?)(?:\n\.\w+|$)') {
            $synopsis = $matches[1].Trim()
        }
        if ($help -match '\.DESCRIPTION\s*(.+?)(?:\n\.\w+|$)') {
            $description = $matches[1].Trim()
        }
        if ($help -match '\.NOTES.*?Created\s*:\s*(\S+)') {
            $created = $matches[1].Trim()
        }
        if ($help -match '\.NOTES.*?Modified\s*:\s*(\S+)') {
            $modified = $matches[1].Trim()
        }
        if ($help -match '\.NOTES.*?Version\s*:\s*(\S+)') {
            $version = $matches[1].Trim()
        }
    }
    # Fallback: look for simple comment line
    elseif ($content -match '^#\s*(.+)$') {
        $synopsis = $matches[1].Trim()
    }
    
    # Generate defaults if not found
    if (-not $synopsis) {
        $synopsis = "Automate the installation of $fileName."
    }
    if (-not $description) {
        $description = "Downloads and installs the latest available version of $fileName. Designed for unattended deployments and remote management systems."
    }
    
    $example = "Installs the latest version of $fileName using default settings."
    
    return @{
        FileName = $fileName
        Category = $category
        Synopsis = $synopsis
        Description = $description
        Created = $created
        Modified = $modified
        Version = $version
        Example = $example
    }
}

# Function to check if script already has proper metadata
function Has-Metadata {
    param([string]$Content)
    return $Content -match '^\s*<#\s*\.SYNOPSIS'
}

# Main processing
$files = Get-ChildItem -Path $RootPath -Recurse -Filter "*.ps1" -File
$processed = 0
$skipped = 0

foreach ($file in $files) {
    $info = Get-ScriptInfo $file.FullName
    $content = Get-Content $file.FullName -Raw
    
    if (Has-Metadata $content -and -not $Force) {
        Write-Host "Skipping (already has metadata): $($file.Name)" -ForegroundColor Yellow
        $skipped++
        continue
    }
    
    # Remove existing simple comment header if present
    if ($content -match '^#\s*.+?\n') {
        $content = $content -replace '^#\s*.+?\n', ''
    }
    
    # Build new metadata header
    $metadata = [string]::Format($metadataTemplate,
        $info.Synopsis,
        $info.Description,
        $info.Created,
        $info.Modified,
        $info.Version,
        $info.FileName + ".ps1",
        $info.Example
    )
    
    $newContent = $metadata + "`n" + $content.TrimStart()
    
    if ($PSCmdlet.ShouldProcess($file.FullName, "Add metadata header")) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "Updated: $($file.Name)" -ForegroundColor Green
        $processed++
    }
}

Write-Host "`nSummary:" -ForegroundColor Cyan
Write-Host "  Processed: $processed"
Write-Host "  Skipped:   $skipped"
Write-Host "  Total:     $($files.Count)"
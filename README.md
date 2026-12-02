# $$\textsf{\color{#6EE7B7}Deploy\textsf{\color{white}Smart Scripts}}$$

## Relationship to DeploySmart

This repository contains the public PowerShell application library used by DeploySmart.

The DeploySmart platform itself is developed separately and is not included in this repository.

DeploySmart-Scripts may be freely reused under the terms of the MIT License.

---

### Official DeploySmart Application Library

DeploySmart Scripts is the official PowerShell application library for DeploySmart.

The repository contains deployment-ready PowerShell scripts that can be imported into DeploySmart to automate application installation, configuration, and post-deployment tasks.

Applications are organized by category and designed to be reviewed, imported, customized, and deployed according to each organization's requirements.

---

## Features

- Application deployment scripts
- PowerShell automation tasks
- Business software installers
- Browser installers
- Media applications
- Security tools
- Office deployments
- Utility and productivity software
- Optional deployment assets and configuration files

---

## Default Library Source

```text
mattish91/DeploySmart-Scripts
```

This repository can be used as a default script source for DeploySmart deployments.

---

## Repository Structure

```text
categories/
│
├─ browsers/
├─ business/
├─ development/
├─ gaming/
├─ media/
├─ meeting/
├─ office/
│   └─ assets/
├─ security/
│   └─ assets/
└─ utilities/

template/
└─ script-template.ps1
```

### Category Overview

| Category | Description |
|-----------|------------|
| browsers | Web browsers and related tools |
| business | Identity, collaboration and business applications |
| development | Development tools and IDEs |
| gaming | Gaming platforms and applications |
| media | Media playback and creative applications |
| meeting | Meeting and communication applications |
| office | Microsoft Office deployment and productivity tools |
| security | Security, antivirus and compliance tools |
| utilities | General productivity and system utilities |

---

## Automatic Application Discovery

DeploySmart automatically discovers applications based on their filename and category location.

Example:

```text
categories/browsers/Firefox.ps1
```

Appears as:

```text
Firefox
```

Example:

```text
categories/office/Microsoft_Office_365.ps1
```

Appears as:

```text
Microsoft_Office_365
```

No central catalog file is required.

Application names, categories and script locations are determined directly from the repository structure.

---

## Script Metadata Standard

All scripts in this repository should include standardized PowerShell comment-based help metadata at the top of each file. This enables DeploySmart to display rich information in the script marketplace.

### Required Metadata Fields

| Field | Description | Example |
|-------|-------------|---------|
| `.SYNOPSIS` | Brief one-line description | `Automate the installation of Mozilla Firefox.` |
| `.DESCRIPTION` | Detailed description of functionality | `Downloads and installs the latest available version of Mozilla Firefox. Designed for unattended deployments and remote management systems.` |
| `.NOTES` | Author, project, dates, version, license | See template below |
| `.REQUIREMENTS` | Prerequisites for running the script | `- PowerShell 5.1 or later`<br>`- Administrator privileges`<br>`- Internet connection` |
| `.EXAMPLE` | Usage example with description | `.\Firefox.ps1`<br>`Installs the latest version of Firefox using default settings.` |
| `.OUTPUTS` | What the script outputs | `None` |
| `.EXITCODES` | Standardized exit codes | `0 = Success`<br>`1 = General Error`<br>`2 = Download Failed`<br>`3 = Installation Failed` |
| `.CHANGELOG` | Version history | `1.0.0`<br>`- Initial release` |

### Complete Metadata Template

```powershell
<#
.SYNOPSIS
Brief one-line description of the script.

.DESCRIPTION
Detailed description of what this script does, how it works, and any important notes.

.NOTES
Author      : Mattias Magnusson
Project     : DeploySmart
Created     : YYYY-MM-DD
Modified    : YYYY-MM-DD
Version     : 1.0.0
License     : MIT

.REQUIREMENTS
- PowerShell 5.1 or later
- Administrator privileges
- Internet connection

.EXAMPLE
.\ScriptName.ps1

Description of what this example does.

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
```

A ready-to-use template is available at: `template/script-template.ps1`

### Automatic Metadata Addition

To add metadata to existing scripts, use the provided utility:

```powershell
.\Add-ScriptMetadata.ps1
```

This script will:
- Scan all `.ps1` files in `categories/`
- Add standardized metadata headers where missing
- Preserve existing code and any existing metadata
- Use file creation/modification dates for Created/Modified fields

Use `-WhatIf` to preview changes:
```powershell
.\Add-ScriptMetadata.ps1 -WhatIf
```

Use `-Force` to update scripts that already have metadata:
```powershell
.\Add-ScriptMetadata.ps1 -Force
```

---

## Optional Metadata Files

Additional application information may be provided through optional metadata files.

Example:

```text
Firefox.ps1
Firefox.meta.json
```

Metadata files may contain:

- Friendly display names
- Versions
- Categories
- Tags
- Descriptions
- Requirements
- License information

Scripts remain discoverable even if metadata files are not present.

---

## Support Files

Some applications require additional configuration files or supporting assets.

Store these assets within the relevant category:

```text
categories/security/
├─ ClamAV.ps1
└─ assets/
   └─ freshclam.conf
```

Support files should:

- Be stored close to the script that requires them
- Use publicly accessible download locations when appropriate
- Avoid hard-coded credentials
- Avoid customer-specific configuration
- Avoid proprietary internal resources

---

## Adding New Applications

### 1. Select a Category

Choose an existing category or add a new one.

---

## Support DeploySmart

DeploySmart is an independent open-source project developed and maintained by Mattias Magnusson.

If DeploySmart has helped save time, streamline deployments, automate workflows, or simplify device provisioning, please consider supporting continued development.

Your support helps fund:

- Infrastructure and hosting
- Testing environments
- Development hardware
- Software licensing
- Documentation and support resources
- New features and integrations

Every contribution, regardless of size, helps keep the project active and evolving.

❤️ Support DeploySmart:
https://www.paypal.com/donate/?hosted_button_id=3AHV7NHQWMJSC

Thank you for supporting independent open-source development.
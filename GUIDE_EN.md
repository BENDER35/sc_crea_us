# Didactic Guide: Creating Users on Windows and Linux

## Introduction

This document explains how to use the scripts included in this repository to create users on Windows and Linux systems.

## Available Scripts

### `create_user.sh`

Bash script that detects the operating system and creates the corresponding user.

- **Linux:** Runs `useradd -m -s /bin/bash <username>`.
- **Windows (WSL):** Runs `net user <username> /add` or invokes `New-LocalUser` via PowerShell.

Usage:

```bash
chmod +x create_user.sh
./create_user.sh Username
```

### `create_user.ps1`

PowerShell script that also detects the OS.

- **Windows:** Uses `New-LocalUser -Name <username>`.
- **Linux (PowerShell Core):** Executes `useradd` via `bash -c`.

Usage:

```powershell
.\create_user.ps1 -Username Username
```

## Precautions

- Run the scripts with administrator privileges on Windows.
- On Linux, the script creates the home directory with `-m`.

## Contact

For questions, consult the repository or open an issue.
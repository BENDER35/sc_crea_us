# Script para crear usuarios en Windows y Linux (PowerShell Core)
# Este script detecta el SO y ejecuta la comandos adecuados.

param(
    [string]$Username
)

if ($PSVersionTable.OS -eq 'Windows NT') {
    # Windows
    if ([string]::IsNullOrEmpty($Username)) {
        Write-Host "Uso: .\create_user.ps1 -Username NombreUsuario"
        exit 1
    }
    Write-Host "Creando usuario en Windows: $Username"
    try {
        New-LocalUser -Name $Username
        Write-Host "Usuario $Username creado correctamente en Windows."
    } catch {
        Write-Error "Error al crear el usuario: $_"
    }
} else {
    # Linux (PowerShell Core en Linux)
    if ([string]::IsNullOrEmpty($Username)) {
        Write-Host "Uso: .\create_user.ps1 -Username NombreUsuario"
        exit 1
    }
    Write-Host "Creando usuario en Linux: $Username"
    try {
        # Usar useradd mediante el comando bash
        bash -c "useradd -m -s /bin/bash $Username"
        Write-Host "Usuario $Username creado correctamente en Linux."
    } catch {
        Write-Error "Error al crear el usuario: $_"
    }
}
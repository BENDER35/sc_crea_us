# Guía Didáctica: Creación de Usuarios en Windows y Linux

## Introducción

Esta guía explica cómo utilizar los scripts incluidos en este repositorio pa crear usuarios n los sistem operativos Windows y Linux.

## Scripts disponibles

### `create_user.sh`

Script en Bash que detecta el sistema operativo y crea el usuario correspondiente.

- **Linux:** Ejecuta `useradd -m -s /bin/bash <usuario>`.
- **Windows (WSL):** Ejecuta `net user <usuario> /add` o `New-LocalUser` a través de PowerShell.

Uso:

```bash
chmod +x create_user.sh
./create_user.sh NombreUsuario
```

### `create_user.ps1`

Script en PowerShell que tamén detecta el SO.

- **Windows:** Usa `New-LocalUser -Name <usuario>`.
- **Linux (PowerShell Core):** Ejecuta `useradd` mediante `bash -c`.

Uso:

```powershell
.\create_user.ps1 -Username NombreUsuario
```

## Precaucions

- Ejecutar los scripts con privilexos d'administrador en Windows.
- En Linux, el script crea el directoriu home cola opción `-m`.

## Contactu

Pa dudas, consultar el repositori o abrir un issue.
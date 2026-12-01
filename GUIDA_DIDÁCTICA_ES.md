# Guía Didáctica: Creación de Usuarios en Windows y Linux

## Introducción

Este documento explica cómo utilizar los scripts incluidos en este repositorio para crear usuarios en los sistemas operativos Windows y Linux.

## Scripts disponibles

### `create_user.sh`

Script en Bash que detecta el sistema operativo y crea el usuario correspondiente.

- **Linux:** Ejecuta `useradd -m -s /bin/bash <usuario>`.
- **Windows (WSL):** Ejecuta `net user <usuario> /add` o `New-LocalUser` mediante PowerShell.

Uso:

```bash
chmod +x create_user.sh
./create_user.sh NombreUsuario
```

### `create_user.ps1`

Script en PowerShell que también detecta el SO.

- **Windows:** Usa `New-LocalUser -Name <usuario>`.
- **Linux (PowerShell Core):** Ejecuta `useradd` mediante `bash -c`.

Uso:

```powershell
.\create_user.ps1 -Username NombreUsuario
```

## Precauciones

- Ejecutar los scripts con privilegios de administrador en Windows.
- En Linux, el script crea el directorio home con `-m`.

## Contacto

Para dudas, consultar el repositorio o abrir un issue.
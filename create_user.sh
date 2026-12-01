#!/bin/bash
# Script para crear usuarios en Linux y Windows (compatible con WSL/PowerShell)
# Soporta ambos sistemas operativos.

set -e

# Detectar el sistema operativo
UNAME=$(uname -s)

if [ "$UNAME" = "Linux" ]; then
    # Modo Linux: usar useradd
    if [ -z "$1" ]; then
        echo "Uso: $0 <nombre_usuario>"
        exit 1
    fi
    USERNAME="$1"
    echo "Creando usuario en Linux: $USERNAME"
    useradd -m -s /bin/bash "$USERNAME"
    echo "Usuario $USERNAME creado correctamente en Linux."
elif [ "$UNAME" = "MINGW64_NT" ] || [ "$UNAME" = "MSYS_NT" ] || [ "$UNAME" = "CYGWIN_NT" ]; then
    # Modo Windows (WSL con Git Bash o Cygwin)
    if [ -z "$1" ]; then
        echo "Uso: $0 <nombre_usuario>"
        exit 1
    fi
    USERNAME="$1"
    echo "Creando usuario en Windows: $USERNAME"
    # Usar net user (requiere privilegios de administrador)
    cmd //c "net user $USERNAME /add" 2>/dev/null || powershell -Command "New-LocalUser -Name '$USERNAME'"
    echo "Usuario $USERNAME creado correctamente en Windows."
else
    echo "Sistema operativo no soportado automáticamente."
    echo "Para Windows, ejecuta el script create_user.ps1 en PowerShell."
fi
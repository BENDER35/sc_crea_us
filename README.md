# Mirror Status
- GitHub: https://github.com/BENDER35/sc_crea_us
- GitLab: https://gitlab.com/BENDER_5000/sc_crea_us

This project is mirrored between GitHub and GitLab for backup and accessibility.


Este repositorio contiene scripts y guías para la creación de usuarios en sistemas operativos Windows y Linux.

## Contenido

- `create_user.sh` - Script Bash para crear usuarios en Linux y Windows (WSL).
- `create_user.ps1` - Script PowerShell para crear usuarios en Windows y Linux.
- `README.md` - Esta guía en inglés.
- `GUIDA_DIDÁCTICA_ES.md` - Guía didáctica en español.
- `GUIDE_EN.md` - Didactic guide in English.
- `GUIDE_BABLE.md` - Guía didáctica en bable (asturiano).

## Uso

### Script Bash

```bash
chmod +x create_user.sh
./create_user.sh NombreUsuario
```

### Script PowerShell

```powershell
.\create_user.ps1 -Username NombreUsuario
```

## Licencias

Consulte el archivo LICENSE para más detalles.


## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`create_user.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/sc-crea-us.cmd` / `windows/sc-crea-us.ps1`, o el proyecto .NET: `WindowsUserCreator/WindowsUserCreator.csproj` | `powershell -ExecutionPolicy Bypass -File windows\sc-crea-us.ps1 --list` · `windows\sc-crea-us.cmd` |
| Android (APK) | `android/sc-crea-us.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/sc-crea-us.sh` | `bash termux/sc-crea-us.sh --install` · `bash termux/sc-crea-us.sh --list` · `bash termux/sc-crea-us.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/sc_crea_us · GitLab: https://gitlab.com/BENDER_5000/sc_crea_us
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->

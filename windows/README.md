# Windows — sc crea us

Versión Windows de este repo.

- Proyecto .NET (Windows): `WindowsUserCreator/WindowsUserCreator.csproj`
- Lanzador/es en raíz: `create_user.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\sc-crea-us.ps1 --list
 windows\sc-crea-us.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).

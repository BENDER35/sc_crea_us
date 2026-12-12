@echo off
rem Lanzador Windows para sc crea us (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0sc-crea-us.ps1" %*
exit /b %ERRORLEVEL%

@echo off
setlocal
rem Installe le module pour tous les utilisateurs (droits administrateur requis).
net session >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
set "DEST=%ProgramFiles%\WindowsPowerShell\Modules\RandomPasswordModule"
if not exist "%DEST%" mkdir "%DEST%"
copy /y "%~dp0RandomPasswordModule.psm1" "%DEST%" >nul || goto erreur
copy /y "%~dp0RandomPasswordModule.psd1" "%DEST%" >nul || goto erreur
powershell -NoProfile -Command "if ((Get-ExecutionPolicy) -in 'Restricted','AllSigned','Undefined') { Set-ExecutionPolicy RemoteSigned -Scope LocalMachine -Force }"
echo Module installe. Dans une nouvelle fenetre PowerShell : New-RandomPassword
pause
exit /b 0
:erreur
echo Echec de la copie vers "%DEST%".
pause
exit /b 1

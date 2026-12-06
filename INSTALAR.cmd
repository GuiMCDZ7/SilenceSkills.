@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not exist "%~dp0INSTALAR.ps1" goto :missing
if not exist "%~dp0package-manifest.json" goto :missing
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0INSTALAR.ps1" %*
set "RESULT=%ERRORLEVEL%"
echo.
if "%RESULT%"=="0" echo Concluido. Abra uma nova sessao local Code.
if "%RESULT%"=="2" echo Arquivos personalizados preservados. Revise os conflitos exibidos.
if "%RESULT%"=="1" echo Falha. Leia a mensagem acima e o relatorio, se criado.
if not defined DEV_PROFILES_NO_PAUSE pause
exit /b %RESULT%
:missing
echo Extraia o ZIP inteiro antes de executar.
if not defined DEV_PROFILES_NO_PAUSE pause
exit /b 1

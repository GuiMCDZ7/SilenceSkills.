@echo off
setlocal EnableExtensions DisableDelayedExpansion
call "%~dp0INSTALAR.cmd" -DryRun %*
exit /b %ERRORLEVEL%

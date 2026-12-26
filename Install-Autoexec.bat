@echo off
chcp 65001 >nul
title CS2 Competitive Autoexec Installer
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-Autoexec.ps1" %*
echo.
pause

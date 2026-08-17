@echo off
setlocal
cd /d "%~dp0"

:: Microsoft Store installs under WindowsApps and needs elevation to write.
net session >nul 2>&1
if not %errorLevel%==0 (
    echo.
    echo   Administrator rights are required to install the Codex zh-CN patch.
    echo   Click Yes in the UAC prompt to continue...
    echo.
    powershell.exe -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs -WorkingDirectory '%~dp0'"
    exit /b 0
)

title Codex Desktop zh-CN Language Pack
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\install_windows.ps1" -Action menu
set "EXIT_CODE=%ERRORLEVEL%"
if not "%EXIT_CODE%"=="0" pause
exit /b %EXIT_CODE%

@echo off
setlocal
title Market Pulse - Public Access

echo.
echo   Starting Cloudflare tunnel for the dashboard ...
echo.

set "VBS=%LOCALAPPDATA%\MarketPulse\tunnel.vbs"
if not exist "%VBS%" (
    echo   [ERROR] tunnel.vbs not found: %VBS%
    echo   Please run 安装开机自启.bat once, or reinstall cloudflared.
    pause
    exit /b 1
)

start "" /min wscript.exe "%VBS%"
timeout /t 16 >nul

if exist "%~dp0公网地址.txt" (
    echo   Current public address:
    echo.
    type "%~dp0公网地址.txt"
) else (
    echo   URL file not ready yet. The dashboard writes it on the next refresh.
    echo   You can also check: %LOCALAPPDATA%\MarketPulse\tunnel.log
)
echo.
pause

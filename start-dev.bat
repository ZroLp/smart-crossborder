@echo off
setlocal
title Smart Cross-border Dev Server
cd /d "%~dp0"

echo ============================
echo   Smart Cross-border Dev Server
echo ============================
echo.

set "NODE_EXE="

if exist "%~dp0node.exe" set "NODE_EXE=%~dp0node.exe"
if not defined NODE_EXE if exist "%USERPROFILE%\.dsh\dsh-runtimes\dsh-next-primary-runtime\dependencies\node\bin\node.exe" set "NODE_EXE=%USERPROFILE%\.dsh\dsh-runtimes\dsh-next-primary-runtime\dependencies\node\bin\node.exe"
if not defined NODE_EXE if exist "%LOCALAPPDATA%\Programs\DSH NEXT\resources\runtime\x64\primary-runtime\dependencies\node\bin\node.exe" set "NODE_EXE=%LOCALAPPDATA%\Programs\DSH NEXT\resources\runtime\x64\primary-runtime\dependencies\node\bin\node.exe"
if not defined NODE_EXE if exist "C:\Program Files\nodejs\node.exe" set "NODE_EXE=C:\Program Files\nodejs\node.exe"

if not defined NODE_EXE (
    where node >nul 2>nul
    if not errorlevel 1 set "NODE_EXE=node"
)

if not defined NODE_EXE (
    echo [ERROR] Node.js not found.
    echo Install Node.js LTS from https://nodejs.org
    echo Remember to tick "Add to PATH", then run this file again.
    echo.
    pause
    exit /b 1
)

if not exist "node_modules\next\dist\bin\next" (
    echo [ERROR] Dependencies are not installed.
    echo Install Node.js first, then run: npm install
    echo.
    pause
    exit /b 1
)

set "NEXT_TELEMETRY_DISABLED=1"
echo Using Node: %NODE_EXE%
echo URL: http://localhost:3000
echo Press Ctrl+C to stop the server.
echo.

"%NODE_EXE%" "node_modules\next\dist\bin\next" dev -p 3000

echo.
echo Server stopped.
pause

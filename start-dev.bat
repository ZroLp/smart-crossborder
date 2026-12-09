@echo off
setlocal
title Smart Cross-border Dev Server
cd /d "%~dp0"

echo ============================
echo   Smart Cross-border Dev Server
echo ============================
echo.

rem If port 3000 is already listening, just open it.
netstat -ano | findstr /R /C:":3000 .*LISTENING" >nul 2>nul
if not errorlevel 1 (
    echo Server is already running at http://localhost:3000
    start "" http://localhost:3000
    timeout /t 2 >nul
    exit /b 0
)

set "NODE_EXE="

if exist "%~dp0node\node.exe" (
    set "NODE_EXE=%~dp0node\node.exe"
    set "PATH=%~dp0node;%PATH%"
)

if not defined NODE_EXE if exist "%~dp0node.exe" set "NODE_EXE=%~dp0node.exe"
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
    echo or place a portable Node in .\node\
    echo.
    pause
    exit /b 1
)

if not exist "node_modules\next\dist\bin\next" (
    echo [ERROR] Dependencies are not installed.
    echo Run: npm install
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

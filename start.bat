@echo off
setlocal EnableExtensions
title Portable Offline AI

cd /d "%~dp0"

set "SERVER=%~dp0runtime\win\llama-server.exe"
set "MODEL=%~dp0models\Llama-3.2-3B-Instruct-Q4_K_M.gguf"
set "HOST=127.0.0.1"
set "PORT=8080"
set "URL=http://%HOST%:%PORT%"
set "HEALTH_URL=%URL%/health"

echo =====================================
echo       PORTABLE OFFLINE AI
echo =====================================
echo.

if not exist "%SERVER%" (
    echo ERROR: Windows runtime not found:
    echo   %SERVER%
    goto ERROR
)

if not exist "%MODEL%" (
    echo ERROR: AI model not found:
    echo   %MODEL%
    goto ERROR
)

where curl.exe >nul 2>&1
if errorlevel 1 (
    echo ERROR: curl.exe is required for the server readiness check.
    echo Install or enable the Windows curl command, then try again.
    goto ERROR
)

powershell -NoProfile -Command "$c = New-Object Net.Sockets.TcpClient; try { $c.Connect('%HOST%', %PORT%); exit 0 } catch { exit 1 } finally { $c.Dispose() }" >nul 2>&1
if not errorlevel 1 (
    echo ERROR: Port %PORT% is already in use on %HOST%.
    echo Stop the other service or change PORT in this launcher.
    goto ERROR
)

echo Model: Llama 3.2 3B Instruct
echo Address: %URL%
echo Starting inference server...
echo Waiting for model readiness (up to 120 seconds)...
echo.

start "" /b "%SERVER%" -m "%MODEL%" -c 4096 --host "%HOST%" --port %PORT%

for /l %%I in (1,1,120) do (
    curl.exe --silent --fail --output NUL "%HEALTH_URL%" >nul 2>&1
    if not errorlevel 1 goto READY

    tasklist /fi "imagename eq llama-server.exe" 2>nul | find /i "llama-server.exe" >nul
    if errorlevel 1 goto SERVER_EXITED

    timeout /t 1 /nobreak >nul
)

echo.
echo ERROR: Server did not become ready within 120 seconds.
echo Check the runtime, model compatibility, and server output above.
goto ERROR

:READY
echo.
echo Server is ready. Opening the local interface...
start "" "%URL%"
echo.
echo Keep this window open while using Portable Offline AI.
echo Press Ctrl+C to stop the server, or close this window.
pause
exit /b 0

:SERVER_EXITED
echo.
echo ERROR: llama-server exited before becoming ready.
goto ERROR

:ERROR
echo.
pause
exit /b 1

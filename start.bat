```bat
@echo off
title Portable Offline AI

cd /d "%~dp0"

echo =====================================
echo       PORTABLE OFFLINE AI
echo =====================================
echo.
echo Starting local AI server...

if not exist "runtime\win\llama-server.exe" (
    echo ERROR: Windows runtime not found.
    pause
    exit /b 1
)

if not exist "models\Llama-3.2-3B-Instruct-Q4_K_M.gguf" (
    echo ERROR: AI model not found.
    pause
    exit /b 1
)

start "" http://localhost:8080

runtime\win\llama-server.exe -m "models\Llama-3.2-3B-Instruct-Q4_K_M.gguf" -c 4096 --host 127.0.0.1 --port 8080

pause
```
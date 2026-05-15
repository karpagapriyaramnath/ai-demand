@echo off
setlocal
cd /d "%~dp0backend"

if exist .venv (
  rmdir /s /q .venv
  if exist .venv (
    echo Failed to remove backend\.venv. Close any terminal using it and run this again.
    pause
    exit /b 1
  )
)

cd /d "%~dp0"
call start-backend.bat

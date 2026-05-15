@echo off
setlocal
cd /d "%~dp0backend"

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 --version >nul 2>nul
  if %errorlevel%==0 (
    set PYTHON_LAUNCHER=py -3
  )
)

if not defined PYTHON_LAUNCHER (
  if exist "%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" (
    set "PYTHON_LAUNCHER=%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe"
  )
)

if not defined PYTHON_LAUNCHER (
  where python >nul 2>nul
  if %errorlevel%==0 (
    set PYTHON_LAUNCHER=python
  )
)

if not defined PYTHON_LAUNCHER (
  echo Python was not found. Install Python 3.9+ or run this inside Codex where bundled Python is available.
  pause
  exit /b 1
)

echo Using Python: %PYTHON_LAUNCHER%
%PYTHON_LAUNCHER% --version
if errorlevel 1 (
  echo Could not execute Python.
  pause
  exit /b 1
)

if not exist .venv\Scripts\python.exe (
  %PYTHON_LAUNCHER% -m venv .venv
  if errorlevel 1 (
    echo Failed to create Python virtual environment.
    pause
    exit /b 1
  )
)

.\.venv\Scripts\python.exe -m pip install --upgrade pip
if errorlevel 1 (
  echo Failed to upgrade pip.
  pause
  exit /b 1
)

.\.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 (
  echo Failed to install backend dependencies. Check the error above.
  pause
  exit /b 1
)

.\.venv\Scripts\python.exe scripts\seed_demo.py
if errorlevel 1 (
  echo Failed to seed demo data. Check the error above.
  pause
  exit /b 1
)

.\.venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

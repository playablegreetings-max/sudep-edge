@echo off
title SUDEP Edge - Open-Data Research Workbench
cd /d "%~dp0"
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js was not found in PATH. Please install Node.js 20+ and try again.
  pause
  exit /b 1
)
echo Starting SUDEP Edge at http://localhost:3847 ...
start "" cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:3847"
node server.js
pause

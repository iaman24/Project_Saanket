@echo off
echo Starting SAANKET ISL Gesture Recognition System...
echo.
echo [1/2] Starting Backend Server...
start cmd /k "cd /d %~dp0backend && py -3.10 -m uvicorn app:app --reload"
timeout /t 3 /nobreak >nul
echo [2/2] Opening Frontend...
start "" "%~dp0frontend\index.html"
echo.
echo System Started!
echo - Backend: http://127.0.0.1:8000
echo - Frontend: Opened in browser
echo.
echo Press any key to exit...
pause >nul

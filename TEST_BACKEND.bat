@echo off
echo Testing SAANKET Backend...
echo.
cd /d %~dp0backend
echo [1] Testing Python imports...
py -3.10 -c "from app import app; print('✓ Imports OK')"
if errorlevel 1 (
    echo ✗ Import failed
    pause
    exit /b 1
)

echo [2] Starting server for 10 seconds...
start /b py -3.10 -m uvicorn app:app --host 127.0.0.1 --port 8000
timeout /t 5 /nobreak >nul

echo [3] Testing API endpoint...
curl -s http://127.0.0.1:8000/ 
echo.

echo [4] Stopping server...
taskkill /F /IM python.exe >nul 2>&1

echo.
echo Test complete! If you saw JSON output above, backend is working.
pause

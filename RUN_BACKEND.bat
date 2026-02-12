@echo off
echo Starting SAANKET Backend Server...
cd backend
py -3.10 -m uvicorn app:app --reload
pause

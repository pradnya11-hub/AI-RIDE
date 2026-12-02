
@echo off
title AI-RIDE Starter

echo ========================================
echo       STARTING AI-RIDE PLATFORM
echo ========================================

:: PostgreSQL 18 is already managed by Windows
echo [1/3] PostgreSQL service is running.

:: Start FastAPI Backend
echo [2/3] Starting Backend...
start "AI-RIDE Backend" cmd /k "cd /d D:\AI-RIDE\AI-RIDE\backend && D:\AI-RIDE\AI-RIDE\.venv-win\Scripts\python.exe -m uvicorn app:app --reload --host 127.0.0.1 --port 8000"

:: Start Frontend
echo [3/3] Starting Frontend...
start "AI-RIDE Frontend" cmd /k "cd /d D:\AI-RIDE\AI-RIDE\frontend && python -m http.server 8080 --bind 127.0.0.1"

:: Open browser
timeout /t 3 /nobreak >nul
start http://127.0.0.1:8080/

echo ========================================
echo Frontend: http://127.0.0.1:8080/
echo Backend:  http://127.0.0.1:8000/docs
echo ========================================
pause

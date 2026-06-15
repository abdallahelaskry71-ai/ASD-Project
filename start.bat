@echo off
title ASD Detect - Startup
color 0B

echo.
echo ===========================================================
echo    ASD Detect - Autism Screening Platform
echo    Full System One-Click Start
echo ===========================================================
echo.

:: 1. Start Backend
echo [1/2] Starting Python Backend (FastAPI on port 8000)...
start "ASD Detect - Backend" cmd /k "cd /d "%~dp0backend" && echo. && (if exist env\Scripts\activate.bat (call env\Scripts\activate.bat && echo Virtual env activated.) else (echo Using system Python.)) && echo. && echo Installing/checking Python packages... && pip install -r requirements.txt && echo. && echo Backend starting at http://localhost:8000 && echo Health: http://localhost:8000/health && echo Docs:   http://localhost:8000/docs && echo. && python app.py"

:: Wait for backend to start
timeout /t 4 /nobreak >nul

:: 2. Start Frontend
echo [2/2] Starting React Frontend (Vite on port 5174)...
start "ASD Detect - Frontend" cmd /k "cd /d "%~dp0frontend" && echo. && echo Installing NPM packages... && npm install && echo. && echo Frontend starting at http://localhost:5174 && echo. && npm run dev"

echo.
echo ===========================================================
echo  Both servers are launching in separate windows.
echo  Wait ~60 seconds for TensorFlow models to fully load.
echo.
echo  Website  -  http://localhost:5174
echo  API Docs -  http://localhost:8000/docs
echo  Health   -  http://localhost:8000/health
echo ===========================================================
echo.
pause

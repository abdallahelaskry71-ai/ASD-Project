@echo off
title ASD Detect - Fix Dependencies
color 0E

echo.
echo ===========================================================
echo   ASD Detect - Fix / Reinstall Backend Dependencies
echo ===========================================================
echo.

cd /d "%~dp0backend"

:: Remove old virtual environment if exists
if exist env (
    echo Removing old virtual environment...
    rmdir /s /q env
    echo Old env removed.
    echo.
)

:: Create fresh virtual environment
echo Creating fresh virtual environment...
python -m venv env
echo.

:: Activate and install
echo Installing all required packages (this may take a few minutes)...
call env\Scripts\activate.bat
pip install --upgrade pip
pip install -r requirements.txt

echo.
echo ===========================================================
echo  Done! Now run start.bat to launch the project.
echo ===========================================================
echo.
pause

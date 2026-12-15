@echo off
setlocal
cd /d "%~dp0"
title FrameForge Elite

if not exist ".venv\Scripts\pythonw.exe" (
    echo  First run - installing dependencies ...
    call "%~dp0setup.bat" /quiet || exit /b 1
)

:: pythonw = no console window. Use "run.bat debug" to see console output.
if /i "%~1"=="debug" (
    ".venv\Scripts\python.exe" main.py
    echo.
    echo  Log file: %APPDATA%\FrameForgeElite\frameforge.log
    pause
) else (
    start "" ".venv\Scripts\pythonw.exe" main.py
)
endlocal

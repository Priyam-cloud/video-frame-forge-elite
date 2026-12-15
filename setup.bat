@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"
title FrameForge Elite - Setup
color 0A
echo.
echo  ============================================================
echo   FrameForge Elite  ^|  One-time setup (creates .venv)
echo  ============================================================
echo.

:: 1. Find Python 3.9+
set "PY="
for %%C in (py python python3) do (
    if not defined PY (
        %%C -c "import sys; sys.exit(0 if sys.version_info >= (3,9) else 1)" >nul 2>&1 && set "PY=%%C"
    )
)
if not defined PY (
    echo  [ERROR] Python 3.9 or newer was not found.
    echo          Install it from https://www.python.org/downloads/
    echo          and tick "Add Python to PATH" during install.
    echo.
    if /i not "%~1"=="/quiet" pause
    exit /b 1
)
for /f "delims=" %%V in ('%PY% -c "import sys;print(sys.version.split()[0])"') do set "VER=%%V"
echo  [OK]   Python %VER%  (%PY%)

:: 2. Virtual environment
if exist ".venv\Scripts\python.exe" (
    echo  [OK]   .venv already exists
) else (
    echo  [INFO] Creating .venv ...
    %PY% -m venv .venv || (echo  [ERROR] venv creation failed & pause & exit /b 1)
)

:: 3. Dependencies (falls back to the Windows certificate store when an
::    antivirus / proxy re-signs HTTPS, e.g. Avast, Zscaler)
echo  [INFO] Upgrading pip ...
call :pip install --upgrade pip --quiet
echo  [INFO] Installing dependencies (first run: 1-3 min) ...
call :pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo  [ERROR] Dependency install failed - check your internet connection.
    if /i not "%~1"=="/quiet" pause
    exit /b 1
)

:: 4. Self-test
".venv\Scripts\python.exe" -c "import PySide6, cv2, numpy, requests; print('  [OK]   PySide6', PySide6.__version__, '| OpenCV', cv2.__version__)"
if errorlevel 1 ( echo  [ERROR] Import test failed & pause & exit /b 1 )

echo.
echo  ============================================================
echo   Setup complete!
echo     Run the app ......... run.bat
echo     Build shareable EXE . build_exe.bat
echo  ============================================================
echo.
if /i not "%~1"=="/quiet" pause
endlocal
exit /b 0

:pip
".venv\Scripts\python.exe" -m pip %* --disable-pip-version-check
if not errorlevel 1 exit /b 0
echo  [INFO] Retrying with the Windows certificate store ...
".venv\Scripts\python.exe" -m pip %* --disable-pip-version-check --use-feature=truststore
if not errorlevel 1 exit /b 0
echo  [INFO] Retrying with trusted PyPI hosts ...
".venv\Scripts\python.exe" -m pip %* --disable-pip-version-check --trusted-host pypi.org --trusted-host files.pythonhosted.org
exit /b %errorlevel%

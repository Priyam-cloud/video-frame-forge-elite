@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"
title FrameForge Elite - Build standalone EXE
color 0B
echo.
echo  ============================================================
echo   FrameForge Elite  ^|  Build ONE shareable .exe
echo   The .exe runs on any 64-bit Windows 10/11 PC - nothing to install.
echo.
echo   build_exe.bat        full build (includes ffmpeg for clip export with audio)
echo   build_exe.bat lite   smaller build without ffmpeg
echo  ============================================================
echo.

set "FF_LITE=0"
if /i "%~1"=="lite" set "FF_LITE=1"

if not exist ".venv\Scripts\python.exe" (
    echo  [INFO] No .venv yet - running setup first ...
    call "%~dp0setup.bat" /quiet || (pause & exit /b 1)
)
".venv\Scripts\python.exe" -c "import PySide6, cv2, av, truststore" >nul 2>&1
if errorlevel 1 (
    echo  [INFO] .venv incomplete - running setup ...
    call "%~dp0setup.bat" /quiet || (pause & exit /b 1)
)

echo  [INFO] Installing PyInstaller into .venv ...
".venv\Scripts\python.exe" -m pip install --upgrade pyinstaller --quiet --disable-pip-version-check
if errorlevel 1 ".venv\Scripts\python.exe" -m pip install --upgrade pyinstaller --quiet --disable-pip-version-check --use-feature=truststore
if errorlevel 1 ".venv\Scripts\python.exe" -m pip install --upgrade pyinstaller --quiet --disable-pip-version-check --trusted-host pypi.org --trusted-host files.pythonhosted.org
if errorlevel 1 ( echo  [ERROR] PyInstaller install failed & pause & exit /b 1 )

echo  [INFO] Cleaning old build ...
if exist build rmdir /s /q build

echo  [INFO] Building (2-5 minutes) ...
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean FrameForge_Elite.spec
if errorlevel 1 (
    echo.
    echo  [ERROR] Build failed - see the messages above.
    pause & exit /b 1
)
if exist build rmdir /s /q build

set "OUT=dist\FrameForge_Elite.exe"
if "%FF_LITE%"=="1" set "OUT=dist\FrameForge_Elite_Lite.exe"
for %%F in ("%OUT%") do set "SZ=%%~zF"
set /a MB=SZ/1048576

echo.
echo  ============================================================
echo   BUILD SUCCESSFUL
echo   %OUT%   (%MB% MB)
echo.
echo   Share this single file. Double-click to run - no Python,
echo   no pip, no install needed on the other PC.
echo  ============================================================
echo.
explorer dist
if /i not "%~2"=="/quiet" pause
endlocal

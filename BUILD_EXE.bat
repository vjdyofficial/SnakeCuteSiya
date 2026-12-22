@echo off
setlocal
cd /d "%~dp0"
title Build Snake Cute siya Installer

echo.
echo [1/2] Building standalone game...
py -3.13 -m PyInstaller --clean --onefile --noconfirm --windowed ^
    --name "Snake Cute siya" ^
    --icon "icon.ico" ^
    --add-data "ui.ttf;." ^
    --add-data "ui-ital.ttf;." ^
    --add-data "*.ogg;." ^
    --add-data "*.mp4;." ^
    --add-data "icon.ico;." ^
    main.py

if errorlevel 1 (
    echo.
    echo GAME BUILD FAILED.
    pause
    exit /b 1
)

echo.
echo [2/2] Building per-user Windows installer...
where ISCC >nul 2>nul
if errorlevel 1 (
    echo Inno Setup compiler (ISCC.exe) was not found.
    echo Install Inno Setup 6, then run this file again.
    echo The standalone EXE is available in the dist folder.
    pause
    exit /b 1
)

ISCC "Snake Cute siya.iss"
if errorlevel 1 (
    echo.
    echo INSTALLER BUILD FAILED.
    pause
    exit /b 1
)

echo.
echo BUILD COMPLETE:
echo dist\Snake Cute siya.exe
echo Output\Snake Cute siya Setup.exe
pause

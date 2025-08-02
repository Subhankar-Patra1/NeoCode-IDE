@echo off
REM NeoCode Setup Script for Windows
REM This script helps set up the development environment for NeoCode

echo 🚀 Setting up NeoCode development environment...

REM Check Node.js
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed. Please install Node.js 18+ first.
    exit /b 1
)

echo ✅ Node.js is available

REM Check Python
where python >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    where python3 >nul 2>nul
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Python is not installed. Please install Python 3.x first.
        exit /b 1
    )
)

echo ✅ Python is available

REM Install dependencies
echo 📦 Installing dependencies...
call npm install

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to install dependencies
    exit /b 1
)

echo ✅ Dependencies installed successfully

REM Compile the project
echo 🔨 Compiling NeoCode...
call npm run compile

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Compilation failed
    exit /b 1
)

echo ✅ Compilation completed successfully

echo.
echo 🎉 Setup complete! You can now run NeoCode with:
echo    .\scripts\code.bat
echo.
echo For development with live reloading:
echo    npm run watch
echo    .\scripts\code.bat --dev

pause
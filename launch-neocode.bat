@echo off
REM NeoCode Launch Script for Windows
REM This script launches NeoCode with proper branding and configuration

echo 🚀 Launching NeoCode...

REM Set environment variables for NeoCode
set VSCODE_DEV=1
set ELECTRON_RUN_AS_NODE=
set VSCODE_CLI=1

REM Check if compiled
if not exist "out" (
    echo ⚠️  NeoCode not compiled. Running compilation first...
    call npm run compile
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ Compilation failed
        exit /b 1
    )
)

REM Launch with NeoCode branding
call .\scripts\code.bat %*

echo ✅ NeoCode launched successfully
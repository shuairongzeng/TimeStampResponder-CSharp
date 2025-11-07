@echo off
echo Starting TimeStamp Responder Demo...
echo.
cd /d "%~dp0Demo\bin\Release"
echo Current directory: %CD%
echo.
echo Checking for certificate files...
if not exist "TSA.crt" (
    echo [WARNING] TSA.crt not found in %CD%
    echo Please copy your certificate file to this directory.
    echo.
)
if not exist "TSA.key" (
    echo [WARNING] TSA.key not found in %CD%
    echo Please copy your private key file to this directory.
    echo.
)
echo.
echo Starting server...
echo.
Demo.exe
pause

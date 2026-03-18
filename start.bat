@echo off
:: Self-elevate to admin
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo Requesting admin access to open firewall ports...
    powershell -Command "Start-Process '%~dpnx0' -Verb RunAs"
    exit /b
)

title Attendance System - Launcher (Admin)
color 0A
cls

echo.
echo  =====================================================
echo   ATTENDANCE MANAGEMENT SYSTEM - STARTING (ADMIN)
echo  =====================================================
echo.

echo  [FIREWALL] Opening port 3000 (Frontend)...
netsh advfirewall firewall delete rule name="Attendance Frontend (3000)" >nul 2>&1
netsh advfirewall firewall add rule name="Attendance Frontend (3000)" dir=in action=allow protocol=TCP localport=3000 >nul
echo  [FIREWALL] Opening port 4000 (Backend)...
netsh advfirewall firewall delete rule name="Attendance Backend (4000)" >nul 2>&1
netsh advfirewall firewall add rule name="Attendance Backend (4000)" dir=in action=allow protocol=TCP localport=4000 >nul
echo  [FIREWALL] Ports 3000 and 4000 are now OPEN.
echo.

echo  [1/2] Starting Backend API Server (Port 4000)...
start "Attendance - BACKEND" cmd /k "cd /d "%~dp0backend" && npm run dev"

timeout /t 3 /nobreak > nul

echo  [2/2] Starting Frontend App (Port 3000 - All Interfaces)...
start "Attendance - FRONTEND" cmd /k "cd /d "%~dp0frontend" && npm run dev"

timeout /t 5 /nobreak > nul

:: Get current IP
for /f "tokens=14" %%a in ('netsh interface ip show address "Wi-Fi" ^| findstr "IP Address"') do set MYIP=%%a

echo.
echo  =====================================================
echo   APP IS LIVE AND ACCESSIBLE!
echo  =====================================================
echo.
echo   On this computer : http://localhost:3000
echo   On PHONE / Wi-Fi : http://%MYIP%:3000
echo.
echo   QR Attendance will use IP: %MYIP%
echo.
echo   [!] Students should connect to the SAME Wi-Fi as this PC
echo.

:: Check for 169.254 (APIPA) address
echo %MYIP% | findstr /r "^169\.254\." >nul
if %errorLevel% EQU 0 (
    echo   [WARNING] Your PC is using a self-assigned IP (169.254.x.x).
    echo             It is NOT properly connected to Wi-Fi.
    echo             Please check your router or hotspot connection.
)

echo   LOGIN: ID = EMP001  |  Password = password123
echo.
echo  =====================================================
echo.
echo  Press any key to close this launcher window.

:: Open the browser
start "" "http://localhost:3000"
pause > nul

# Attendance Management System - PowerShell Startup Script

Write-Host ""
Write-Host "  ============================================" -ForegroundColor Cyan
Write-Host "   ATTENDANCE MANAGEMENT SYSTEM - STARTING  " -ForegroundColor Cyan
Write-Host "  ============================================" -ForegroundColor Cyan
Write-Host ""

$rootDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Start Backend
Write-Host "  [1/2] Starting Backend API on port 4000..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$rootDir\backend'; npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 3

# Start Frontend
Write-Host "  [2/2] Starting Frontend App on port 3000..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$rootDir\frontend'; npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 5

Write-Host ""
Write-Host "  ============================================" -ForegroundColor Green
Write-Host "   APP IS READY!" -ForegroundColor Green
Write-Host "  ============================================" -ForegroundColor Green
Write-Host ""
Write-Host "   Local:   http://localhost:3000" -ForegroundColor White
Write-Host "   Mobile:  http://10.82.21.82:3000" -ForegroundColor White
Write-Host ""
Write-Host "   ID:  EMP001  |  Password:  password123" -ForegroundColor Magenta
Write-Host ""

# Open browser
Start-Process "http://localhost:3000"
Write-Host "  Browser opened! Enjoy the app." -ForegroundColor Green
Write-Host ""

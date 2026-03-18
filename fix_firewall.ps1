param()
# Firewall Fix Script - run as admin
Write-Host "Adding firewall rules for Attendance System..." -ForegroundColor Cyan

try {
    # Remove old rules if they exist
    netsh advfirewall firewall delete rule name="Attendance Frontend 3000" 2>$null
    netsh advfirewall firewall delete rule name="Attendance Backend 4000" 2>$null

    # Add new rules
    netsh advfirewall firewall add rule name="Attendance Frontend 3000" dir=in action=allow protocol=TCP localport=3000
    netsh advfirewall firewall add rule name="Attendance Backend 4000" dir=in action=allow protocol=TCP localport=4000

    Write-Host "SUCCESS: Firewall ports 3000 and 4000 are now OPEN!" -ForegroundColor Green
    Write-Host "Students can now scan QR codes from their phones." -ForegroundColor Green
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}

Start-Sleep -Seconds 2

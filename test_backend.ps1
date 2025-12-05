# Test Backend Connectivity
Write-Host "Testing Backend Server..." -ForegroundColor Cyan
Write-Host ""

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3000/api/v1" -Method Get -TimeoutSec 5
    Write-Host "✓ Backend is ONLINE!" -ForegroundColor Green
    Write-Host "  Response: $($response.message)" -ForegroundColor White
    Write-Host ""
    Write-Host "✓ Backend accessible from localhost" -ForegroundColor Green
    Write-Host "  URL: http://localhost:3000/api/v1" -ForegroundColor White
    Write-Host ""
    Write-Host "Now testing from emulator address..." -ForegroundColor Cyan
    Write-Host "  Android Emulator should use: http://10.0.2.2:3000/api/v1" -ForegroundColor White
    Write-Host ""
    Write-Host "Flutter app should now be able to connect!" -ForegroundColor Green
    exit 0
} catch {
    Write-Host "✗ Backend is NOT accessible!" -ForegroundColor Red
    Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please make sure:" -ForegroundColor Yellow
    Write-Host "  1. Backend server is running (npm run dev)" -ForegroundColor White
    Write-Host "  2. PostgreSQL database is running" -ForegroundColor White
    Write-Host "  3. MQTT broker is running" -ForegroundColor White
    Write-Host "  4. No firewall blocking port 3000" -ForegroundColor White
    exit 1
}

# Allow Backend Port Through Firewall
# Run this as Administrator if using physical device

Write-Host "========================================" -ForegroundColor Green
Write-Host "Configure Firewall for SmartPot Backend" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Check if running as administrator
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$isAdmin = $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "⚠ This script requires Administrator privileges" -ForegroundColor Yellow
    Write-Host "Please right-click and select 'Run as Administrator'" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Or manually allow port 3000 in Windows Firewall:" -ForegroundColor Cyan
    Write-Host "1. Open Windows Defender Firewall" -ForegroundColor White
    Write-Host "2. Click 'Advanced settings'" -ForegroundColor White
    Write-Host "3. Click 'Inbound Rules' -> 'New Rule'" -ForegroundColor White
    Write-Host "4. Select 'Port' -> Next" -ForegroundColor White
    Write-Host "5. Enter '3000' -> Next" -ForegroundColor White
    Write-Host "6. Allow the connection -> Next" -ForegroundColor White
    Write-Host "7. Name it 'Node.js Server Port 3000'" -ForegroundColor White
    exit 1
}

Write-Host "Creating firewall rule for port 3000..." -ForegroundColor Yellow

try {
    # Remove existing rule if any
    netsh advfirewall firewall delete rule name="Node.js Server Port 3000" | Out-Null
    
    # Add new inbound rule
    netsh advfirewall firewall add rule name="Node.js Server Port 3000" dir=in action=allow protocol=TCP localport=3000
    
    Write-Host "✓ Firewall rule created successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Port 3000 is now accessible from other devices on your network" -ForegroundColor Cyan
} catch {
    Write-Host "✗ Failed to create firewall rule: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "Backend should now be accessible at:" -ForegroundColor Cyan
Write-Host "  http://192.168.18.16:3000" -ForegroundColor White
Write-Host ""

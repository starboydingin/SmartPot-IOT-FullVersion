# Test Backend API dengan PowerShell

Write-Host "========================================" -ForegroundColor Green
Write-Host "SmartPot API Testing Script" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

$baseUrl = "http://localhost:3000/api/v1"

# 1. Register User
Write-Host "1. Testing User Registration..." -ForegroundColor Yellow
$registerBody = @{
    name = "Test User"
    email = "test@smartpot.com"
    password = "test123456"
} | ConvertTo-Json

try {
    $registerResponse = Invoke-RestMethod -Uri "$baseUrl/auth/register" -Method Post -Body $registerBody -ContentType "application/json"
    Write-Host "✓ Registration successful!" -ForegroundColor Green
    Write-Host "  User: $($registerResponse.user.name)" -ForegroundColor Cyan
    Write-Host "  Email: $($registerResponse.user.email)" -ForegroundColor Cyan
    $token = $registerResponse.token
    Write-Host "  Token saved!" -ForegroundColor Cyan
} catch {
    Write-Host "✗ Registration failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "  Trying to login instead..." -ForegroundColor Yellow
    
    # Try login if user already exists
    $loginBody = @{
        email = "test@smartpot.com"
        password = "test123456"
    } | ConvertTo-Json
    
    try {
        $loginResponse = Invoke-RestMethod -Uri "$baseUrl/auth/login" -Method Post -Body $loginBody -ContentType "application/json"
        Write-Host "✓ Login successful!" -ForegroundColor Green
        $token = $loginResponse.token
    } catch {
        Write-Host "✗ Login also failed. Please check backend server." -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# 2. Create Device
Write-Host "2. Testing Device Creation..." -ForegroundColor Yellow
$headers = @{
    Authorization = "Bearer $token"
}

$deviceBody = @{
    name = "Test Smart Pot"
    deviceId = "ESP32_TEST_001"
    plantType = "Basil"
} | ConvertTo-Json

try {
    $deviceResponse = Invoke-RestMethod -Uri "$baseUrl/devices" -Method Post -Headers $headers -Body $deviceBody -ContentType "application/json"
    Write-Host "✓ Device created successfully!" -ForegroundColor Green
    Write-Host "  Device ID: $($deviceResponse.id)" -ForegroundColor Cyan
    Write-Host "  Name: $($deviceResponse.name)" -ForegroundColor Cyan
    Write-Host "  Plant: $($deviceResponse.plantType)" -ForegroundColor Cyan
    $deviceId = $deviceResponse.id
} catch {
    Write-Host "✗ Device creation failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# 3. Get All Devices
Write-Host "3. Testing Get All Devices..." -ForegroundColor Yellow
try {
    $devices = Invoke-RestMethod -Uri "$baseUrl/devices" -Method Get -Headers $headers
    Write-Host "✓ Fetched $($devices.Count) device(s)!" -ForegroundColor Green
    foreach ($device in $devices) {
        Write-Host "  - $($device.name) ($($device.plantType))" -ForegroundColor Cyan
    }
} catch {
    Write-Host "✗ Failed to fetch devices: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# 4. Get Sensor Data
if ($deviceId) {
    Write-Host "4. Testing Get Sensor Data..." -ForegroundColor Yellow
    try {
        $sensorData = Invoke-RestMethod -Uri "$baseUrl/sensor-data?deviceId=$deviceId&limit=5" -Method Get -Headers $headers
        if ($sensorData.Count -gt 0) {
            Write-Host "✓ Fetched $($sensorData.Count) sensor data record(s)!" -ForegroundColor Green
            foreach ($data in $sensorData) {
                Write-Host "  - Moisture: $($data.soilMoisture)%, Temp: $($data.temperature)°C" -ForegroundColor Cyan
            }
        } else {
            Write-Host "⚠ No sensor data found for this device" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "✗ Failed to fetch sensor data: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Testing Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Token for manual testing:" -ForegroundColor Cyan
Write-Host $token -ForegroundColor White
Write-Host ""
Write-Host "You can now test the Flutter app!" -ForegroundColor Yellow

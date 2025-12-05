# SmartPot API Testing Examples

## Base URL
```
http://localhost:3000/api/v1
```

## 1. Authentication

### Register
```http
POST /api/v1/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

Response:
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "createdAt": "2025-12-03T10:00:00.000Z",
    "updatedAt": "2025-12-03T10:00:00.000Z"
  }
}
```

### Login
```http
POST /api/v1/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

### Logout
```http
POST /api/v1/auth/logout
Authorization: Bearer YOUR_JWT_TOKEN
```

### Update Profile
```http
PUT /api/v1/auth/profile
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "name": "John Smith",
  "email": "john.smith@example.com"
}
```

## 2. Devices

### Get All Devices
```http
GET /api/v1/devices
Authorization: Bearer YOUR_JWT_TOKEN
```

Response:
```json
[
  {
    "id": 1,
    "name": "Living Room Pot",
    "deviceId": "ESP32_001",
    "plantType": "Basil",
    "userId": 1,
    "createdAt": "2025-12-03T10:00:00.000Z",
    "updatedAt": "2025-12-03T10:00:00.000Z"
  }
]
```

### Get Device by ID
```http
GET /api/v1/devices/1
Authorization: Bearer YOUR_JWT_TOKEN
```

### Create Device
```http
POST /api/v1/devices
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "name": "Kitchen Pot",
  "deviceId": "ESP32_002",
  "plantType": "Mint"
}
```

### Update Device
```http
PUT /api/v1/devices/1
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "name": "Updated Kitchen Pot",
  "plantType": "Rosemary"
}
```

### Delete Device
```http
DELETE /api/v1/devices/1
Authorization: Bearer YOUR_JWT_TOKEN
```

## 3. Sensor Data

### Get Sensor Data
```http
GET /api/v1/sensor-data?deviceId=1&limit=10
Authorization: Bearer YOUR_JWT_TOKEN
```

Query Parameters:
- `deviceId` (required): Device ID
- `startDate` (optional): Start date (ISO 8601)
- `endDate` (optional): End date (ISO 8601)
- `limit` (optional): Number of records to return

Response:
```json
[
  {
    "id": 1,
    "deviceId": 1,
    "soilMoisture": 65.5,
    "temperature": 22.3,
    "humidity": 67.0,
    "lightIntensity": 650.0,
    "timestamp": "2025-12-03T10:30:00.000Z"
  }
]
```

## 4. Control

### Send Control Command
```http
POST /api/v1/control
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "deviceId": 1,
  "action": "WATER_ON"
}
```

Actions:
- `WATER_ON` - Turn water pump on
- `WATER_OFF` - Turn water pump off
- `LIGHT_ON` - Turn light on
- `LIGHT_OFF` - Turn light off

## 5. Notifications

### Get Notifications
```http
GET /api/v1/notifications?deviceId=1&isRead=false
Authorization: Bearer YOUR_JWT_TOKEN
```

### Mark as Read
```http
PUT /api/v1/notifications/1/read
Authorization: Bearer YOUR_JWT_TOKEN
```

## 6. Thresholds

### Get Device Thresholds
```http
GET /api/v1/thresholds?deviceId=1
Authorization: Bearer YOUR_JWT_TOKEN
```

Response:
```json
[
  {
    "id": 1,
    "deviceId": 1,
    "minSoilMoisture": 30.0,
    "maxSoilMoisture": 80.0,
    "minTemperature": 15.0,
    "maxTemperature": 30.0,
    "minHumidity": 40.0,
    "maxHumidity": 80.0,
    "minLightIntensity": 200.0,
    "maxLightIntensity": 1000.0,
    "createdAt": "2025-12-03T10:00:00.000Z",
    "updatedAt": "2025-12-03T10:00:00.000Z"
  }
]
```

### Update Threshold
```http
PUT /api/v1/thresholds/1
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "minSoilMoisture": 35.0,
  "maxSoilMoisture": 75.0,
  "minTemperature": 18.0,
  "maxTemperature": 28.0
}
```

## WebSocket Connections

### Sensor Data Real-time
```javascript
const ws = new WebSocket('ws://localhost:3000/ws/sensor-data?token=YOUR_JWT_TOKEN&deviceId=1');

ws.onmessage = (event) => {
  const data = JSON.parse(event.data);
  console.log('Sensor Data:', data);
};
```

### Notifications Real-time
```javascript
const ws = new WebSocket('ws://localhost:3000/ws/notifications?token=YOUR_JWT_TOKEN');

ws.onmessage = (event) => {
  const notification = JSON.parse(event.data);
  console.log('Notification:', notification);
};
```

## Testing with PowerShell

### Register User
```powershell
$body = @{
    name = "Test User"
    email = "test@example.com"
    password = "password123"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:3000/api/v1/auth/register" -Method Post -Body $body -ContentType "application/json"
```

### Login
```powershell
$body = @{
    email = "test@example.com"
    password = "password123"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:3000/api/v1/auth/login" -Method Post -Body $body -ContentType "application/json"
$token = $response.token
```

### Get Devices
```powershell
$headers = @{
    Authorization = "Bearer $token"
}

Invoke-RestMethod -Uri "http://localhost:3000/api/v1/devices" -Method Get -Headers $headers
```

### Create Device
```powershell
$headers = @{
    Authorization = "Bearer $token"
}

$body = @{
    name = "Test Pot"
    deviceId = "ESP32_TEST"
    plantType = "Test Plant"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:3000/api/v1/devices" -Method Post -Headers $headers -Body $body -ContentType "application/json"
```

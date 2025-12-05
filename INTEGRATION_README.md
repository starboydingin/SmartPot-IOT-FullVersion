# SmartPot IoT - Integration Guide

## Project Structure

This project consists of three main components:
1. **Frontend** - Flutter mobile application
2. **Backend** - Node.js/Express REST API with WebSocket support
3. **Mosquitto** - MQTT broker for IoT device communication

## Setup Instructions

### 1. Backend Setup

```bash
cd smartpot-backend

# Install dependencies
npm install

# Configure environment variables
# Create .env file with:
# DATABASE_URL="your_postgresql_connection_string"
# JWT_SECRET="your_jwt_secret"
# MQTT_BROKER_URL="mqtt://localhost:1883"
# PORT=3000

# Run database migrations
npm run prisma:migrate

# Generate Prisma client
npm run prisma:generate

# Start backend server
npm run dev
```

The backend will run on http://localhost:3000

### 2. Frontend Setup

```bash
cd frontend

# Install dependencies
flutter pub get

# Configure API endpoint
# Edit lib/config/api_config.dart and update:
# - baseUrl: For local development on Android Emulator use http://10.0.2.2:3000/api/v1
# - baseUrl: For physical device use http://YOUR_IP_ADDRESS:3000/api/v1
# - wsUrl: Same as baseUrl but with ws:// protocol

# Run the app
flutter run
```

### 3. MQTT Broker Setup

```bash
cd mosquitto

# Windows
# Run mosquitto.exe with the provided mosquitto.conf

# Linux/Mac
mosquitto -c mosquitto.conf
```

## API Endpoints

### Authentication
- `POST /api/v1/auth/register` - Register new user
- `POST /api/v1/auth/login` - Login user
- `POST /api/v1/auth/logout` - Logout user
- `PUT /api/v1/auth/profile` - Update user profile

### Devices
- `GET /api/v1/devices` - Get all user devices
- `GET /api/v1/devices/:id` - Get device by ID
- `POST /api/v1/devices` - Create new device
- `PUT /api/v1/devices/:id` - Update device
- `DELETE /api/v1/devices/:id` - Delete device

### Sensor Data
- `GET /api/v1/sensor-data?deviceId=&startDate=&endDate=&limit=` - Get sensor data

### Control
- `POST /api/v1/control` - Send control command

### Notifications
- `GET /api/v1/notifications?deviceId=&isRead=` - Get notifications
- `PUT /api/v1/notifications/:id/read` - Mark notification as read

### Thresholds
- `GET /api/v1/thresholds?deviceId=` - Get device thresholds
- `PUT /api/v1/thresholds/:id` - Update threshold

## WebSocket Endpoints

All WebSocket connections require authentication token as query parameter:

- `ws://localhost:3000/ws/sensor-data?token=JWT_TOKEN&deviceId=DEVICE_ID` - Real-time sensor data
- `ws://localhost:3000/ws/control?token=JWT_TOKEN` - Real-time control updates
- `ws://localhost:3000/ws/notifications?token=JWT_TOKEN` - Real-time notifications
- `ws://localhost:3000/ws/thresholds?token=JWT_TOKEN&deviceId=DEVICE_ID` - Real-time threshold updates

## Flutter Integration Components

### Services
- **ApiService** - Base HTTP client with authentication
- **AuthService** - Authentication operations (login, register, logout)
- **DeviceService** - Device CRUD operations
- **SensorDataService** - Fetch sensor data
- **WebSocketService** - Real-time data via WebSocket

### Models
- **User** - User data model
- **Device** - Device data model
- **SensorData** - Sensor data model
- **NotificationModel** - Notification data model

### Screens (Integrated)
- **LoginScreen** - Login with backend authentication
- **RegisterScreen** - Register with backend
- **DashboardScreen** - Displays devices from backend with real sensor data
- **PlantDetailScreen** - (Ready for integration)
- **NotificationPage** - (Ready for integration)
- **ProfilePage** - (Ready for integration)

## Configuration Notes

### For Android Emulator
In `lib/config/api_config.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:3000/api/v1';
static const String wsUrl = 'ws://10.0.2.2:3000';
```

### For Physical Device
1. Find your computer's IP address:
   - Windows: `ipconfig` (look for IPv4 Address)
   - Mac/Linux: `ifconfig` or `ip addr`
2. Update `lib/config/api_config.dart`:
```dart
static const String baseUrl = 'http://YOUR_IP:3000/api/v1';
static const String wsUrl = 'ws://YOUR_IP:3000';
```

### For Production
```dart
static const String baseUrl = 'https://your-domain.com/api/v1';
static const String wsUrl = 'wss://your-domain.com';
```

## Testing the Integration

1. Start the backend server: `npm run dev`
2. Start MQTT broker
3. Run Flutter app: `flutter run`
4. Register a new account
5. Login with credentials
6. Dashboard will show devices (if any exist in database)

## Next Steps for Full Integration

### Screens to Integrate:
1. **PlantDetailScreen** - Fetch device-specific data and display real-time updates via WebSocket
2. **NotificationPage** - Fetch notifications from backend
3. **ProfilePage** - Load user profile and implement update functionality
4. **AddNewPotScreen** - Create new device via API
5. **ManagePotsPage** - Update/delete devices via API

### Additional Features:
- Implement threshold management
- Add control commands (water pump, etc.)
- Add charts with historical sensor data
- Implement push notifications
- Add error handling and retry mechanisms
- Add offline support with local caching

## Troubleshooting

### Connection Issues
- Ensure backend is running on correct port
- Check firewall settings
- Verify IP address is correct for physical devices
- Check that device and computer are on same network

### Authentication Issues
- Check JWT token is being saved correctly
- Verify token is being sent in Authorization header
- Check token expiration

### CORS Issues
- Backend already configured with CORS support
- Verify CORS settings in backend if issues persist

## Development Notes

- Frontend uses `shared_preferences` for token storage
- All API calls automatically include JWT token after login
- WebSocket connections require authentication
- Backend uses Prisma ORM for database operations
- MQTT integration for IoT device communication

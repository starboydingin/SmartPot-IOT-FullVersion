# 🌱 SmartPot IoT - Integrated System

[![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter)](https://flutter.dev)
[![Node.js](https://img.shields.io/badge/Node.js-16+-339933?logo=node.js)](https://nodejs.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14+-336791?logo=postgresql)](https://www.postgresql.org)
[![MQTT](https://img.shields.io/badge/MQTT-Mosquitto-3C5280?logo=eclipse-mosquitto)](https://mosquitto.org)

Smart IoT system untuk monitoring dan kontrol tanaman secara real-time menggunakan Flutter mobile app, Node.js backend, dan ESP32 IoT devices.

## 📱 Screenshots

[Dashboard | Plant Detail | Notifications]

## ✨ Features

### Sudah Diimplementasi ✅
- **User Authentication** - Register, login, JWT-based security
- **Device Management** - View all connected smart pots
- **Real-time Monitoring** - Soil moisture, temperature, humidity, light intensity
- **Device Status** - Auto-calculated status (Optimal, Needs Water, Too Hot, etc.)
- **Pull-to-Refresh** - Update data dengan gesture
- **Auto Token Management** - Secure credential storage
- **Error Handling** - User-friendly error messages
- **Loading States** - Visual feedback untuk semua operations

### Coming Soon 🚧
- Real-time updates via WebSocket
- Historical data visualization with charts
- Automated watering system
- Push notifications
- Threshold management
- Manual device control
- Multi-user support

## 🏗️ Architecture

```
┌─────────────────┐
│  Flutter App    │ ← User Interface
│  (Mobile/Web)   │
└────────┬────────┘
         │ HTTP/WebSocket
┌────────▼────────┐
│  Backend API    │ ← Business Logic
│  (Node.js)      │
└────┬───────┬────┘
     │       │
     │       └─────────┐
     │                 │
┌────▼────┐    ┌──────▼──────┐
│PostgreSQL│    │MQTT Broker  │
│Database  │    │(Mosquitto)  │
└─────────┘    └──────┬──────┘
                      │
               ┌──────▼──────┐
               │ IoT Devices │
               │   (ESP32)   │
               └─────────────┘
```

## 🚀 Quick Start

### Prerequisites
- Node.js 16+
- Flutter SDK 3.9+
- PostgreSQL 14+
- Android Studio / Xcode

### 1. Clone Repository
```bash
git clone https://github.com/your-username/smartpot-iot.git
cd smartpot-iot
```

### 2. Setup Backend
```bash
cd smartpot-backend
npm install
cp .env.example .env
# Edit .env with your configuration
npm run prisma:migrate
npm run dev
```

### 3. Setup Frontend
```bash
cd frontend
flutter pub get
# Edit lib/config/api_config.dart
flutter run
```

📖 **Detailed Instructions:** See [CHECKLIST.md](CHECKLIST.md)

## 📁 Project Structure

```
smartpot-iot/
├── frontend/                 # Flutter mobile app
│   ├── lib/
│   │   ├── config/          # API configuration
│   │   ├── models/          # Data models
│   │   ├── services/        # API & business logic
│   │   └── screens/         # UI screens
│   └── pubspec.yaml
│
├── smartpot-backend/        # Node.js REST API
│   ├── src/
│   │   ├── modules/         # Feature modules
│   │   ├── routes/          # API routes
│   │   ├── config/          # Configuration
│   │   └── mqtt/            # MQTT integration
│   ├── prisma/              # Database schema
│   └── package.json
│
├── mosquitto/               # MQTT broker config
│
└── docs/                    # Documentation
    ├── INTEGRATION_README.md
    ├── QUICK_START.md
    ├── API_EXAMPLES.md
    └── CHECKLIST.md
```

## 🔌 API Endpoints

### Authentication
- `POST /api/v1/auth/register` - Register new user
- `POST /api/v1/auth/login` - User login
- `POST /api/v1/auth/logout` - User logout
- `PUT /api/v1/auth/profile` - Update profile

### Devices
- `GET /api/v1/devices` - List all devices
- `POST /api/v1/devices` - Create device
- `PUT /api/v1/devices/:id` - Update device
- `DELETE /api/v1/devices/:id` - Delete device

### Sensor Data
- `GET /api/v1/sensor-data` - Get sensor readings

### Control
- `POST /api/v1/control` - Send control commands

📖 **Full API Documentation:** See [API_EXAMPLES.md](API_EXAMPLES.md)

## 🔐 Environment Variables

### Backend (.env)
```env
DATABASE_URL="postgresql://user:pass@localhost:5432/smartpot"
JWT_SECRET="your-super-secret-key"
PORT=3000
MQTT_BROKER_URL="mqtt://localhost:1883"
```

### Frontend (lib/config/api_config.dart)
```dart
static const String baseUrl = 'http://10.0.2.2:3000/api/v1';
static const String wsUrl = 'ws://10.0.2.2:3000';
```

## 🧪 Testing

### Backend API Testing
```bash
# Run test script
.\test_api.ps1
```

### Flutter Testing
```bash
cd frontend
flutter test
```

## 📊 Database Schema

```sql
User
├── id: int (PK)
├── name: string
├── email: string (unique)
└── password: string (hashed)

Device
├── id: int (PK)
├── name: string
├── deviceId: string (unique)
├── plantType: string
└── userId: int (FK)

SensorData
├── id: int (PK)
├── deviceId: int (FK)
├── soilMoisture: float
├── temperature: float
├── humidity: float
├── lightIntensity: float
└── timestamp: datetime

Notification
├── id: int (PK)
├── deviceId: int (FK)
├── message: string
├── type: string
└── isRead: boolean
```

## 🛠️ Tech Stack

### Frontend
- **Flutter** - Cross-platform mobile framework
- **http** - HTTP client
- **shared_preferences** - Local storage
- **web_socket_channel** - WebSocket client
- **fl_chart** - Data visualization

### Backend
- **Node.js** - Runtime environment
- **Express** - Web framework
- **Prisma** - ORM
- **PostgreSQL** - Database
- **MQTT.js** - MQTT client
- **JWT** - Authentication

### IoT
- **ESP32** - Microcontroller
- **Sensors** - Soil moisture, DHT22, LDR
- **MQTT** - Communication protocol

## 📚 Documentation

| Document | Description |
|----------|-------------|
| [INTEGRATION_README.md](INTEGRATION_README.md) | Complete technical documentation |
| [QUICK_START.md](QUICK_START.md) | Quick start guide in Bahasa |
| [API_EXAMPLES.md](API_EXAMPLES.md) | API usage examples |
| [CHECKLIST.md](CHECKLIST.md) | Setup checklist |
| [INTEGRATION_SUMMARY.md](INTEGRATION_SUMMARY.md) | Integration summary |

## 🐛 Troubleshooting

### Common Issues

**Connection Refused**
- Verify backend is running
- Check firewall settings
- Use `10.0.2.2` for Android emulator

**401 Unauthorized**
- Token expired, try re-login
- Verify JWT_SECRET in backend

**No Data Showing**
- Check if devices exist in database
- Verify API endpoint configuration

📖 **More solutions:** See [CHECKLIST.md](CHECKLIST.md)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

This project is licensed under the MIT License.

## 👥 Authors

- **Your Name** - Initial work

## 🙏 Acknowledgments

- Flutter team for amazing framework
- Prisma team for excellent ORM
- MQTT community

## 📞 Support

For support, email your-email@example.com or open an issue.

---

**Status:** ✅ Phase 1 Integration Complete  
**Last Updated:** December 3, 2025  
**Version:** 1.0.0

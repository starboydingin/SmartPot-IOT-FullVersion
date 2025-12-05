# SmartPot IoT Project - Quick Start Guide

## 📱 Integrasi Frontend & Backend Selesai!

Project SmartPot ini telah diintegrasikan dengan fitur-fitur berikut:

### ✅ Yang Sudah Diintegrasikan:
1. **Authentication**
   - Login dengan backend API
   - Register dengan backend API
   - JWT token management
   - Auto-saved credentials

2. **Dashboard**
   - Menampilkan devices dari backend
   - Real-time sensor data (soil moisture, temperature, humidity, light)
   - Pull to refresh
   - Device status indicators
   - Loading & error states

3. **Services Layer**
   - API Service (HTTP client dengan auth)
   - Auth Service (login, register, logout, profile)
   - Device Service (CRUD operations)
   - Sensor Data Service (fetch historical & latest data)
   - WebSocket Service (real-time updates)

4. **Data Models**
   - User model
   - Device model
   - Sensor Data model
   - Notification model

### 🚀 Cara Menjalankan

#### 1. Setup Backend
```powershell
cd smartpot-backend
.\setup.ps1
npm run dev
```

Backend akan berjalan di: `http://localhost:3000`

#### 2. Setup Frontend
```powershell
cd frontend
.\setup.ps1

# Edit lib/config/api_config.dart sesuai kebutuhan:
# - Android Emulator: http://10.0.2.2:3000/api/v1
# - Physical Device: http://YOUR_IP:3000/api/v1

flutter run
```

### 📁 Struktur File Baru

```
frontend/lib/
├── config/
│   └── api_config.dart          # Konfigurasi API endpoint
├── models/
│   ├── user_model.dart          # Model User & AuthResponse
│   ├── device_model.dart        # Model Device
│   ├── sensor_data_model.dart   # Model SensorData
│   └── notification_model.dart  # Model Notification
├── services/
│   ├── api_service.dart         # Base HTTP client
│   ├── auth_service.dart        # Authentication service
│   ├── device_service.dart      # Device CRUD service
│   ├── sensor_data_service.dart # Sensor data service
│   └── websocket_service.dart   # WebSocket client
└── screens/ (updated)
    ├── login_screen.dart        # ✅ Integrated
    ├── register_screen.dart     # ✅ Integrated
    └── dashboard.dart           # ✅ Integrated
```

### 🔧 Konfigurasi API

File: `frontend/lib/config/api_config.dart`

```dart
// Untuk Android Emulator
static const String baseUrl = 'http://10.0.2.2:3000/api/v1';
static const String wsUrl = 'ws://10.0.2.2:3000';

// Untuk Physical Device
// 1. Cari IP address komputer: ipconfig
// 2. Ganti dengan IP address tersebut
static const String baseUrl = 'http://192.168.x.x:3000/api/v1';
static const String wsUrl = 'ws://192.168.x.x:3000';
```

### 📡 API Endpoints

**Authentication:**
- POST `/api/v1/auth/register` - Register user baru
- POST `/api/v1/auth/login` - Login user
- POST `/api/v1/auth/logout` - Logout user
- PUT `/api/v1/auth/profile` - Update profile

**Devices:**
- GET `/api/v1/devices` - Get all devices
- POST `/api/v1/devices` - Create device
- PUT `/api/v1/devices/:id` - Update device
- DELETE `/api/v1/devices/:id` - Delete device

**Sensor Data:**
- GET `/api/v1/sensor-data?deviceId=&limit=` - Get sensor data

**WebSocket (Real-time):**
- `ws://host/ws/sensor-data?token=JWT&deviceId=ID` - Real-time sensor data
- `ws://host/ws/notifications?token=JWT` - Real-time notifications

### 🎯 Fitur Yang Perlu Diintegrasikan Selanjutnya

1. **PlantDetailScreen**
   - Fetch data device spesifik
   - Display historical data dengan chart
   - Implementasi WebSocket untuk real-time updates
   - Control commands (pompa air, dll)

2. **NotificationPage**
   - Fetch notifications dari backend
   - Mark as read functionality
   - Real-time notification via WebSocket

3. **ProfilePage**
   - Load user profile dari backend
   - Update profile functionality
   - Logout dengan clear token

4. **AddNewPotScreen**
   - Create device via API
   - Validation & error handling

5. **ManagePotsPage**
   - Update device info
   - Delete device
   - Change thresholds

### 📝 Catatan Penting

1. **Token Storage**: JWT token disimpan di `SharedPreferences` secara otomatis setelah login
2. **Auto-Authentication**: Semua API calls otomatis menyertakan JWT token di header
3. **Error Handling**: Sudah ada basic error handling, bisa ditingkatkan
4. **CORS**: Backend sudah dikonfigurasi untuk handle CORS
5. **Database**: Backend menggunakan Prisma ORM, pastikan database PostgreSQL sudah running

### 🐛 Troubleshooting

**Connection Refused:**
- Pastikan backend sudah running
- Cek firewall settings
- Untuk physical device, pastikan device & komputer di network yang sama

**401 Unauthorized:**
- Token expired atau invalid
- Coba logout dan login kembali

**No Data Showing:**
- Cek apakah ada devices di database
- Gunakan API testing tool (Postman/Insomnia) untuk verifikasi

### 📚 Dokumentasi Lengkap

Lihat `INTEGRATION_README.md` untuk dokumentasi detail lengkap.

### 💡 Tips Development

1. Gunakan hot reload Flutter untuk development cepat
2. Cek console log untuk debugging
3. Test API dengan Postman terlebih dahulu
4. Gunakan Flutter DevTools untuk debugging

---

**Status Project:** ✅ Basic Integration Complete
**Next Steps:** Complete remaining screens & implement WebSocket real-time updates

# ✅ Checklist - Cara Menjalankan SmartPot IoT

## 📋 Pre-requisites

Pastikan sudah terinstall:
- [ ] Node.js (v16 atau lebih baru)
- [ ] Flutter SDK (v3.9.2 atau lebih baru)
- [ ] PostgreSQL Database
- [ ] Android SDK / Xcode (untuk mobile development)

## 🔧 Setup Backend

### 1. Konfigurasi Database
- [ ] Buat database PostgreSQL baru
- [ ] Catat connection string (postgresql://user:password@host:port/database)

### 2. Setup Backend
```powershell
cd smartpot-backend
```

- [ ] Copy `.env.example` ke `.env`
- [ ] Edit `.env` dan isi:
  - [ ] `DATABASE_URL` dengan PostgreSQL connection string
  - [ ] `JWT_SECRET` dengan random string yang aman
  - [ ] `PORT=3000`
  - [ ] `MQTT_BROKER_URL=mqtt://localhost:1883`

- [ ] Install dependencies: `npm install`
- [ ] Run migrations: `npm run prisma:migrate`
- [ ] Generate Prisma client: `npm run prisma:generate`

### 3. Jalankan Backend
- [ ] Start server: `npm run dev`
- [ ] Verify server running di http://localhost:3000
- [ ] Test dengan browser: http://localhost:3000/api/v1
  - Should return: `{"message": "SmartPot API v1 online"}`

## 📱 Setup Frontend

### 1. Install Dependencies
```powershell
cd frontend
flutter pub get
```

### 2. Konfigurasi API Endpoint
Edit file: `lib/config/api_config.dart`

**Untuk Android Emulator:**
- [ ] Set `baseUrl = 'http://10.0.2.2:3000/api/v1'`
- [ ] Set `wsUrl = 'ws://10.0.2.2:3000'`

**Untuk Physical Device:**
- [ ] Cari IP address komputer: `ipconfig` (Windows) atau `ifconfig` (Mac/Linux)
- [ ] Set `baseUrl = 'http://YOUR_IP:3000/api/v1'`
- [ ] Set `wsUrl = 'ws://YOUR_IP:3000'`
- [ ] Pastikan device dan komputer di network yang sama

### 3. Jalankan Flutter App
- [ ] Connect device atau start emulator
- [ ] Run: `flutter run`
- [ ] Wait for app to launch

## 🧪 Test Integrasi

### 1. Test Backend API (Optional)
```powershell
# From root directory
.\test_api.ps1
```
Ini akan:
- [ ] Register test user
- [ ] Create test device
- [ ] Verify API working

### 2. Test Flutter App

#### Registration Flow:
- [ ] Buka app
- [ ] Tap "Register"
- [ ] Isi form:
  - Name: "Test User"
  - Email: "test@example.com"
  - Password: "password123"
- [ ] Tap "Register"
- [ ] Should navigate to Dashboard

#### Login Flow:
- [ ] Tap "Logout" (if logged in)
- [ ] Tap "Login"
- [ ] Isi credentials yang sudah didaftarkan
- [ ] Tap "Login"
- [ ] Should navigate to Dashboard

#### Dashboard:
- [ ] Should see "X Pots Connected"
- [ ] If no devices: see "No devices yet"
- [ ] Pull down to refresh
- [ ] Tap "Add Smart Pot" button

## 🐛 Troubleshooting

### Backend tidak bisa diakses dari device
- [ ] Cek firewall Windows/Mac
- [ ] Pastikan backend running (cek terminal)
- [ ] Test dengan browser di komputer: http://localhost:3000/api/v1
- [ ] Untuk physical device, pastikan di network yang sama

### Error: Connection Refused
- [ ] Verify backend running di correct port
- [ ] Check API URL di `api_config.dart`
- [ ] For emulator, use `10.0.2.2` instead of `localhost`

### Error: 401 Unauthorized
- [ ] Token mungkin expired
- [ ] Try logout dan login kembali
- [ ] Verify JWT_SECRET di backend .env

### Database Connection Error
- [ ] Verify PostgreSQL running
- [ ] Check DATABASE_URL di .env
- [ ] Test connection dengan: `npm run prisma:migrate`

### Flutter Build Error
- [ ] Run: `flutter clean`
- [ ] Run: `flutter pub get`
- [ ] Try: `flutter run` again

## 📊 Verify Integration Success

### Backend Health Check
- [ ] API endpoint responding: http://localhost:3000/api/v1
- [ ] Database connected (no Prisma errors)
- [ ] Server logs showing requests

### Frontend Health Check
- [ ] App launches without crash
- [ ] Can register new user
- [ ] Can login successfully
- [ ] Dashboard loads (even if empty)
- [ ] No console errors

### Full Integration Check
- [ ] Register creates user in database
- [ ] Login returns JWT token
- [ ] Dashboard fetches devices from backend
- [ ] Can add new device (if implemented)
- [ ] Sensor data displays correctly

## 🎉 Success Indicators

Jika semua ini berhasil, integrasi sudah working:
- ✅ Backend server running tanpa error
- ✅ Database connected dan migrations success
- ✅ Flutter app launching di device/emulator
- ✅ Register user berhasil
- ✅ Login berhasil dan navigate ke dashboard
- ✅ Dashboard menampilkan data dari backend
- ✅ JWT token tersimpan secara otomatis

## 📝 Next Steps

Setelah basic integration berhasil:
1. [ ] Test dengan IoT device (ESP32)
2. [ ] Implement remaining screens
3. [ ] Add WebSocket real-time updates
4. [ ] Implement notification system
5. [ ] Add data visualization (charts)

## 🆘 Need Help?

Dokumentasi lengkap:
- `INTEGRATION_README.md` - Technical documentation
- `QUICK_START.md` - Quick start guide
- `API_EXAMPLES.md` - API usage examples
- `INTEGRATION_SUMMARY.md` - Project summary

Untuk debugging:
1. Cek backend logs di terminal
2. Cek Flutter console logs
3. Test API dengan Postman/Insomnia
4. Verify database records

---

**Remember:** Backend harus running terlebih dahulu sebelum menjalankan Flutter app!

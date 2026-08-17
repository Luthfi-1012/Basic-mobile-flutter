# 🏥 Klinik App - Flutter Mobile Application

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Dio-HTTP%20Client-blueviolet?style=for-the-badge" alt="Dio" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License" />
</p>

---

## 📌 Tentang Proyek

**Klinik App** adalah aplikasi mobile berbasis **Flutter** yang dirancang untuk mengelola operasional dasar klinik kesehatan secara efisien dan terstruktur. Aplikasi ini mengimplementasikan konsep arsitektur modular dengan pemisahan layer UI, Service, Model, dan Helper, serta dilengkapi integrasi **REST API** menggunakan Dio dan manajemen sesi lokal menggunakan SharedPreferences.

---

## ✨ Fitur Utama

### 🔐 1. Autentikasi & Manajemen Sesi
- **Login Admin**: Autentikasi pengguna dengan validasi form.
- **Sesi Lokal**: Penyimpanan token, User ID, dan Username via `shared_preferences`.
- **Logout & Clear Session**: Menghapus data sesi lokal secara aman saat keluar.

### 🏠 2. Dashboard / Beranda Interaktif
- **Greeting Dinamis**: Ucapan selamat datang otomatis menyesuaikan waktu (Pagi ☀️, Siang 🌤️, Malam 🌙).
- **Animasi Modern**: Transisi halus menggunakan `FadeTransition`, `ScaleTransition` (Pulse), dan animasi pergerakan kartu informasi statistik.
- **Ringkasan Data**: Kartu statistik Poli, Pegawai, dan Pasien.

### 📋 3. Modul Manajemen Poli (Full CRUD dengan REST API)
- **List Data Poli**: Mengambil dan menampilkan data secara asinkron (`StreamBuilder`).
- **Tambah Poli**: Form input untuk menambahkan poli baru ke database remote.
- **Detail Poli**: Menampilkan informasi lengkap data poli.
- **Edit / Update Poli**: Memperbarui data poli yang sudah ada.
- **Hapus Poli**: Menghapus data poli dengan dialog konfirmasi (`AlertDialog`).

### 👥 4. Modul Pegawai & Pasien
- Manajemen data pegawai dan pasien klinik (Daftar, Form Tambah/Ubah, dan Detail).

### 🧭 5. Navigasi Sidebar (Drawer)
- Menu navigasi cepat ke seluruh modul aplikasi (Beranda, Poli, Pegawai, Pasien, dan Logout).

---

## 🛠️ Tech Stack & Dependensi

| Komponen | Deskripsi |
|---|---|
| **Framework** | [Flutter SDK](https://flutter.dev/) (Dart 3.x) |
| **HTTP Client** | [Dio](https://pub.dev/packages/dio) (^5.9.0) untuk request REST API |
| **Local Storage** | [shared_preferences](https://pub.dev/packages/shared_preferences) (^2.5.3) untuk sesi login |
| **Icon Pack** | Cupertino Icons & Material Design Icons |
| **Mock API** | MockAPI Cloud Service |

---

## 📂 Struktur Proyek

```text
lib/
├── helpers/
│   ├── api_client.dart       # Konfigurasi Dio & wrapper HTTP client (GET, POST, PUT, DELETE)
│   └── user_info.dart        # Helper sesi & penyimpanan SharedPreferences
├── model/
│   ├── pasien.dart           # Model data pasien
│   ├── pegawai.dart          # Model data pegawai
│   └── poli.dart             # Model data poli
├── service/
│   ├── login_service.dart    # Service logika login & autentikasi
│   └── poli_service.dart     # Service API untuk operasi CRUD Poli
├── ui/
│   ├── beranda.dart          # Halaman utama dengan dashboard & animasi
│   ├── login.dart            # Halaman login admin
│   ├── pasien_page.dart      # Halaman daftar pasien
│   ├── pasien_form.dart      # Form tambah/ubah pasien
│   ├── pasien_detail.dart    # Detail data pasien
│   ├── pegawai_page.dart     # Halaman daftar pegawai
│   ├── pegawai.form.dart     # Form tambah/ubah pegawai
│   ├── pegawai_detail.dart   # Detail data pegawai
│   ├── poli_page.dart        # Halaman daftar poli (StreamBuilder)
│   ├── poli_form.dart        # Form tambah poli baru
│   ├── poli_update_form.dart # Form update poli
│   ├── poli_detail.dart      # Detail poli beserta aksi edit & hapus
│   └── poli_item.dart        # Widget item poli
├── widget/
│   └── sidebar.dart          # Custom Drawer navigasi
└── main.dart                 # Entry point aplikasi
```

---

## 🚀 Cara Menjalankan Aplikasi

### 1. Prasyarat
Pastikan Anda telah menginstal:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versi >= 3.7.2)
- [Android Studio](https://developer.android.com/studio) / VS Code beserta Flutter & Dart extension
- Emulator Android / iOS atau Real Device

### 2. Clone Repositori
```bash
git clone https://github.com/Luthfi-1012/Basic-mobile-flutter.git
cd Basic-mobile-flutter
```

### 3. Install Dependensi
```bash
flutter pub get
```

### 4. Jalankan Aplikasi
```bash
flutter run
```

---

## 🔑 Kredensial Login Default

Untuk login ke dalam sistem, gunakan akun bawaan berikut:
- **Username**: `admin`
- **Password**: `admin`

---

## 🌐 Endpoint API

Aplikasi ini menggunakan backend MockAPI untuk data Poli:
- **Base URL**: `https://68f060070b966ad50032b145.mockapi.io/poli`
- **Endpoints**:
  - `GET /poli` : Mengambil seluruh data poli
  - `GET /poli/:id` : Mengambil detail data poli
  - `POST /poli` : Menambahkan poli baru
  - `PUT /poli/:id` : Memperbarui data poli
  - `DELETE /poli/:id` : Menghapus data poli

---

## 👤 Penulis

Dibuat oleh **[Luthfi](https://github.com/Luthfi-1012)**

---

## 📄 Lisensi

Proyek ini dilisensikan di bawah lisensi [MIT](LICENSE).

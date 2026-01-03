# Adopsi Pohon - Flutter Application

Aplikasi adopsi pohon dengan kalkulator emisi dan peta lokasi yang dirancang untuk semua kalangan usia.

## Fitur Utama

### 🌳 Kalkulator Emisi Karbon
- Hitung jejak karbon dari aktivitas sehari-hari
- Kategori: Transportasi, Rumah Tangga, dan Konsumsi
- Rekomendasi pohon berdasarkan emisi yang dihasilkan
- Saran personal untuk mengurangi emisi

### 🌲 Daftar Pohon Lengkap
- Informasi detail tentang setiap pohon
- Foto pohon berkualitas tinggi
- Harga dan ketersediaan real-time
- Kategori pohon (Keras, Cepat Tumbuh, Pantai, Rindang)
- Manfaat lingkungan dan kesehatan

### 🗺️ Peta Lokasi Interaktif
- Integrasi OpenStreetMap
- Lokasi pohon dari data Perhutani
- Filter berdasarkan kategori pohon
- Navigasi langsung ke lokasi

### 👤 Profil Pengguna
- Tracking dampak positif
- Riwayat adopsi pohon
- Sistem pencapaian dan reward
- Statistik lingkungan personal

## Teknologi yang Digunakan

- **Flutter** - Framework cross-platform
- **OpenStreetMap** - Peta interaktif
- **Google Fonts** - Tipografi modern
- **Lottie Animations** - Animasi interaktif
- **Cached Network Image** - Optimasi gambar
- **Shared Preferences** - Penyimpanan lokal

## Struktur Proyek

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/                   # Data models
│   ├── tree_model.dart      # Model data pohon
│   └── emission_model.dart  # Model data emisi
├── services/                 # Business logic
│   └── tree_service.dart    # Service untuk data pohon dan emisi
├── screens/                  # UI Screens
│   ├── home_screen.dart     # Halaman beranda
│   ├── emission_calculator_screen.dart # Kalkulator emisi
│   ├── tree_list_screen.dart # Daftar pohon
│   ├── map_screen.dart      # Peta lokasi
│   └── profile_screen.dart  # Profil pengguna
└── widgets/                  # Reusable UI components
    ├── emission_result_dialog.dart # Dialog hasil kalkulasi
    └── tree_detail_dialog.dart     # Detail pohon
```

## Cara Menjalankan

1. Pastikan Flutter sudah terinstall
2. Clone repository ini
3. Jalankan `flutter pub get` untuk install dependencies
4. Jalankan `flutter run` untuk memulai aplikasi

## Fitur Unggulan

### 🎯 User-Friendly untuk Semua Usia
- Interface yang sederhana dan intuitif
- Font yang mudah dibaca
- Animasi yang menarik namun tidak mengganggu
- Warna kontras tinggi untuk aksesibilitas

### 🎮 Interaktif dan Menyenangkan
- Animasi smooth dan responsif
- Gamification dengan sistem pencapaian
- Feedback visual untuk setiap aksi
- Micro-interactions yang menarik

### 📊 Data Perhutani Terintegrasi
- Data pohon resmi dari Perhutani
- Lokasi akurat dengan koordinat GPS
- Informasi ketersediaan real-time
- ID Perhutani untuk tracking

### 🌍 Dampak Lingkungan
- Kalkulasi emisi akurat berdasarkan faktor emisi Indonesia
- Rekomendasi pohon yang tepat
- Tracking dampak positif pengguna
- Edukasi tentang lingkungan

## Kontribusi

Proyek ini dikembangkan sebagai bagian dari komitmen untuk pelestarian lingkungan dan edukasi masyarakat tentang pentingnya penghijauan.

## Lisensi

© 2024 Adopsi Pohon. All rights reserved.
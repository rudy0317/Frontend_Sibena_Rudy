
# SIBENA (Sistem Informasi Bencana Nasional)

SIBENA adalah aplikasi **monitoring bencana berbasis Flutter Web** yang dirancang untuk menampilkan informasi kebencanaan secara ringkas, visual, dan mudah dipahami.
Aplikasi ini dikembangkan sebagai **tugas Ujian Akhir Semester (UAS)**.
Identitas:
Nama: Rudy
NPM: 2310010148
Mata Kuliah: PBO 2

Aplikasi berfokus pada penyajian data bencana dalam bentuk dashboard visual yang menampilkan indikator utama, peta statis, dan daftar kejadian terbaru.

---

## 🎯 Tujuan Aplikasi
- Menyajikan data bencana secara terpusat
- Menampilkan indikator utama kebencanaan (KPI)
- Memberikan gambaran kondisi terkini melalui dashboard visual
- Melatih implementasi Flutter Web pada studi kasus nyata

---

## 🛠 Teknologi yang Digunakan
- **Flutter Web**
- **Dart**
- Database (sebagai sumber data bencana)
- Static Map (visualisasi lokasi bencana)

---

## ✨ Fitur Utama

### 1. Splash Screen
- Menampilkan logo **SIBENA**
- Dilengkapi watermark aplikasi
- Ditampilkan saat aplikasi pertama kali dijalankan

### 2. Dashboard
Dashboard berfungsi sebagai halaman utama yang menampilkan ringkasan kondisi kebencanaan.

Isi dashboard meliputi:
- **KPI (Key Performance Indicator)**
  Contoh:
  - Total kejadian bencana
  - Jumlah wilayah terdampak
  - Jumlah korban (jika tersedia)
- **Static Map**
  - Visualisasi sebaran lokasi bencana
- **Recent List**
  - Daftar kejadian bencana terbaru
  - Ditampilkan secara ringkas dan informatif

### 3. Data Dinamis
- Data diambil dari **database**
- Informasi ditampilkan secara terstruktur sesuai data yang tersedia

---

## 📂 Struktur Aplikasi (Umum)

```text
lib/
├── main.dart
├── features/
│   ├── dashboard/
│   ├── bencana/
├── shared/
│   ├── widgets/
│   ├── theme/
├── splash/
# Aplikasi Manajemen User (Flutter)

Aplikasi mobile sederhana berbasis Flutter yang mendemonstrasikan sistem Login Admin, Manajemen Data User (CRUD Sederhana), dan Penyimpanan Lokal.

Proyek ini dikembangkan sebagai latihan pemahaman navigasi (Routing), State Management dasar, dan penggunaan `SharedPreferences` untuk menyimpan data yang kompleks.

## 📸 Screenshot Aplikasi

| <img src="image/1.png" /> | <img src="image/2.png" /> | <img src="image/3.png" /> | <img src="image/4.png"> |

## 📋 Fitur Utama

* **Sistem Login:** Validasi username dan password (Admin/123).
* **Dashboard Interaktif:** Menampilkan total pegawai dan daftar pegawai.
* **Manajemen User (CRUD):**
    * **Create:** Menambah user baru (Nama & Jabatan) via popup dialog.
    * **Read:** Menampilkan list user yang tersimpan dari memori.
    * **Delete:** Menghapus user dari daftar dengan tombol sampah.
* **Penyimpanan JSON:** Mengonversi data List menjadi JSON String agar bisa disimpan di `SharedPreferences`.
* **Logout:** Menghapus sesi login.

## ⚙️ Penjelasan Teknis (Bedah Kode)

Bagian terpenting dari kode ini adalah bagaimana **Data List User** disimpan, karena `SharedPreferences` hanya bisa menyimpan Teks (String), Angka, dan Boolean, tidak bisa menyimpan List/Array secara langsung.

### 1. Logika Penyimpanan (JSON Encoding)
Di file `dashboard_page.dart`, menggunakan library `dart:convert`.
* Saat menyimpan data, List User diubah menjadi teks panjang (JSON String) menggunakan `jsonEncode`.
    ```dart
    // List User -> Diubah jadi Teks JSON -> Disimpan
    await prefs.setString('user_database', jsonEncode(_userList));
    ```

### 2. Logika Pengambilan Data (JSON Decoding)
* Saat aplikasi dibuka (`initState`), mengambil teks JSON tadi, lalu mengubahnya kembali menjadi List agar bisa ditampilkan di layar.
    ```dart
    // Ambil Teks JSON -> Diubah balik jadi List -> Masuk ke Variabel
    _userList = List<Map<String, dynamic>>.from(jsonDecode(storedUsers));
    ```

### 3. Struktur Data
Data user disimpan dalam bentuk `List<Map>`, contoh strukturnya:
```dart
[
  {'name': 'Budi', 'role': 'Staff'},
  {'name': 'Siti', 'role': 'Kasir'}
]
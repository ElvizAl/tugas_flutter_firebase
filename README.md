# Tugas Flutter — Firebase Authentication dan Notifikasi

| Identitas | Keterangan |
| --- | --- |
| Nama | Elvis Al Amsory |
| NIM | 1124160108 |
| Kelas | TI SE M |

Aplikasi Android `belajar1` menggunakan Flutter dan Firebase. Pengguna masuk dengan email dan kata sandi melalui Firebase Authentication. Aplikasi menerima notifikasi dari Firebase Cloud Messaging (FCM), baik secara langsung maupun yang dikirim dari backend (`POST /api/notifications`), dan membuka halaman **Detail Notifikasi** saat notifikasi diketuk.

## Cara menjalankan

Jalankan perintah berikut dari folder proyek dengan emulator Android aktif atau perangkat Android terhubung.

```powershell
flutter pub get
flutter run
```

Masuk dengan akun yang terdaftar di Firebase Authentication. Izinkan notifikasi jika Android meminta izin.

## Screenshot hasil

### Halaman login

![Halaman login](login.png)

### Halaman utama

![Halaman utama](home.png)

### Notifikasi masuk

![Notifikasi masuk](notifikasi.png)

### Detail notifikasi

![Halaman detail notifikasi](detail%20nofikasi.png)

### Pengiriman notifikasi dari backend

![Pengiriman notifikasi dari backend](backend.png)

### Notifikasi masuk dari backend

![Notifikasi masuk dari backend](notif%20dari%20backend.png)

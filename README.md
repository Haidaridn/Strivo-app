# STRIVO

Frontend Flutter untuk aplikasi aktivitas sehat sesuai [PRD](docs/PRD.md). Seluruh program, artikel, notifikasi, dan autentikasi bersifat demonstrasi lokal; tidak ada backend.

## Menjalankan

```sh
flutter run
```

Pada penggunaan pertama, selesaikan atau lewati onboarding. Untuk menjelajahi data contoh 14 hari, masuk dengan `demo@strivo.app` dan password bebas minimal enam karakter. Password tidak disimpan. Pendaftaran akun baru memulai riwayat kosong.

## Struktur

- `lib/core`: tema dan state aplikasi yang disimpan secara lokal.
- `lib/data`: katalog program, gerakan, artikel, dan tantangan.
- `lib/features`: layar autentikasi, tab utama, sesi, Explore, progres, kalender, profil.
- `lib/shared`: komponen UI bersama.
- `android` dan `ios`: kanal penyimpanan lokal bawaan platform.

## Pemeriksaan

```sh
flutter analyze --no-pub
flutter test --no-pub
flutter build apk --debug --no-pub
```

Penyimpanan persisten didukung pada Android dan iOS. Platform desktop/web hanya menampilkan state selama aplikasi terbuka. Materi olahraga adalah contoh UI yang perlu ditinjau sebelum digunakan sebagai panduan nyata.

Font Plus Jakarta Sans berasal dari [Google Fonts](https://github.com/google/fonts/tree/main/ofl/plusjakartasans) dan menggunakan lisensi pada `assets/fonts/OFL.txt`.

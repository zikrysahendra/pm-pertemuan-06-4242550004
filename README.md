# Jelajah Sumut — Panduan Wisata Sumatera Utara

Jelajah Sumut merupakan aplikasi Flutter yang menyediakan informasi destinasi wisata di Sumatera Utara. Aplikasi ini dirancang dengan layout responsif agar nyaman digunakan pada ponsel, tablet, maupun layar lebar.

## 1. Identitas

- **Nama:** M. Zikry Sahendra Chan
- **NIM:** 4242550004
- **Kelas:** PSIK - 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 6

## 2. Fitur Aplikasi

- Menampilkan enam destinasi wisata Sumatera Utara.
- Menampilkan nama, kabupaten/kota, kategori, deskripsi, dan informasi tiket.
- Menyediakan fitur penandaan destinasi favorit.
- Menampilkan halaman detail setiap destinasi.
- Menangani ID destinasi yang tidak ditemukan.
- Mendukung tampilan responsif pada ponsel, tablet, dan layar lebar.
- Menggunakan NavigationBar dan NavigationRail sesuai lebar layar.

## 3. Struktur Proyek

```text
tugas_rutin_6_wisata_sumut/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── destinasi.dart
│   ├── data/
│   │   └── data_destinasi.dart
│   ├── router/
│   │   └── app_router.dart
│   ├── screens/
│   │   ├── kerangka_halaman.dart
│   │   ├── halaman_daftar.dart
│   │   ├── halaman_favorit.dart
│   │   ├── halaman_detail.dart
│   │   └── halaman_tidak_ditemukan.dart
│   └── widgets/
│       └── kartu_destinasi.dart
├── screenshots/
├── test/
├── pubspec.yaml
└── README.md
```

## 4. Screenshot Pengujian Responsif

Pengujian dilakukan pada beberapa ukuran viewport untuk memastikan susunan halaman dan navigasi menyesuaikan ruang yang tersedia.

### A. Tampilan Ponsel

**Halaman Daftar**

![Daftar wisata pada ponsel](screenshots/daftar-ponsel.png)

**Halaman Detail**

![Detail wisata pada ponsel](screenshots/detail-ponsel.png)

### B. Tampilan Tablet

**Halaman Daftar**

![Daftar wisata pada tablet](screenshots/daftar-tablet.png)

**Halaman Detail**

![Detail wisata pada tablet](screenshots/detail-tablet.png)

### C. Tampilan Layar Lebar

![Daftar wisata pada layar lebar](screenshots/daftar-layar-lebar.png)

## 5. Penjelasan Keputusan Layout Responsif

Aplikasi Jelajah Sumut menggunakan beberapa breakpoint agar tampilan menyesuaikan ukuran layar. Pada halaman daftar, `LayoutBuilder` menentukan dua kolom untuk lebar di bawah 600 dp, tiga kolom untuk lebar 600–839 dp, dan empat kolom mulai 840 dp. `LayoutBuilder` dipilih karena dapat membaca constraint lebar yang benar-benar tersedia bagi grid, sehingga jumlah kolom tetap sesuai meskipun ruang aplikasi berkurang akibat komponen navigasi. Pada kerangka navigasi, batas 840 dp digunakan untuk memilih `NavigationBar` pada layar yang lebih sempit dan `NavigationRail` pada layar yang lebih lebar. Halaman detail menggunakan breakpoint 700 dp: susunan vertikal diterapkan di bawah batas tersebut, sedangkan susunan berdampingan digunakan mulai 700 dp. `LayoutBuilder` juga dipilih pada halaman detail karena keputusan susunan bergantung pada ruang konten, bukan hanya ukuran layar keseluruhan. `MediaQuery` tidak digunakan karena kebutuhan layout setiap bagian lebih tepat ditentukan dari constraint lokal. Pengujian dilakukan pada rentang 360–1280 dp untuk memeriksa penyesuaian grid, navigasi, dan detail serta menghindari overflow.

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter SDK telah terpasang. Jalankan perintah berikut pada direktori proyek:

```bash
flutter pub get
flutter run
```

Untuk memeriksa kode:

```bash
flutter analyze
```

## 7. Dependency

Aplikasi ini menggunakan package:

- `go_router` untuk pengelolaan navigasi dan path parameter.

## 8. Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu untuk memahami konsep layout responsif Flutter, menyusun struktur widget, membantu implementasi navigasi, serta menyusun dokumentasi. Penyesuaian program, pengujian pada berbagai ukuran layar, dan verifikasi hasil dilakukan secara langsung oleh mahasiswa.
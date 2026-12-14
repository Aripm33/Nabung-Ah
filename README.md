# Nabung AH – Savings Goal Tracker

Aplikasi Android untuk mencatat target tabungan (Nabung Biasa dan Nabung Berkala), setoran dan penarikan, serta progres setiap target. Aplikasi berjalan offline, tanpa akun, dan menyimpan data di perangkat.

Tugas kelompok mata kuliah Pengembangan Aplikasi Mobile. Acuan lengkap ada di folder [`docs/`](docs/).

| Dokumen | Isi |
|---|---|
| `docs/Dokumen Perencanaan Proyek Nabung.pdf` | Ruang lingkup, aturan bisnis, database, keputusan yang dikunci |
| `docs/Pembagian Tugas Nabung.pdf` | Tugas per anggota dan jadwal harian |
| `docs/PRD Nabung v2.2.pdf` | Product Requirements Document |
| `docs/Wireframe Nabung.pdf` | Wireframe layar |

## Persyaratan

- Flutter stable 3.35 atau lebih baru (Dart 3.9+)
- Android Studio / Android SDK
- HP atau emulator Android 7.0 (API 24) ke atas. Disarankan Android 13+ untuk menguji izin notifikasi.
- Android NDK 28.2.13676358: Android Studio → Settings → Android SDK → SDK Tools →
  centang "Show package details" → NDK (Side by side) → 28.2.13676358 → Apply
- Emulator LDPlayer: aktifkan Settings → Other settings → ADB debugging → Open local connection, lalu
  `adb connect 127.0.0.1:5555` (adb ada di `%LOCALAPPDATA%\Android\Sdk\platform-tools`)

## Setup pertama (sekali saja, oleh Anggota 1)

Repository awal belum berisi folder `android/` dan daftar dependensi. Keduanya dibuat oleh skrip setup agar versinya cocok dengan Flutter yang terpasang.

```bash
# macOS / Linux
bash tool/setup.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File tool\setup.ps1
```

Skrip menjalankan `flutter create` untuk platform Android (`com.nabungah.nabung`), menambahkan paket (provider, sqflite, path, shared_preferences, intl, image_picker, flutter_lints), lalu `flutter analyze` dan `flutter test`. Setelah berhasil, commit hasilnya ke `main`.

Paket notifikasi (`flutter_local_notifications`, `timezone`, `flutter_timezone`) sengaja ditambahkan Kamis bersama konfigurasi desugaring Android. Lihat catatan di `lib/services/reminder_service.dart`.

## Menjalankan aplikasi (semua anggota)

```bash
git clone <url-repo>
cd nabung
flutter pub get
flutter run
```

Menjalankan test:

```bash
flutter test
```

Test `GoalCalculator` masih di-skip sampai perhitungannya dikerjakan. Hapus `skip` di `test/logic/goal_calculator_test.dart` setelah selesai.

## Struktur proyek

```
lib/
├── main.dart                 Inisialisasi dan daftar Provider
├── app.dart                  MaterialApp, tema, bahasa
├── core/
│   ├── constants/            Konstanta aturan bisnis yang dikunci
│   ├── routes/               Nama rute (nomor layar mengikuti PRD)
│   └── theme/                Palet warna wireframe dan ThemeData
├── data/                     [Anggota 1] lapisan Data
│   ├── database/             SQLite skema v1 + onUpgrade
│   ├── models/               Goal, Transaction, AppSettings, enum, mata uang, negara
│   └── repositories/         Kontrak repository + implementasi SQLite/SharedPreferences
├── logic/                    [Anggota 1] GoalCalculator (Business Logic)
├── services/                 [Anggota 1] Pengingat lokal
├── providers/                [Anggota 2] State dengan Provider
├── l10n/                     [Anggota 2] ARB Bahasa Indonesia (template) dan English
└── ui/                       [Anggota 2] lapisan Presentation
    ├── dialogs/              03 Pilih Jenis, 09 Tambah Tabungan, 10 Edit Transaksi
    ├── screens/              01–02 Beranda, 04–05 Form, 07–08 Detail, 11 Riwayat, 12 Pengaturan, 13 Arsip
    └── widgets/              Komponen bersama
test/
├── data/                     Test model dan pengaturan
└── logic/                    Test perhitungan (kasus dari PRD)
```

Bagian yang belum dikerjakan ditandai `TODO(Anggota N, Hari)`.

## Aturan kerja

1. Aturan bisnis hanya di `lib/logic` dan repository, tidak di widget.
2. Warna dari `AppColors`/tema, tidak ditulis langsung. Semua teks lewat ARB (`lib/l10n`).
3. Perubahan model, skema, atau interface repository harus disepakati berdua.
4. `main` harus selalu bisa dijalankan. Setiap fitur di branch `feat/...`, di-merge setiap malam setelah saling review.
5. Tidak menambah fitur atau paket di luar ruang lingkup yang dikunci.
6. Keystore dan `key.properties` tidak diunggah (sudah ada di `.gitignore`).

Alur branch harian:

```bash
git checkout main && git pull
git checkout -b feat/nama-fitur
# ... kerjakan, commit bertahap ...
git push -u origin feat/nama-fitur
# buka Pull Request ke main, minta review anggota lain
```

## Batasan aplikasi

Nabung hanya alat pencatatan. Aplikasi tidak terhubung ke rekening bank, tidak melakukan transfer, dan belum memiliki backup. Data dapat hilang bila aplikasi dihapus atau datanya dibersihkan.

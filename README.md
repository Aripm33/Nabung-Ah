# Nabung Ah – Savings Goal Tracker

Aplikasi Android untuk mencatat target tabungan, setoran dan penarikan, serta progres tiap target. Aplikasi berjalan offline, tanpa akun, dan semua data disimpan di perangkat (SQLite).

Tugas kelompok mata kuliah Pengembangan Aplikasi Mobile.

## Tim

| Anggota | Nama / NIM | Peran |
|---|---|---|
| Anggota 1 | [Arip Munandar] / [1247050094] | Data, logika bisnis, pengingat, review PR |
| Anggota 2 | [Athar Abdullah] / [1247050049] | UI, Provider, lokalisasi, splash |

## Fitur

- **Dua jenis target:** Nabung Biasa dan Nabung Berkala (harian, mingguan, bulanan), dengan setoran awal opsional dan foto target.
- **Transaksi:** setor, tarik, dan edit, termasuk tanggal mundur. Validasi dijalankan di lapisan logika:
  - saldo tidak boleh minus di urutan tanggal mana pun;
  - setoran ke target yang sudah tercapai diblokir.
- **Progres:** saldo, sisa, dan persen (maksimal 99% sebelum target tercapai). Target pindah otomatis dari tab Berjalan ke Selesai.
- **Arsip:** target bisa diarsipkan lalu diaktifkan kembali ke tab asalnya. Hapus target ikut menghapus transaksi dan fotonya.
- **Riwayat transaksi:** per target, dengan tombol "Lihat semua".
- **Pengingat lokal** untuk Nabung Berkala, termasuk permintaan izin notifikasi (Android 13+) dan petunjuk saat izin ditolak.
- **Dua bahasa:** Bahasa Indonesia dan English, plus pengaturan mata uang.

## Dokumen

| Dokumen | Isi |
|---|---|
| `docs/Dokumen Perencanaan Proyek Nabung.pdf` | Ruang lingkup, aturan bisnis, database, keputusan yang dikunci |
| `docs/Pembagian Tugas Nabung.pdf` | Tugas per anggota dan jadwal harian |
| `docs/PRD Nabung v2.2.pdf` | Product Requirements Document |
| `docs/Wireframe Nabung.pdf` | Wireframe layar |
| `docs/logo_notif_source.png` | Sumber ikon notifikasi (siluet logo, latar transparan) |

## Persyaratan

- Flutter stable 3.50 atau lebih baru (Dart 3.14+)
- Android SDK (compileSdk 37)
- HP atau emulator Android 7.0 (API 24) ke atas. Dialog izin notifikasi hanya muncul di Android 13+.
- Android NDK 28.2.13676358: Android Studio → Settings → Android SDK → SDK Tools →
  centang "Show package details" → NDK (Side by side) → 28.2.13676358 → Apply

## Menjalankan aplikasi

```bash
git clone https://github.com/Aripm33/Nabung-Ah.git
cd Nabung-Ah
flutter pub get
flutter run
```

Menjalankan analisis dan test:

```bash
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test
```

### Emulator LDPlayer

1. Aktifkan Settings → Other settings → ADB debugging → Open local connection.
2. Sambungkan:
   ```powershell
   $env:Path += ";$env:LOCALAPPDATA\Android\Sdk\platform-tools"
   adb connect 127.0.0.1:5555
   flutter devices
   ```
3. LDPlayer bisa muncul sebagai `127.0.0.1:5555` atau `emulator-5554`. Keduanya perangkat yang sama, jadi pilih salah satu dengan `-d`.

## Build APK release

Keystore dan `key.properties` **tidak** ada di repository (sudah di `.gitignore`). Minta file keystore ke Ketua lewat jalur pribadi.

1. Buat `android/key.properties`:
   ```properties
   storePassword=...
   keyPassword=...
   keyAlias=upload
   storeFile=C:/Users/NAMA_USER/upload-keystore.jks
   ```
   Pakai garis miring `/` pada path.
2. Build:
   ```bash
   flutter build apk --release
   ```
   Hasilnya ada di `build/app/outputs/flutter-apk/app-release.apk`.

Tanpa `key.properties`, build release akan gagal, tetapi `flutter run` (debug) tetap berjalan normal.

## Struktur proyek

```
lib/
├── main.dart                 Inisialisasi dan daftar Provider
├── app.dart                  MaterialApp, tema, bahasa
├── core/
│   ├── constants/            Konstanta aturan bisnis yang dikunci
│   ├── routes/               Nama rute (nomor layar mengikuti PRD)
│   ├── theme/                Palet warna wireframe dan ThemeData
│   └── utils/                Format uang dan tanggal
├── data/
│   ├── database/             SQLite skema v1 + onUpgrade
│   ├── demo/                 Repository data demo (untuk pengembangan UI)
│   ├── models/               Goal, Transaction, AppSettings, enum, mata uang, negara
│   ├── repositories/         Kontrak repository + implementasi SQLite/SharedPreferences
│   └── photo_storage.dart    Penyimpanan foto target
├── logic/                    GoalCalculator, GoalSummary, TransactionRules
├── services/                 Pengingat lokal (ReminderService)
├── providers/                GoalProvider, SettingsProvider
├── l10n/                     ARB Bahasa Indonesia (template) dan English
└── ui/
    ├── dialogs/              03 Pilih Jenis, 09 Tambah Tabungan, 10 Edit Transaksi
    ├── screens/              01–02 Beranda, 04–05 Form, 07–08 Detail, 11 Riwayat, 12 Pengaturan, 13 Arsip
    └── widgets/              Komponen bersama
test/
├── data/                     Test model dan pengaturan
└── logic/                    Test perhitungan dan aturan transaksi (kasus dari PRD)
```

Arsitektur: **UI → Provider → Logika → Repository**. Aturan bisnis hanya ada di `lib/logic` dan repository.

## Aturan kerja

1. Aturan bisnis hanya di `lib/logic` dan repository, tidak di widget.
2. Warna diambil dari `AppColors`/tema, tidak ditulis langsung. Semua teks lewat ARB (`lib/l10n`).
3. Perubahan model, skema, atau interface repository harus disepakati berdua.
4. `main` harus selalu bisa dijalankan. Setiap fitur dikerjakan di branch `feat/...` dan di-merge lewat Pull Request setelah di-review.
5. Tidak menambah fitur atau paket di luar ruang lingkup yang dikunci.
6. Keystore dan `key.properties` tidak diunggah.

```bash
git checkout main && git pull
git checkout -b feat/nama-fitur
# kerjakan, commit bertahap
git push -u origin feat/nama-fitur
# buka Pull Request ke main, minta review anggota lain
```

## Catatan teknis

- **Pengingat** memakai jadwal *inexact* (tanpa izin exact alarm), jadi notifikasi bisa muncul beberapa menit dari jam yang diatur. Pengingat bulanan dijadwalkan 12 bulan ke depan. Tanggal 29–31 jatuh di hari terakhir bulan yang lebih pendek.
- **Ikon notifikasi** ada di `android/app/src/main/res/drawable-*/ic_stat_nabung.png` dan dijaga dari penghapusan saat build release oleh `res/raw/keep.xml`.
- **Sync Gradle di Android Studio** bisa gagal dengan pesan *"this and base files have different roots"* bila proyek berada di drive berbeda dari Pub cache (misalnya D: dan C:). Ini hanya memengaruhi Android Studio. `flutter run` dan `flutter build` tetap berjalan.

## Batasan aplikasi

Nabung Ah hanya alat pencatatan. Aplikasi tidak terhubung ke rekening bank, tidak melakukan transfer, dan belum memiliki backup. Data dapat hilang bila aplikasi dihapus atau datanya dibersihkan.
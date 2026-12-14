#!/usr/bin/env bash
# Setup awal proyek Nabung. Jalankan SEKALI oleh satu anggota (Anggota 1),
# lalu commit hasilnya. Anggota lain cukup clone dan menjalankan `flutter pub get`.
#
# Yang dilakukan:
#   1. Membuat folder android/ (tanpa menimpa file yang sudah ada di lib/).
#   2. Menambahkan dependensi dengan versi yang cocok dengan Flutter terpasang.
#   3. Menjalankan analisis dan unit test.
set -euo pipefail
cd "$(dirname "$0")/.."

flutter --version

flutter create --org com.nabungah --project-name nabung --platforms android .

# File contoh bawaan flutter create tidak dipakai.
rm -f test/widget_test.dart

flutter pub add provider sqflite path shared_preferences intl:any image_picker
flutter pub add dev:flutter_lints

flutter pub get
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test

echo
echo "Setup selesai. Periksa perubahan dengan 'git status', lalu commit:"
echo "  git add . && git commit -m \"chore: setup android dan dependensi\""

# Setup awal proyek Nabung untuk Windows (PowerShell).
# Jalankan SEKALI oleh satu anggota (Anggota 1), lalu commit hasilnya.
#   powershell -ExecutionPolicy Bypass -File tool\setup.ps1
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

flutter --version

flutter create --org com.nabungah --project-name nabung --platforms android .
if ($LASTEXITCODE -ne 0) { exit 1 }

# File contoh bawaan flutter create tidak dipakai.
Remove-Item -ErrorAction SilentlyContinue test\widget_test.dart

flutter pub add provider sqflite path shared_preferences intl:any image_picker
if ($LASTEXITCODE -ne 0) { exit 1 }
flutter pub add dev:flutter_lints
if ($LASTEXITCODE -ne 0) { exit 1 }

flutter pub get
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test

Write-Host ''
Write-Host "Setup selesai. Periksa perubahan dengan 'git status', lalu commit:"
Write-Host '  git add .; git commit -m "chore: setup android dan dependensi"'

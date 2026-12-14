import '../data/models/goal.dart';

/// Pengingat lokal Nabung Berkala (FR-10). Pemilik: Anggota 1, dikerjakan Kamis.
///
/// Ketentuan yang sudah dikunci:
/// - Jadwal inexact, tanpa izin exact alarm.
/// - Minta izin notifikasi Android 13+ saat saklar pertama kali diaktifkan;
///   bila ditolak, tampilkan petunjuk ke pengaturan handphone.
/// - Bulanan tanggal 29-31 jatuh di hari terakhir bulan yang lebih pendek.
/// - Berhenti saat target Selesai/diarsipkan, aktif lagi saat kembali Berjalan.
/// - Uji dengan jam 2-3 menit ke depan; jadwal bulanan cukup dibuktikan lewat log.
///
/// Paket belum ditambahkan supaya build Senin tidak gagal. Saat mulai (Kamis):
///   flutter pub add flutter_local_notifications timezone flutter_timezone
/// lalu aktifkan core library desugaring di android/app/build.gradle(.kts)
/// sesuai bagian "Android setup" di README paket flutter_local_notifications.
///
/// Belum dipanggil di mana pun sampai fitur ini dikerjakan.
class ReminderService {
  Future<void> init() async {
    // TODO(Anggota 1, Kamis): inisialisasi plugin notifikasi dan timezone.
  }

  Future<bool> requestPermission() {
    throw UnimplementedError('requestPermission');
  }

  Future<void> scheduleForGoal(Goal goal) {
    throw UnimplementedError('scheduleForGoal');
  }

  Future<void> cancelForGoal(int goalId) {
    throw UnimplementedError('cancelForGoal');
  }
}

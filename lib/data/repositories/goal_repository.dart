import '../models/enums.dart';
import '../models/goal.dart';

/// Kontrak GoalRepository (Dokumen Perencanaan 5.3).
/// Mengubah interface ini harus disepakati berdua.
abstract class GoalRepository {
  /// Daftar target dengan status tertentu, terbaru di atas (created_at DESC).
  Future<List<Goal>> getGoals(GoalStatus status);

  Future<Goal?> getGoal(int id);

  /// Menyimpan target baru. Bila [initialAmount] > 0, dicatat sebagai setoran
  /// pertama pada tanggal mulai, lalu status dihitung (bisa langsung Selesai).
  Future<Goal> createGoal(Goal goal, int initialAmount);

  /// Edit Target. Jenis dan mata uang tidak boleh berubah. Status dihitung ulang.
  Future<void> updateGoal(Goal goal);

  /// Arsip tanpa konfirmasi. Simpan status lama di archived_previous_status.
  Future<void> archiveGoal(int id);

  /// Kembalikan ke status sebelum diarsipkan.
  Future<void> restoreGoal(int id);

  /// Hanya dari halaman Arsip. Seluruh transaksi ikut terhapus.
  Future<void> deleteGoalPermanently(int id);
}

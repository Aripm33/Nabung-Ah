import '../database/app_database.dart';
import '../models/enums.dart';
import '../models/goal.dart';
import 'goal_repository.dart';

/// Implementasi SQLite untuk [GoalRepository]. Pemilik: Anggota 1.
class SqliteGoalRepository implements GoalRepository {
  SqliteGoalRepository(this._appDatabase);

  final AppDatabase _appDatabase;

  @override
  Future<List<Goal>> getGoals(GoalStatus status) async {
    final db = await _appDatabase.database;
    final rows = await db.query(
      AppDatabase.goalsTable,
      where: 'status = ?',
      whereArgs: [status.name],
      orderBy: 'created_at DESC',
    );
    return rows.map(Goal.fromMap).toList();
  }

  @override
  Future<Goal?> getGoal(int id) async {
    final db = await _appDatabase.database;
    final rows = await db.query(
      AppDatabase.goalsTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : Goal.fromMap(rows.first);
  }

  @override
  Future<Goal> createGoal(Goal goal, int initialAmount) {
    // TODO(Anggota 1, Selasa): insert goal + setoran awal (bila > 0) dalam
    // satu db.transaction, lalu tentukan status dengan GoalCalculator.
    throw UnimplementedError('createGoal');
  }

  @override
  Future<void> updateGoal(Goal goal) {
    // TODO(Anggota 1, Kamis): Edit Target + hitung ulang status (FR-08).
    throw UnimplementedError('updateGoal');
  }

  @override
  Future<void> archiveGoal(int id) {
    // TODO(Anggota 1, Kamis): status -> archived, simpan status lama.
    throw UnimplementedError('archiveGoal');
  }

  @override
  Future<void> restoreGoal(int id) {
    // TODO(Anggota 1, Kamis): kembalikan archived_previous_status lalu kosongkan.
    throw UnimplementedError('restoreGoal');
  }

  @override
  Future<void> deleteGoalPermanently(int id) {
    // TODO(Anggota 1, Kamis): hapus goal; transaksi ikut terhapus (ON DELETE CASCADE).
    throw UnimplementedError('deleteGoalPermanently');
  }
}

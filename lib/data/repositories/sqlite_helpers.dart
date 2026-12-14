import 'package:sqflite/sqflite.dart' hide Transaction;

import '../../logic/goal_calculator.dart';
import '../database/app_database.dart';
import '../models/goal.dart';
import '../models/transaction.dart';

/// Fungsi bantu yang dipakai kedua repository SQLite. Menerima
/// [DatabaseExecutor] supaya bisa dipanggil di dalam `db.transaction(...)`.
class SqliteHelpers {
  SqliteHelpers._();

  static Future<Goal?> loadGoal(DatabaseExecutor db, int id) async {
    final rows = await db.query(
      AppDatabase.goalsTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : Goal.fromMap(rows.first);
  }

  static Future<List<Transaction>> loadTransactions(
      DatabaseExecutor db, int goalId) async {
    final rows = await db.query(
      AppDatabase.transactionsTable,
      where: 'goal_id = ?',
      whereArgs: [goalId],
    );
    return rows.map(Transaction.fromMap).toList();
  }

  /// Hitung ulang status target dari saldonya lalu simpan bila berubah.
  /// Target yang diarsipkan tetap archived.
  static Future<void> refreshGoalStatus(
    DatabaseExecutor db,
    int goalId,
    GoalCalculator calculator,
  ) async {
    final goal = await loadGoal(db, goalId);
    if (goal == null) return;
    final balance = calculator.balance(await loadTransactions(db, goalId));
    final status = calculator.status(goal, balance);
    if (status == goal.status) return;
    await db.update(
      AppDatabase.goalsTable,
      {
        'status': status.name,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'id = ?',
      whereArgs: [goalId],
    );
  }
}

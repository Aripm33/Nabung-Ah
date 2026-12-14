import 'dart:io';

import '../../logic/goal_calculator.dart';
import '../../logic/transaction_rules.dart';
import '../database/app_database.dart';
import '../models/enums.dart';
import '../models/goal.dart';
import '../models/transaction.dart';
import 'goal_repository.dart';
import 'sqlite_helpers.dart';

/// Implementasi SQLite untuk [GoalRepository].
/// Setiap perubahan yang menyentuh lebih dari satu baris dijalankan dalam
/// satu transaksi database (db.transaction), jadi tidak ada data setengah jadi.
class SqliteGoalRepository implements GoalRepository {
  SqliteGoalRepository(this._appDatabase, {GoalCalculator? calculator})
      : _calculator = calculator ?? const GoalCalculator();

  final AppDatabase _appDatabase;
  final GoalCalculator _calculator;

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
    return SqliteHelpers.loadGoal(db, id);
  }

  @override
  Future<Goal> createGoal(Goal goal, int initialAmount) async {
    final db = await _appDatabase.database;
    final now = DateTime.now();
    final id = await db.transaction((txn) async {
      final map = goal.toMap()
        ..remove('id')
        ..['status'] = GoalStatus.active.name
        ..['archived_previous_status'] = null
        ..['created_at'] = now.millisecondsSinceEpoch
        ..['updated_at'] = now.millisecondsSinceEpoch;
      final goalId = await txn.insert(AppDatabase.goalsTable, map);

      // Tabungan awal dicatat sebagai setoran pertama pada tanggal mulai.
      if (initialAmount > 0) {
        final initial = Transaction(
          goalId: goalId,
          type: TransactionType.deposit,
          amount: initialAmount,
          transactionDate: TransactionRules.resolveDate(goal.startDate, now),
          createdAt: now,
          updatedAt: now,
        );
        await txn.insert(AppDatabase.transactionsTable, initial.toMap()..remove('id'));
      }
      await SqliteHelpers.refreshGoalStatus(txn, goalId, _calculator);
      return goalId;
    });
    return (await getGoal(id))!;
  }

  @override
  Future<void> updateGoal(Goal goal) async {
    final db = await _appDatabase.database;
    await db.transaction((txn) async {
      final existing = await SqliteHelpers.loadGoal(txn, goal.id!);
      if (existing == null) return;
      // Jenis, mata uang, status, dan waktu dibuat tidak berubah lewat Edit Target.
      final map = goal.toMap()
        ..remove('id')
        ..['type'] = existing.type.name
        ..['currency_code'] = existing.currency.code
        ..['status'] = existing.status.name
        ..['archived_previous_status'] = existing.archivedPreviousStatus?.name
        ..['created_at'] = existing.createdAt.millisecondsSinceEpoch
        ..['updated_at'] = DateTime.now().millisecondsSinceEpoch;
      await txn.update(
        AppDatabase.goalsTable,
        map,
        where: 'id = ?',
        whereArgs: [goal.id],
      );
      // Nominal target bisa berubah, jadi status dihitung ulang (FR-08).
      await SqliteHelpers.refreshGoalStatus(txn, goal.id!, _calculator);
    });
  }

  @override
  Future<void> archiveGoal(int id) async {
    final db = await _appDatabase.database;
    await db.transaction((txn) async {
      final goal = await SqliteHelpers.loadGoal(txn, id);
      if (goal == null || goal.status == GoalStatus.archived) return;
      await txn.update(
        AppDatabase.goalsTable,
        {
          'status': GoalStatus.archived.name,
          'archived_previous_status': goal.status.name,
          'updated_at': DateTime.now().millisecondsSinceEpoch,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    });
  }

  @override
  Future<void> restoreGoal(int id) async {
    final db = await _appDatabase.database;
    await db.transaction((txn) async {
      final goal = await SqliteHelpers.loadGoal(txn, id);
      if (goal == null || goal.status != GoalStatus.archived) return;
      final previous = goal.archivedPreviousStatus ?? GoalStatus.active;
      await txn.update(
        AppDatabase.goalsTable,
        {
          'status': previous.name,
          'archived_previous_status': null,
          'updated_at': DateTime.now().millisecondsSinceEpoch,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
      // Pastikan status masih cocok dengan saldo sekarang.
      await SqliteHelpers.refreshGoalStatus(txn, id, _calculator);
    });
  }

  @override
  Future<void> deleteGoalPermanently(int id) async {
    final db = await _appDatabase.database;
    final goal = await SqliteHelpers.loadGoal(db, id);
    await db.transaction((txn) async {
      // Transaksi ikut terhapus lewat ON DELETE CASCADE; dihapus eksplisit juga
      // supaya aman bila foreign key tidak aktif.
      await txn.delete(AppDatabase.transactionsTable,
          where: 'goal_id = ?', whereArgs: [id]);
      await txn.delete(AppDatabase.goalsTable, where: 'id = ?', whereArgs: [id]);
    });
    // Hapus file foto target (best effort).
    final photo = goal?.photoPath;
    if (photo != null) {
      try {
        final file = File(photo);
        if (file.existsSync()) await file.delete();
      } catch (_) {
        // Foto gagal dihapus tidak menggagalkan penghapusan target.
      }
    }
  }
}

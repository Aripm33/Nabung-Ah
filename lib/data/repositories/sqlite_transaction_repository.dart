import 'package:sqflite/sqflite.dart' hide Transaction;

import '../../logic/goal_calculator.dart';
import '../../logic/transaction_rules.dart';
import '../database/app_database.dart';
import '../models/enums.dart';
import '../models/transaction.dart';
import 'sqlite_helpers.dart';
import 'transaction_repository.dart';

/// Implementasi SQLite untuk [TransactionRepository]. Pemilik: Anggota 1.
/// Setiap perubahan transaksi dan pembaruan status target dijalankan dalam
/// satu transaksi database (`db.transaction`).
class SqliteTransactionRepository implements TransactionRepository {
  SqliteTransactionRepository(this._appDatabase, {GoalCalculator? calculator})
      : _calculator = calculator ?? const GoalCalculator();

  final AppDatabase _appDatabase;
  final GoalCalculator _calculator;

  @override
  Future<List<Transaction>> getTransactions(int goalId, {int? limit}) async {
    final db = await _appDatabase.database;
    final rows = await db.query(
      AppDatabase.transactionsTable,
      where: 'goal_id = ?',
      whereArgs: [goalId],
      orderBy: 'transaction_date DESC, created_at DESC',
      limit: limit,
    );
    return rows.map(Transaction.fromMap).toList();
  }

  @override
  Future<Transaction> addTransaction(Transaction tx) async {
    if (tx.amount <= 0) {
      throw ArgumentError.value(tx.amount, 'amount', 'Must be positive');
    }
    final db = await _appDatabase.database;
    return db.transaction((txn) async {
      final goal = await SqliteHelpers.loadGoal(txn, tx.goalId);
      if (goal == null) {
        throw StateError('Goal ${tx.goalId} not found');
      }
      if (tx.isDeposit && goal.status != GoalStatus.active) {
        throw const DepositNotAllowedException();
      }

      final existing = await SqliteHelpers.loadTransactions(txn, tx.goalId);
      TransactionRules.ensureNonNegative([...existing, tx]);

      final id = await txn.insert(
        AppDatabase.transactionsTable,
        tx.toMap()..remove('id'),
      );
      await SqliteHelpers.refreshGoalStatus(txn, tx.goalId, _calculator);
      return tx.copyWith(id: id);
    });
  }

  @override
  Future<void> updateTransaction(Transaction tx) async {
    final id = tx.id;
    if (id == null) return;
    if (tx.amount <= 0) {
      throw ArgumentError.value(tx.amount, 'amount', 'Must be positive');
    }
    final db = await _appDatabase.database;
    await db.transaction((txn) async {
      final existing = await _loadTransaction(txn, id);
      if (existing == null) return;

      // Hanya nominal dan tanggal yang boleh diubah (FR-06); catatan, jenis,
      // target, dan waktu dibuat dipertahankan dari data yang tersimpan.
      final updated = existing.copyWith(
        amount: tx.amount,
        transactionDate: tx.transactionDate,
        updatedAt: DateTime.now(),
      );

      final all = await SqliteHelpers.loadTransactions(txn, existing.goalId);
      final next = [
        for (final item in all)
          if (item.id == id) updated else item,
      ];
      TransactionRules.ensureNonNegative(next);

      await txn.update(
        AppDatabase.transactionsTable,
        {
          'amount': updated.amount,
          'transaction_date': updated.transactionDate.millisecondsSinceEpoch,
          'updated_at': updated.updatedAt.millisecondsSinceEpoch,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
      await SqliteHelpers.refreshGoalStatus(txn, existing.goalId, _calculator);
    });
  }

  @override
  Future<void> deleteTransaction(int id) async {
    final db = await _appDatabase.database;
    await db.transaction((txn) async {
      final existing = await _loadTransaction(txn, id);
      if (existing == null) return;

      final all = await SqliteHelpers.loadTransactions(txn, existing.goalId);
      final remaining = all.where((item) => item.id != id).toList();
      TransactionRules.ensureNonNegative(remaining);

      await txn.delete(
        AppDatabase.transactionsTable,
        where: 'id = ?',
        whereArgs: [id],
      );
      await SqliteHelpers.refreshGoalStatus(txn, existing.goalId, _calculator);
    });
  }

  static Future<Transaction?> _loadTransaction(
    DatabaseExecutor db,
    int id,
  ) async {
    final rows = await db.query(
      AppDatabase.transactionsTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : Transaction.fromMap(rows.first);
  }
}

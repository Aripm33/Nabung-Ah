import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/database/app_database.dart';
import 'package:nabung/data/models/currency.dart';
import 'package:nabung/data/models/enums.dart';
import 'package:nabung/data/models/goal.dart';
import 'package:nabung/data/models/transaction.dart';
import 'package:nabung/data/repositories/sqlite_goal_repository.dart';
import 'package:nabung/data/repositories/sqlite_transaction_repository.dart';
import 'package:nabung/logic/transaction_rules.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

/// Database in-memory sederhana untuk menguji logika SQLite repository
/// di VM Dart tanpa plugin native Android atau paket tambahan.
class _InMemoryDatabase implements sqflite.Database, sqflite.Transaction {
  final Map<String, List<Map<String, Object?>>> _tables = {
    AppDatabase.goalsTable: [],
    AppDatabase.transactionsTable: [],
  };
  final Map<String, int> _autoIds = {
    AppDatabase.goalsTable: 0,
    AppDatabase.transactionsTable: 0,
  };

  @override
  Future<T> transaction<T>(
    Future<T> Function(sqflite.Transaction txn) action, {
    bool? exclusive,
  }) async {
    final snapshot = {
      for (final entry in _tables.entries)
        entry.key: [for (final row in entry.value) Map<String, Object?>.of(row)],
    };
    final idSnapshot = Map<String, int>.of(_autoIds);
    try {
      return await action(this);
    } catch (_) {
      _tables
        ..clear()
        ..addAll(snapshot);
      _autoIds
        ..clear()
        ..addAll(idSnapshot);
      rethrow;
    }
  }

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    sqflite.ConflictAlgorithm? conflictAlgorithm,
  }) async {
    final rows = _tables[table]!;
    final nextId = (_autoIds[table] ?? 0) + 1;
    _autoIds[table] = nextId;
    final row = Map<String, Object?>.of(values);
    row['id'] ??= nextId;
    rows.add(row);
    return row['id'] as int;
  }

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    var rows = _tables[table]!
        .where((row) => _matches(row, where, whereArgs))
        .map((row) => Map<String, Object?>.of(row))
        .toList();

    if (orderBy != null && orderBy.isNotEmpty) {
      final clauses = orderBy.split(',').map((s) => s.trim()).toList();
      rows.sort((a, b) {
        for (final clause in clauses) {
          final parts = clause.split(RegExp(r'\s+'));
          final col = parts.first;
          final desc = parts.length > 1 && parts[1].toUpperCase() == 'DESC';
          final av = a[col] as Comparable<Object?>;
          final bv = b[col] as Comparable<Object?>;
          final cmp = desc ? bv.compareTo(av) : av.compareTo(bv);
          if (cmp != 0) return cmp;
        }
        return 0;
      });
    }

    if (limit != null && rows.length > limit) {
      rows = rows.take(limit).toList();
    }
    return rows;
  }

  @override
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    sqflite.ConflictAlgorithm? conflictAlgorithm,
  }) async {
    var count = 0;
    for (final row in _tables[table]!) {
      if (_matches(row, where, whereArgs)) {
        row.addAll(values);
        count++;
      }
    }
    return count;
  }

  @override
  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final rows = _tables[table]!;
    final before = rows.length;
    rows.removeWhere((row) => _matches(row, where, whereArgs));
    return before - rows.length;
  }

  bool _matches(
    Map<String, Object?> row,
    String? where,
    List<Object?>? whereArgs,
  ) {
    if (where == null) return true;
    final col = where.split('=').first.trim();
    return row[col] == whereArgs?.first;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeAppDatabase implements AppDatabase {
  final _db = _InMemoryDatabase();

  @override
  Future<sqflite.Database> get database async => _db;

  @override
  Future<void> close() async {}
}

Goal _sampleGoal({int target = 500000}) {
  final now = DateTime(2026, 8, 13);
  return Goal(
    name: 'Sepatu',
    type: GoalType.ordinary,
    targetAmount: target,
    currency: CurrencyCode.idr,
    startDate: now,
    colorValue: 0xFF00C3D0,
    createdAt: now,
    updatedAt: now,
  );
}

Transaction _tx({
  int? id,
  required int goalId,
  required TransactionType type,
  required int amount,
  required DateTime date,
  DateTime? createdAt,
  String? note,
}) {
  final created = createdAt ?? date;
  return Transaction(
    id: id,
    goalId: goalId,
    type: type,
    amount: amount,
    transactionDate: date,
    note: note,
    createdAt: created,
    updatedAt: created,
  );
}

void main() {
  late _FakeAppDatabase db;
  late SqliteGoalRepository goalRepo;
  late SqliteTransactionRepository txRepo;

  setUp(() {
    db = _FakeAppDatabase();
    goalRepo = SqliteGoalRepository(db);
    txRepo = SqliteTransactionRepository(db);
  });

  group('addTransaction (setor & tarik)', () {
    test('setor menambah transaksi, mengurutkan terbaru di atas, dan melengkapi target', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);

      final t1 = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 200000,
        date: DateTime(2026, 8, 14, 12),
        note: 'Awal',
      ));
      final t2 = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 300000,
        date: DateTime(2026, 8, 15, 12),
      ));

      expect(t1.id, isNotNull);
      expect(t2.id, isNotNull);

      final updatedGoal = await goalRepo.getGoal(goal.id!);
      expect(updatedGoal!.status, GoalStatus.completed);

      final all = await txRepo.getTransactions(goal.id!);
      expect(all.map((e) => e.id), [t2.id, t1.id]);

      final limited = await txRepo.getTransactions(goal.id!, limit: 1);
      expect(limited.length, 1);
      expect(limited.first.id, t2.id);
    });

    test('setor pada target yang sudah selesai ditolak dengan DepositNotAllowedException', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 500000);
      expect(goal.status, GoalStatus.completed);

      await expectLater(
        () => txRepo.addTransaction(_tx(
          goalId: goal.id!,
          type: TransactionType.deposit,
          amount: 100000,
          date: DateTime(2026, 8, 14, 12),
        )),
        throwsA(isA<DepositNotAllowedException>()),
      );

      final txs = await txRepo.getTransactions(goal.id!);
      expect(txs.length, 1);
    });

    test('setor pada target arsip ditolak dengan DepositNotAllowedException', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);
      await goalRepo.archiveGoal(goal.id!);

      await expectLater(
        () => txRepo.addTransaction(_tx(
          goalId: goal.id!,
          type: TransactionType.deposit,
          amount: 100000,
          date: DateTime(2026, 8, 14, 12),
        )),
        throwsA(isA<DepositNotAllowedException>()),
      );
    });

    test('penarikan menurunkan status Selesai menjadi Berjalan jika saldo kurang dari target', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 500000);
      expect(goal.status, GoalStatus.completed);

      await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.withdrawal,
        amount: 100000,
        date: DateTime(2026, 8, 14, 12),
      ));

      final updated = await goalRepo.getGoal(goal.id!);
      expect(updated!.status, GoalStatus.active);
    });

    test('penarikan melebihi saldo atau membuat saldo negatif di tanggal mundur ditolak', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);
      await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 200000,
        date: DateTime(2026, 8, 15, 12),
      ));

      await expectLater(
        () => txRepo.addTransaction(_tx(
          goalId: goal.id!,
          type: TransactionType.withdrawal,
          amount: 250000,
          date: DateTime(2026, 8, 16, 12),
        )),
        throwsA(isA<InsufficientBalanceException>()),
      );

      await expectLater(
        () => txRepo.addTransaction(_tx(
          goalId: goal.id!,
          type: TransactionType.withdrawal,
          amount: 50000,
          date: DateTime(2026, 8, 14, 12),
        )),
        throwsA(isA<InsufficientBalanceException>()),
      );

      final txs = await txRepo.getTransactions(goal.id!);
      expect(txs.length, 1);
    });
  });

  group('updateTransaction (edit transaksi)', () {
    test('mengubah nominal dan tanggal sambil mempertahankan catatan dan memperbarui status', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);
      final saved = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 300000,
        date: DateTime(2026, 8, 14, 12),
        note: 'Gaji',
      ));

      final newDate = DateTime(2026, 8, 15, 12);
      await txRepo.updateTransaction(
        saved.copyWith(amount: 500000, transactionDate: newDate),
      );

      final txs = await txRepo.getTransactions(goal.id!);
      expect(txs.single.amount, 500000);
      expect(txs.single.transactionDate, newDate);
      expect(txs.single.note, 'Gaji');
      expect(txs.single.createdAt, saved.createdAt);
      expect((await goalRepo.getGoal(goal.id!))!.status, GoalStatus.completed);

      // Kurangi lagi menjadi di bawah target -> kembali ke active.
      await txRepo.updateTransaction(txs.single.copyWith(amount: 400000));
      expect((await goalRepo.getGoal(goal.id!))!.status, GoalStatus.active);
    });

    test('edit transaksi ditolak jika membuat saldo negatif pada urutan tanggal mana pun', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);
      final dep = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 300000,
        date: DateTime(2026, 8, 14, 12),
      ));
      await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.withdrawal,
        amount: 200000,
        date: DateTime(2026, 8, 15, 12),
      ));

      // Mengurangi setoran menjadi 100.000 membuat saldo pada 15 Ags = -100.000.
      await expectLater(
        () => txRepo.updateTransaction(dep.copyWith(amount: 100000)),
        throwsA(isA<InsufficientBalanceException>()),
      );

      // Memindahkan setoran sesudah penarikan juga membuat saldo negatif pada 15 Ags.
      await expectLater(
        () => txRepo.updateTransaction(
          dep.copyWith(transactionDate: DateTime(2026, 8, 16, 12)),
        ),
        throwsA(isA<InsufficientBalanceException>()),
      );

      final txs = await txRepo.getTransactions(goal.id!);
      final storedDep = txs.firstWhere((t) => t.id == dep.id);
      expect(storedDep.amount, 300000);
      expect(storedDep.transactionDate, DateTime(2026, 8, 14, 12));
    });
  });

  group('deleteTransaction', () {
    test('menghapus transaksi memperbarui status dan ditolak jika saldo menjadi negatif', () async {
      final goal = await goalRepo.createGoal(_sampleGoal(target: 500000), 0);
      final dep1 = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 300000,
        date: DateTime(2026, 8, 14, 12),
      ));
      final wd = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.withdrawal,
        amount: 100000,
        date: DateTime(2026, 8, 15, 12),
      ));
      final dep2 = await txRepo.addTransaction(_tx(
        goalId: goal.id!,
        type: TransactionType.deposit,
        amount: 300000,
        date: DateTime(2026, 8, 16, 12),
      ));

      expect((await goalRepo.getGoal(goal.id!))!.status, GoalStatus.completed);

      // Hapus dep1 akan membuat saldo setelah wd (15 Ags) = -100.000 -> ditolak.
      await expectLater(
        () => txRepo.deleteTransaction(dep1.id!),
        throwsA(isA<InsufficientBalanceException>()),
      );

      // Hapus dep2 sah dan menurunkan status kembali ke active.
      await txRepo.deleteTransaction(dep2.id!);
      expect((await goalRepo.getGoal(goal.id!))!.status, GoalStatus.active);
      final remaining = await txRepo.getTransactions(goal.id!);
      expect(remaining.map((t) => t.id), [wd.id, dep1.id]);
    });
  });
}

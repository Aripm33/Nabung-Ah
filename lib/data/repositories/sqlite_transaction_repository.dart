import '../database/app_database.dart';
import '../models/transaction.dart';
import 'transaction_repository.dart';

/// Implementasi SQLite untuk [TransactionRepository]. Pemilik: Anggota 1.
class SqliteTransactionRepository implements TransactionRepository {
  SqliteTransactionRepository(this._appDatabase);

  final AppDatabase _appDatabase;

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
  Future<Transaction> addTransaction(Transaction tx) {
    // TODO(Anggota 1, Rabu): validasi (setor hanya untuk target Berjalan,
    // tarik <= saldo), insert, lalu perbarui status target dalam satu
    // db.transaction.
    throw UnimplementedError('addTransaction');
  }

  @override
  Future<void> updateTransaction(Transaction tx) {
    // TODO(Anggota 1, Kamis): tolak bila saldo negatif pada urutan tanggal mana pun.
    throw UnimplementedError('updateTransaction');
  }

  @override
  Future<void> deleteTransaction(int id) {
    // TODO(Anggota 1, Kamis): tolak bila saldo negatif pada urutan tanggal mana pun.
    throw UnimplementedError('deleteTransaction');
  }
}

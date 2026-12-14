import '../models/transaction.dart';

/// Kontrak TransactionRepository (Dokumen Perencanaan 5.3).
/// Setiap perubahan transaksi dan pembaruan status target dilakukan dalam
/// satu transaksi database. Perubahan yang membuat saldo negatif ditolak.
abstract class TransactionRepository {
  /// Terbaru di atas: transaction_date DESC, lalu created_at DESC.
  Future<List<Transaction>> getTransactions(int goalId, {int? limit});

  Future<Transaction> addTransaction(Transaction tx);

  Future<void> updateTransaction(Transaction tx);

  Future<void> deleteTransaction(int id);
}

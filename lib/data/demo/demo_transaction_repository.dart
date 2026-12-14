import '../../logic/transaction_rules.dart';
import '../models/enums.dart';
import '../models/transaction.dart';
import '../repositories/transaction_repository.dart';
import 'demo_store.dart';

/// TransactionRepository sementara (di memori) untuk tahap UI.
class DemoTransactionRepository implements TransactionRepository {
  DemoTransactionRepository(this._store);

  final DemoStore _store;

  @override
  Future<List<Transaction>> getTransactions(int goalId, {int? limit}) async {
    final list = _store.transactionsOf(goalId)
      ..sort((a, b) {
        final byDate = b.transactionDate.compareTo(a.transactionDate);
        return byDate != 0 ? byDate : b.createdAt.compareTo(a.createdAt);
      });
    return limit == null ? list : list.take(limit).toList();
  }

  @override
  Future<Transaction> addTransaction(Transaction tx) async {
    if (tx.type == TransactionType.deposit) {
      final goal = _store.goals.firstWhere((g) => g.id == tx.goalId);
      if (goal.status == GoalStatus.completed) {
        throw const DepositNotAllowedException();
      }
    }
    final saved = Transaction(
      id: _store.nextTxId(),
      goalId: tx.goalId,
      type: tx.type,
      amount: tx.amount,
      transactionDate: tx.transactionDate,
      note: tx.note,
      createdAt: tx.createdAt,
      updatedAt: tx.updatedAt,
    );
    TransactionRules.ensureNonNegative([..._store.transactionsOf(tx.goalId), saved]);
    _store.transactions.add(saved);
    _store.refreshStatus(tx.goalId);
    return saved;
  }

  @override
  Future<void> updateTransaction(Transaction tx) async {
    final index = _store.transactions.indexWhere((t) => t.id == tx.id);
    if (index < 0) return;
    final others =
        _store.transactionsOf(tx.goalId).where((t) => t.id != tx.id).toList();
    TransactionRules.ensureNonNegative([...others, tx]);
    _store.transactions[index] = tx;
    _store.refreshStatus(tx.goalId);
  }

  @override
  Future<void> deleteTransaction(int id) async {
    final index = _store.transactions.indexWhere((t) => t.id == id);
    if (index < 0) return;
    final tx = _store.transactions[index];
    final others =
        _store.transactionsOf(tx.goalId).where((t) => t.id != id).toList();
    TransactionRules.ensureNonNegative(others);
    _store.transactions.removeAt(index);
    _store.refreshStatus(tx.goalId);
  }
}

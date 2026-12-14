import 'package:flutter/foundation.dart';

import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../data/models/transaction.dart';
import '../data/repositories/goal_repository.dart';
import '../data/repositories/transaction_repository.dart';
import '../logic/goal_calculator.dart';
import '../logic/goal_summary.dart';
import '../services/reminder_service.dart';

/// State target dan transaksi untuk semua layar.
/// Provider hanya memanggil repository dan GoalCalculator; aturan bisnis tetap
/// di lapisan logic dan repository. Error (misalnya saldo tidak cukup)
/// diteruskan ke UI untuk ditampilkan.
class GoalProvider extends ChangeNotifier {
  GoalProvider({
    required GoalRepository goalRepository,
    required TransactionRepository transactionRepository,
    required GoalCalculator calculator,
    ReminderService? reminders,
  })  : _goals = goalRepository,
        _transactions = transactionRepository,
        _calculator = calculator,
        _reminders = reminders;

  final GoalRepository _goals;
  final TransactionRepository _transactions;
  final GoalCalculator _calculator;
  final ReminderService? _reminders;

  List<GoalSummary> _active = const [];
  List<GoalSummary> _completed = const [];
  List<GoalSummary> _archived = const [];
  bool _isLoading = true;
  Object? _error;

  List<GoalSummary> get activeGoals => _active;
  List<GoalSummary> get completedGoals => _completed;
  List<GoalSummary> get archivedGoals => _archived;
  bool get isLoading => _isLoading;
  Object? get error => _error;

  GoalSummary? find(int id) {
    for (final list in [_active, _completed, _archived]) {
      for (final s in list) {
        if (s.goal.id == id) return s;
      }
    }
    return null;
  }

  Future<void> loadGoals() async {
    try {
      _active = await _load(GoalStatus.active);
      _completed = await _load(GoalStatus.completed);
      _archived = await _load(GoalStatus.archived);
      _error = null;
      _syncReminders();
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Jadwal pengingat mengikuti data terbaru. Gagal menjadwalkan tidak
  /// boleh mengganggu tampilan, jadi error hanya dicatat di log.
  void _syncReminders() {
    final reminders = _reminders;
    if (reminders == null) return;
    final goals = [..._active, ..._completed, ..._archived].map((s) => s.goal).toList();
    reminders.syncAll(goals).catchError((Object e) {
      debugPrint('[Reminder] sync gagal: $e');
    });
  }

  Future<List<GoalSummary>> _load(GoalStatus status) async {
    final goals = await _goals.getGoals(status);
    final result = <GoalSummary>[];
    for (final goal in goals) {
      final txs = await _transactions.getTransactions(goal.id!);
      result.add(GoalSummary.build(goal, txs, _calculator));
    }
    return result;
  }

  // ---- Target ---------------------------------------------------------------

  Future<Goal> createGoal(Goal goal, int initialAmount) async {
    final saved = await _goals.createGoal(goal, initialAmount);
    await loadGoals();
    return saved;
  }

  Future<void> updateGoal(Goal goal) async {
    await _goals.updateGoal(goal);
    await loadGoals();
  }

  Future<void> archiveGoal(int id) async {
    await _goals.archiveGoal(id);
    await loadGoals();
  }

  Future<void> restoreGoal(int id) async {
    await _goals.restoreGoal(id);
    await loadGoals();
  }

  Future<void> deleteGoalPermanently(int id) async {
    await _goals.deleteGoalPermanently(id);
    await loadGoals();
  }

  // ---- Transaksi ------------------------------------------------------------

  Future<void> addTransaction(Transaction tx) async {
    await _transactions.addTransaction(tx);
    await loadGoals();
  }

  Future<void> updateTransaction(Transaction tx) async {
    await _transactions.updateTransaction(tx);
    await loadGoals();
  }

  Future<void> deleteTransaction(int id) async {
    await _transactions.deleteTransaction(id);
    await loadGoals();
  }
}

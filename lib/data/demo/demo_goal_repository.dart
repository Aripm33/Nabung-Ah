import '../../logic/transaction_rules.dart';
import '../models/enums.dart';
import '../models/goal.dart';
import '../models/transaction.dart';
import '../repositories/goal_repository.dart';
import 'demo_store.dart';

/// GoalRepository sementara (di memori) untuk tahap UI.
class DemoGoalRepository implements GoalRepository {
  DemoGoalRepository(this._store);

  final DemoStore _store;

  @override
  Future<List<Goal>> getGoals(GoalStatus status) async {
    final list = _store.goals.where((g) => g.status == status).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  @override
  Future<Goal?> getGoal(int id) async {
    for (final g in _store.goals) {
      if (g.id == id) return g;
    }
    return null;
  }

  @override
  Future<Goal> createGoal(Goal goal, int initialAmount) async {
    final now = DateTime.now();
    final saved = Goal(
      id: _store.nextGoalId(),
      name: goal.name,
      type: goal.type,
      targetAmount: goal.targetAmount,
      currency: goal.currency,
      startDate: goal.startDate,
      frequency: goal.frequency,
      recurringAmount: goal.recurringAmount,
      reminderEnabled: goal.reminderEnabled,
      reminderTime: goal.reminderTime,
      photoPath: goal.photoPath,
      colorValue: goal.colorValue,
      createdAt: now,
      updatedAt: now,
    );
    _store.goals.add(saved);
    if (initialAmount > 0) {
      _store.transactions.add(Transaction(
        id: _store.nextTxId(),
        goalId: saved.id!,
        type: TransactionType.deposit,
        amount: initialAmount,
        transactionDate: TransactionRules.resolveDate(goal.startDate, now),
        createdAt: now,
        updatedAt: now,
      ));
    }
    _store.refreshStatus(saved.id!);
    return (await getGoal(saved.id!))!;
  }

  @override
  Future<void> updateGoal(Goal goal) async {
    final index = _store.goals.indexWhere((g) => g.id == goal.id);
    if (index < 0) return;
    _store.goals[index] = goal.copyWith(updatedAt: DateTime.now());
    _store.refreshStatus(goal.id!);
  }

  @override
  Future<void> archiveGoal(int id) async {
    final index = _store.goals.indexWhere((g) => g.id == id);
    if (index < 0) return;
    final goal = _store.goals[index];
    if (goal.status == GoalStatus.archived) return;
    _store.goals[index] = goal.copyWith(
      status: GoalStatus.archived,
      archivedPreviousStatus: goal.status,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> restoreGoal(int id) async {
    final index = _store.goals.indexWhere((g) => g.id == id);
    if (index < 0) return;
    final goal = _store.goals[index];
    _store.goals[index] = goal.copyWith(
      status: goal.archivedPreviousStatus ?? GoalStatus.active,
      clearArchivedPreviousStatus: true,
      updatedAt: DateTime.now(),
    );
    _store.refreshStatus(id);
  }

  @override
  Future<void> deleteGoalPermanently(int id) async {
    _store.goals.removeWhere((g) => g.id == id);
    _store.transactions.removeWhere((t) => t.goalId == id);
  }
}

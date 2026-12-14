import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../data/models/transaction.dart';
import 'goal_calculator.dart';

/// Ringkasan satu target yang siap ditampilkan UI. Semua angka dihitung
/// oleh [GoalCalculator]; widget hanya membaca nilai di sini.
class GoalSummary {
  const GoalSummary({
    required this.goal,
    required this.transactions,
    required this.balance,
    required this.remaining,
    required this.percent,
    required this.estimateUnits,
    required this.achievedUnits,
  });

  factory GoalSummary.build(
    Goal goal,
    List<Transaction> transactions,
    GoalCalculator calculator,
  ) {
    final balance = calculator.balance(transactions);
    final reached = balance >= goal.targetAmount;
    return GoalSummary(
      goal: goal,
      transactions: transactions,
      balance: balance,
      remaining: calculator.remaining(goal, balance),
      percent: calculator.percent(goal, balance),
      estimateUnits: reached ? null : calculator.estimateUnits(goal, balance),
      achievedUnits: reached ? calculator.achievedUnits(goal, transactions) : null,
    );
  }

  final Goal goal;

  /// Terbaru di atas.
  final List<Transaction> transactions;
  final int balance;
  final int remaining;
  final int percent;
  final int? estimateUnits;
  final int? achievedUnits;

  bool get isCompleted =>
      goal.status == GoalStatus.completed ||
      (goal.status == GoalStatus.archived && balance >= goal.targetAmount);

  /// 0.0 sampai 1.0 untuk progress bar.
  double get progress =>
      goal.targetAmount <= 0 ? 0 : (balance / goal.targetAmount).clamp(0.0, 1.0);
}

import '../../core/theme/app_colors.dart';
import '../../logic/goal_calculator.dart';
import '../models/currency.dart';
import '../models/enums.dart';
import '../models/goal.dart';
import '../models/transaction.dart';

/// Penyimpanan sementara di memori untuk tahap UI. Data hilang saat aplikasi
/// ditutup. Setelah modul SQLite selesai, ubah `useDemoData` di main.dart
/// menjadi false lalu folder lib/data/demo boleh dihapus.
class DemoStore {
  DemoStore(this.calculator) {
    _seed();
  }

  final GoalCalculator calculator;
  final List<Goal> goals = [];
  final List<Transaction> transactions = [];
  int _goalId = 0;
  int _txId = 0;

  int nextGoalId() => ++_goalId;
  int nextTxId() => ++_txId;

  List<Transaction> transactionsOf(int goalId) =>
      transactions.where((t) => t.goalId == goalId).toList();

  /// Hitung ulang status target setelah transaksi atau nominal berubah.
  void refreshStatus(int goalId) {
    final index = goals.indexWhere((g) => g.id == goalId);
    if (index < 0) return;
    final goal = goals[index];
    final status = calculator.status(goal, calculator.balance(transactionsOf(goalId)));
    if (status != goal.status) {
      goals[index] = goal.copyWith(status: status, updatedAt: DateTime.now());
    }
  }

  void _seed() {
    final start = DateTime(2026, 8, 13);

    Goal goal(String name, GoalType type, int target, int color,
        {Frequency? frequency, int? recurring, int order = 0}) {
      final created = start.add(Duration(minutes: order));
      return Goal(
        id: nextGoalId(),
        name: name,
        type: type,
        targetAmount: target,
        currency: CurrencyCode.idr,
        startDate: start,
        frequency: frequency,
        recurringAmount: recurring,
        colorValue: color,
        createdAt: created,
        updatedAt: created,
      );
    }

    void deposit(int goalId, int amount, DateTime date, {String? note}) {
      transactions.add(Transaction(
        id: nextTxId(),
        goalId: goalId,
        type: TransactionType.deposit,
        amount: amount,
        transactionDate: date,
        note: note,
        createdAt: date,
        updatedAt: date,
      ));
    }

    // Sepatu: berkala mingguan, sudah tercapai 2 Desember 2026 (16 minggu).
    final sepatu = goal('Sepatu', GoalType.recurring, 500000,
        AppColors.teal.toARGB32(),
        frequency: Frequency.weekly, recurring: 30000, order: 0);
    goals.add(sepatu);
    deposit(sepatu.id!, 20000, DateTime(2026, 8, 13, 12), note: 'Tabungan awal');
    for (var week = 0; week < 16; week++) {
      deposit(sepatu.id!, 30000, DateTime(2026, 8, 19, 12).add(Duration(days: 7 * week)));
    }

    // Laptop: nabung biasa.
    final laptop = goal('Laptop', GoalType.ordinary, 8000000,
        AppColors.yellow.toARGB32(), order: 1);
    goals.add(laptop);
    deposit(laptop.id!, 1500000, DateTime(2026, 8, 13, 5));
    deposit(laptop.id!, 1500000, DateTime(2026, 9, 13, 5));

    // Nikah: berkala bulanan.
    final nikah = goal('Nikah', GoalType.recurring, 100000000,
        AppColors.blue.toARGB32(),
        frequency: Frequency.monthly, recurring: 3000000, order: 2);
    goals.add(nikah);
    deposit(nikah.id!, 1500000, DateTime(2026, 8, 20, 9));
    deposit(nikah.id!, 1500000, DateTime(2026, 12, 1, 5));

    for (final g in [...goals]) {
      refreshStatus(g.id!);
    }
  }
}

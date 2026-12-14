import 'dart:math' as math;

import '../core/constants/app_constants.dart';
import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../data/models/transaction.dart';

/// Semua perhitungan target ada di sini, tidak di widget (aturan kerja no. 1).
/// Unit test: test/logic/goal_calculator_test.dart.
class GoalCalculator {
  const GoalCalculator();

  /// Saldo (Terkumpul) = jumlah setoran - jumlah penarikan.
  int balance(List<Transaction> transactions) =>
      transactions.fold(0, (sum, tx) => sum + tx.signedAmount);

  /// Kurang = max(target - saldo, 0).
  int remaining(Goal goal, int balance) =>
      math.max(goal.targetAmount - balance, 0);

  /// saldo / target x 100, dibulatkan ke bilangan bulat terdekat.
  /// Selama saldo di bawah target, tidak lebih dari 99. Maksimal 100.
  int percent(Goal goal, int balance) {
    if (balance <= 0) return 0;
    final raw = (balance * 100 / goal.targetAmount).round();
    if (balance < goal.targetAmount) {
      return math.min(raw, AppConstants.maxPercentBeforeCompleted);
    }
    return 100;
  }

  /// Selesai bila saldo >= target, Berjalan bila di bawah target.
  /// Target yang sedang diarsipkan tetap archived.
  GoalStatus status(Goal goal, int balance) {
    if (goal.status == GoalStatus.archived) return GoalStatus.archived;
    return balance >= goal.targetAmount ? GoalStatus.completed : GoalStatus.active;
  }

  /// Nabung Berkala: ceil(sisa / nominal setoran berkala), satuan mengikuti
  /// jadwal. Null untuk Nabung Biasa.
  int? estimateUnits(Goal goal, int balance) {
    final amount = goal.recurringAmount;
    if (!goal.isRecurring || amount == null || amount <= 0) return null;
    final left = remaining(goal, balance);
    return (left / amount).ceil();
  }

  /// "Tercapai N satuan": lama waktu dari tanggal mulai sampai transaksi yang
  /// membuat saldo mencapai target, dibulatkan ke atas (FR-09).
  /// Bukan jumlah setoran. Null bila belum tercapai atau Nabung Biasa.
  int? achievedUnits(Goal goal, List<Transaction> transactions) {
    final frequency = goal.frequency;
    if (!goal.isRecurring || frequency == null) return null;
    final sorted = [...transactions]..sort(compareChronological);
    var running = 0;
    for (final tx in sorted) {
      running += tx.signedAmount;
      if (running >= goal.targetAmount) {
        return elapsedUnits(frequency, goal.startDate, tx.transactionDate);
      }
    }
    return null;
  }

  /// Selisih tanggal dalam satuan jadwal, dibulatkan ke atas, minimal 1.
  static int elapsedUnits(Frequency frequency, DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    final days = b.difference(a).inDays;
    switch (frequency) {
      case Frequency.daily:
        return math.max(days, 1);
      case Frequency.weekly:
        return math.max((days / 7).ceil(), 1);
      case Frequency.monthly:
        var months = (b.year - a.year) * 12 + (b.month - a.month);
        if (b.day > a.day) months += 1;
        return math.max(months, 1);
    }
  }

  /// Urutan waktu naik: transaction_date, lalu created_at.
  static int compareChronological(Transaction a, Transaction b) {
    final byDate = a.transactionDate.compareTo(b.transactionDate);
    return byDate != 0 ? byDate : a.createdAt.compareTo(b.createdAt);
  }
}

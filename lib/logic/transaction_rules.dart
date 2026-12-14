import '../core/constants/app_constants.dart';
import '../data/models/transaction.dart';
import 'goal_calculator.dart';

/// Penarikan atau perubahan yang membuat saldo negatif.
class InsufficientBalanceException implements Exception {
  const InsufficientBalanceException();

  @override
  String toString() => 'InsufficientBalanceException';
}

/// Setoran pada target yang sudah Selesai.
class DepositNotAllowedException implements Exception {
  const DepositNotAllowedException();

  @override
  String toString() => 'DepositNotAllowedException';
}

/// Aturan transaksi (keputusan no. 10 dan no. 12, FR-05, FR-06).
class TransactionRules {
  TransactionRules._();

  /// Tanggal hari ini memakai jam saat disimpan, tanggal lain memakai 12:00.
  static DateTime resolveDate(DateTime picked, DateTime now) {
    final sameDay =
        picked.year == now.year && picked.month == now.month && picked.day == now.day;
    if (sameDay) return now;
    return DateTime(picked.year, picked.month, picked.day,
        AppConstants.backdatedTransactionHour);
  }

  /// Saldo tidak boleh negatif pada urutan tanggal mana pun.
  static void ensureNonNegative(List<Transaction> transactions) {
    final sorted = [...transactions]..sort(GoalCalculator.compareChronological);
    var running = 0;
    for (final tx in sorted) {
      running += tx.signedAmount;
      if (running < 0) throw const InsufficientBalanceException();
    }
  }
}

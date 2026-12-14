import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../data/models/transaction.dart';

/// Semua perhitungan target ada di sini, tidak di widget (aturan kerja no. 1).
/// Pemilik: Anggota 1. Unit test: test/logic/goal_calculator_test.dart.
///
/// Dikerjakan Selasa (balance, remaining, percent, status) dan Rabu
/// (estimateUnits, achievedUnits). Hapus `skip` di test setelah selesai.
class GoalCalculator {
  const GoalCalculator();

  /// Saldo (Terkumpul) = jumlah setoran - jumlah penarikan.
  int balance(List<Transaction> transactions) {
    throw UnimplementedError('balance');
  }

  /// Kurang = max(target - saldo, 0).
  int remaining(Goal goal, int balance) {
    throw UnimplementedError('remaining');
  }

  /// saldo / target x 100, dibulatkan ke bilangan bulat terdekat.
  /// Selama status belum Selesai, tidak lebih dari 99
  /// (AppConstants.maxPercentBeforeCompleted).
  int percent(Goal goal, int balance) {
    throw UnimplementedError('percent');
  }

  /// Selesai bila saldo >= target, Berjalan bila di bawah target.
  /// Target yang sedang diarsipkan tetap archived.
  GoalStatus status(Goal goal, int balance) {
    throw UnimplementedError('status');
  }

  /// Nabung Berkala: ceil(sisa / nominal setoran berkala), satuan mengikuti
  /// jadwal. Mengembalikan null untuk Nabung Biasa.
  int? estimateUnits(Goal goal, int balance) {
    throw UnimplementedError('estimateUnits');
  }

  /// "Tercapai N satuan": lama waktu dari tanggal mulai sampai transaksi yang
  /// membuat saldo mencapai target, dibulatkan ke atas (FR-09, keputusan no. 9).
  /// Bukan jumlah setoran. Null bila belum tercapai atau Nabung Biasa.
  int? achievedUnits(Goal goal, List<Transaction> transactions) {
    throw UnimplementedError('achievedUnits');
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/models/currency.dart';
import 'package:nabung/data/models/enums.dart';
import 'package:nabung/data/models/goal.dart';
import 'package:nabung/data/models/transaction.dart';
import 'package:nabung/logic/goal_calculator.dart';

/// Kasus uji dari PRD dan wireframe. Hapus `skip` setelah GoalCalculator
/// dikerjakan (Anggota 1, Selasa dan Rabu).
const String _todo = 'GoalCalculator belum dikerjakan (Anggota 1)';

Goal _goal({
  int target = 8000000,
  GoalType type = GoalType.ordinary,
  Frequency? frequency,
  int? recurringAmount,
  DateTime? startDate,
  GoalStatus status = GoalStatus.active,
}) {
  final now = DateTime(2026, 8, 13);
  return Goal(
    id: 1,
    name: 'Contoh',
    type: type,
    targetAmount: target,
    currency: CurrencyCode.idr,
    startDate: startDate ?? now,
    frequency: frequency,
    recurringAmount: recurringAmount,
    status: status,
    colorValue: 0xFF1947E5,
    createdAt: now,
    updatedAt: now,
  );
}

Transaction _tx(int amount, DateTime date,
    {TransactionType type = TransactionType.deposit}) {
  return Transaction(
    goalId: 1,
    type: type,
    amount: amount,
    transactionDate: date,
    createdAt: date,
    updatedAt: date,
  );
}

void main() {
  const calc = GoalCalculator();

  group('balance dan remaining', () {
    test('saldo = setoran - penarikan', () {
      final txs = [
        _tx(1500000, DateTime(2026, 8, 20)),
        _tx(1500000, DateTime(2026, 12, 1)),
        _tx(500000, DateTime(2026, 12, 2), type: TransactionType.withdrawal),
      ];
      expect(calc.balance(txs), 2500000);
    }, skip: _todo);

    test('Kurang tidak pernah negatif', () {
      expect(calc.remaining(_goal(target: 8000000), 3000000), 5000000);
      expect(calc.remaining(_goal(target: 500000), 600000), 0);
    }, skip: _todo);
  });

  group('percent (FR-07)', () {
    test('3.000.000 dari 8.000.000 tampil 38%', () {
      expect(calc.percent(_goal(), 3000000), 38);
    }, skip: _todo);

    test('belum Selesai tidak tampil lebih dari 99%', () {
      expect(calc.percent(_goal(), 7960000), 99);
    }, skip: _todo);
  });

  group('status', () {
    test('saldo >= target menjadi Selesai', () {
      expect(calc.status(_goal(target: 500000), 500000), GoalStatus.completed);
      expect(calc.status(_goal(target: 500000), 499999), GoalStatus.active);
    }, skip: _todo);

    test('target arsip tetap archived', () {
      final archived = _goal(target: 500000, status: GoalStatus.archived);
      expect(calc.status(archived, 500000), GoalStatus.archived);
    }, skip: _todo);
  });

  group('estimasi berkala (FR-09)', () {
    test('sisa 97.000.000 dengan 3.000.000 per bulan = 33 bulan', () {
      final goal = _goal(
        target: 100000000,
        type: GoalType.recurring,
        frequency: Frequency.monthly,
        recurringAmount: 3000000,
      );
      expect(calc.estimateUnits(goal, 3000000), 33);
    }, skip: _todo);

    test('Nabung Biasa tidak punya estimasi', () {
      expect(calc.estimateUnits(_goal(), 3000000), isNull);
    }, skip: _todo);

    test('Sepatu: 13 Agustus sampai 2 Desember = Tercapai 16 minggu', () {
      final goal = _goal(
        target: 500000,
        type: GoalType.recurring,
        frequency: Frequency.weekly,
        recurringAmount: 30000,
        startDate: DateTime(2026, 8, 13),
      );
      final txs = [
        _tx(470000, DateTime(2026, 11, 25, 12)),
        _tx(30000, DateTime(2026, 12, 2, 12)),
      ];
      expect(calc.achievedUnits(goal, txs), 16);
    }, skip: _todo);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/models/enums.dart';
import 'package:nabung/data/models/transaction.dart';
import 'package:nabung/logic/transaction_rules.dart';

Transaction _tx(TransactionType type, int amount, DateTime date) => Transaction(
      goalId: 1,
      type: type,
      amount: amount,
      transactionDate: date,
      createdAt: date,
      updatedAt: date,
    );

void main() {
  group('resolveDate (keputusan no. 10)', () {
    final now = DateTime(2026, 12, 14, 21, 30);

    test('tanggal hari ini memakai jam saat disimpan', () {
      expect(TransactionRules.resolveDate(DateTime(2026, 12, 14), now), now);
    });

    test('tanggal lain memakai jam 12:00', () {
      expect(TransactionRules.resolveDate(DateTime(2026, 12, 1), now),
          DateTime(2026, 12, 1, 12));
    });
  });

  group('ensureNonNegative', () {
    test('penarikan melebihi saldo ditolak', () {
      expect(
        () => TransactionRules.ensureNonNegative([
          _tx(TransactionType.deposit, 100, DateTime(2026, 8, 1)),
          _tx(TransactionType.withdrawal, 150, DateTime(2026, 8, 2)),
        ]),
        throwsA(isA<InsufficientBalanceException>()),
      );
    });

    test('saldo negatif di tengah urutan tanggal juga ditolak', () {
      expect(
        () => TransactionRules.ensureNonNegative([
          _tx(TransactionType.withdrawal, 50, DateTime(2026, 8, 1)),
          _tx(TransactionType.deposit, 100, DateTime(2026, 8, 2)),
        ]),
        throwsA(isA<InsufficientBalanceException>()),
      );
    });

    test('saldo tetap nol atau lebih diterima', () {
      expect(
        () => TransactionRules.ensureNonNegative([
          _tx(TransactionType.deposit, 100, DateTime(2026, 8, 1)),
          _tx(TransactionType.withdrawal, 100, DateTime(2026, 8, 2)),
        ]),
        returnsNormally,
      );
    });
  });
}

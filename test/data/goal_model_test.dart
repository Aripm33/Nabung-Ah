import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/models/currency.dart';
import 'package:nabung/data/models/enums.dart';
import 'package:nabung/data/models/goal.dart';
import 'package:nabung/data/models/transaction.dart';

void main() {
  final created = DateTime(2026, 8, 13, 9);

  test('Goal toMap lalu fromMap menghasilkan data yang sama', () {
    final goal = Goal(
      id: 1,
      name: 'Nikah',
      type: GoalType.recurring,
      targetAmount: 100000000,
      currency: CurrencyCode.idr,
      startDate: DateTime(2026, 8, 13),
      frequency: Frequency.monthly,
      recurringAmount: 3000000,
      reminderEnabled: true,
      status: GoalStatus.archived,
      archivedPreviousStatus: GoalStatus.active,
      colorValue: 0xFF1947E5,
      createdAt: created,
      updatedAt: created,
    );

    final copy = Goal.fromMap(goal.toMap());

    expect(copy.name, 'Nikah');
    expect(copy.type, GoalType.recurring);
    expect(copy.currency, CurrencyCode.idr);
    expect(copy.frequency, Frequency.monthly);
    expect(copy.recurringAmount, 3000000);
    expect(copy.reminderEnabled, isTrue);
    expect(copy.reminderTime, '08:00');
    expect(copy.status, GoalStatus.archived);
    expect(copy.archivedPreviousStatus, GoalStatus.active);
    expect(copy.startDate, DateTime(2026, 8, 13));
  });

  test('copyWith dapat mengosongkan archived_previous_status', () {
    final goal = Goal(
      name: 'Laptop',
      type: GoalType.ordinary,
      targetAmount: 8000000,
      currency: CurrencyCode.idr,
      startDate: DateTime(2026, 8, 13),
      status: GoalStatus.archived,
      archivedPreviousStatus: GoalStatus.active,
      colorValue: 0xFFFFBD12,
      createdAt: created,
      updatedAt: created,
    );

    final restored = goal.copyWith(
      status: GoalStatus.active,
      clearArchivedPreviousStatus: true,
    );

    expect(restored.status, GoalStatus.active);
    expect(restored.archivedPreviousStatus, isNull);
    expect(restored.type, GoalType.ordinary);
  });

  test('penarikan bernilai negatif di signedAmount', () {
    final tx = Transaction(
      goalId: 1,
      type: TransactionType.withdrawal,
      amount: 30000,
      transactionDate: created,
      createdAt: created,
      updatedAt: created,
    );
    expect(tx.signedAmount, -30000);
    expect(Transaction.fromMap({...tx.toMap(), 'id': 5}).id, 5);
  });
}

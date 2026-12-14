import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/models/currency.dart';
import 'package:nabung/data/models/enums.dart';
import 'package:nabung/data/models/goal.dart';
import 'package:nabung/services/reminder_service.dart';

Goal _goal(Frequency frequency, DateTime start, {String time = '08:00'}) {
  return Goal(
    id: 1,
    name: 'Contoh',
    type: GoalType.recurring,
    targetAmount: 1000000,
    currency: CurrencyCode.idr,
    startDate: start,
    frequency: frequency,
    recurringAmount: 100000,
    reminderEnabled: true,
    reminderTime: time,
    colorValue: 0xFF1947E5,
    createdAt: start,
    updatedAt: start,
  );
}

void main() {
  group('nextOccurrences', () {
    test('harian: jam sudah lewat pindah ke besok', () {
      final now = DateTime(2026, 12, 15, 9, 0);
      final t = ReminderService.nextOccurrences(_goal(Frequency.daily, DateTime(2026, 12, 1)), now);
      expect(t, [DateTime(2026, 12, 16, 8, 0)]);
    });

    test('harian: jam belum lewat tetap hari ini', () {
      final now = DateTime(2026, 12, 15, 7, 0);
      final t = ReminderService.nextOccurrences(_goal(Frequency.daily, DateTime(2026, 12, 1)), now);
      expect(t, [DateTime(2026, 12, 15, 8, 0)]);
    });

    test('mingguan: mengikuti hari tanggal mulai', () {
      // 13 Agustus 2026 hari Kamis; 15 Desember 2026 hari Selasa.
      final now = DateTime(2026, 12, 15, 9, 0);
      final t = ReminderService.nextOccurrences(_goal(Frequency.weekly, DateTime(2026, 8, 13)), now);
      expect(t, [DateTime(2026, 12, 17, 8, 0)]);
      expect(t.first.weekday, DateTime.thursday);
    });

    test('bulanan tanggal 31 jatuh di hari terakhir bulan pendek (keputusan no. 13)', () {
      final now = DateTime(2027, 1, 31, 9, 0); // jam 08:00 hari ini sudah lewat
      final t = ReminderService.nextOccurrences(_goal(Frequency.monthly, DateTime(2026, 10, 31)), now);
      expect(t.length, ReminderService.monthlyOccurrences);
      expect(t[0], DateTime(2027, 2, 28, 8, 0));
      expect(t[1], DateTime(2027, 3, 31, 8, 0));
      expect(t[2], DateTime(2027, 4, 30, 8, 0));
    });

    test('bulanan melewati pergantian tahun', () {
      final now = DateTime(2026, 12, 15, 9, 0);
      final t = ReminderService.nextOccurrences(_goal(Frequency.monthly, DateTime(2026, 8, 20)), now);
      expect(t[0], DateTime(2026, 12, 20, 8, 0));
      expect(t[1], DateTime(2027, 1, 20, 8, 0));
    });
  });

  test('shouldRemind hanya untuk target berkala aktif dengan saklar menyala', () {
    final g = _goal(Frequency.daily, DateTime(2026, 12, 1));
    expect(ReminderService.shouldRemind(g), isTrue);
    expect(ReminderService.shouldRemind(g.copyWith(reminderEnabled: false)), isFalse);
    expect(ReminderService.shouldRemind(g.copyWith(status: GoalStatus.completed)), isFalse);
    expect(ReminderService.shouldRemind(g.copyWith(status: GoalStatus.archived)), isFalse);
  });
}

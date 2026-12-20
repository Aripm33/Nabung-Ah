import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../core/utils/formatters.dart';
import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../l10n/app_localizations.dart';

/// Pengingat lokal Nabung Berkala (FR-10). Pemilik: Anggota 1.
///
/// Ketentuan yang dikunci:
/// - Jadwal inexact (AndroidScheduleMode.inexactAllowWhileIdle), tanpa izin exact alarm.
/// - Harian dan mingguan memakai pengulangan bawaan plugin.
/// - Bulanan dijadwalkan 12 kali ke depan satu per satu, supaya tanggal 29-31
///   bisa jatuh di hari terakhir bulan yang lebih pendek (keputusan no. 13).
/// - Hanya target Berkala, saklar aktif, dan status Berjalan yang diingatkan.
///   Target Selesai atau diarsipkan otomatis tidak diingatkan.
class ReminderService {
  ReminderService({
    FlutterLocalNotificationsPlugin? plugin,
    String Function()? languageCode,
  })  : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
        _languageCode = languageCode ?? (() => 'id');

  final FlutterLocalNotificationsPlugin _plugin;
  final String Function() _languageCode;
  bool _ready = false;

  static const String _channelId = 'nabung_reminder';
  static const int _idsPerGoal = 100;
  static const int monthlyOccurrences = 12;

  Future<void> init() async {
    if (_ready) return;
    tzdata.initializeTimeZones();
    tz.setLocalLocation(_guessLocalLocation());
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_nabung'),
      ),
    );
    _ready = true;
  }

  /// Izin notifikasi Android 13+. Di Android lama selalu true.
  Future<bool> requestPermission() async {
    await init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    return await android?.requestNotificationsPermission() ?? true;
  }

  static bool shouldRemind(Goal goal) =>
      goal.id != null &&
      goal.isRecurring &&
      goal.reminderEnabled &&
      goal.frequency != null &&
      goal.status == GoalStatus.active;

  /// Samakan semua jadwal dengan daftar target terbaru: batalkan semua,
  /// lalu jadwalkan ulang yang memenuhi syarat. Dipanggil GoalProvider
  /// setiap kali data berubah.
  Future<void> syncAll(List<Goal> goals) async {
    await init();
    await _plugin.cancelAll();
    for (final goal in goals.where(shouldRemind)) {
      await _schedule(goal);
    }
  }

  Future<void> cancelForGoal(int goalId) async {
    await init();
    for (var i = 0; i < monthlyOccurrences; i++) {
      await _plugin.cancel(id: goalId * _idsPerGoal + i);
    }
  }

  Future<void> _schedule(Goal goal) async {
    final frequency = goal.frequency!;
    final times = nextOccurrences(goal, DateTime.now());
    final texts = lookupAppLocalizations(Locale(_languageCode()));
    final amount = Formatters.money(
        goal.recurringAmount ?? 0, goal.currency, _languageCode());
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        'Pengingat Nabung',
        channelDescription: 'Pengingat jadwal Nabung Berkala',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        color: Color(0xFFFFB300),
      ),
    );

    for (var i = 0; i < times.length; i++) {
      final when = tz.TZDateTime.from(times[i], tz.local);
      await _plugin.zonedSchedule(
        id: goal.id! * _idsPerGoal + i,
        title: texts.reminderTitle,
        body: texts.reminderBody(goal.name, amount),
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: switch (frequency) {
          Frequency.daily => DateTimeComponents.time,
          Frequency.weekly => DateTimeComponents.dayOfWeekAndTime,
          Frequency.monthly => null,
        },
      );
      // Bukti jadwal terdaftar (aturan kerja no. 10).
      debugPrint('[Reminder] goal=${goal.id} "${goal.name}" '
          '${frequency.name} -> $when');
    }
  }

  /// Waktu pengingat berikutnya. Harian/mingguan: satu waktu (diulang plugin).
  /// Bulanan: 12 waktu ke depan, tanggal 29-31 jatuh di hari terakhir bulan.
  /// Hari mingguan dan tanggal bulanan mengikuti tanggal mulai target.
  static List<DateTime> nextOccurrences(Goal goal, DateTime now) {
    final parts = goal.reminderTime.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);

    switch (goal.frequency!) {
      case Frequency.daily:
        var t = DateTime(now.year, now.month, now.day, hour, minute);
        if (!t.isAfter(now)) t = DateTime(now.year, now.month, now.day + 1, hour, minute);
        return [t];
      case Frequency.weekly:
        final diff = (goal.startDate.weekday - now.weekday) % 7;
        var t = DateTime(now.year, now.month, now.day + diff, hour, minute);
        if (!t.isAfter(now)) t = DateTime(t.year, t.month, t.day + 7, hour, minute);
        return [t];
      case Frequency.monthly:
        final day = goal.startDate.day;
        DateTime at(int year, int month) => DateTime(
            year, month, math.min(day, lastDayOfMonth(year, month)), hour, minute);
        final offset = at(now.year, now.month).isAfter(now) ? 0 : 1;
        return [
          for (var i = 0; i < monthlyOccurrences; i++)
            _monthOf(now.year, now.month + offset + i, at),
        ];
    }
  }

  static DateTime _monthOf(
      int year, int month, DateTime Function(int year, int month) at) {
    final normalized = DateTime(year, month);
    return at(normalized.year, normalized.month);
  }

  static int lastDayOfMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  /// Cari zona waktu yang offset-nya sama dengan jam HP (WIB/WITA/WIT dulu).
  static tz.Location _guessLocalLocation() {
    final offset = DateTime.now().timeZoneOffset;
    const preferred = [
      'Asia/Jakarta',
      'Asia/Makassar',
      'Asia/Jayapura',
      'Asia/Kuala_Lumpur',
      'Europe/London',
      'Europe/Madrid',
      'Europe/Lisbon',
    ];
    for (final name in preferred) {
      final loc = tz.getLocation(name);
      if (tz.TZDateTime.now(loc).timeZoneOffset == offset) return loc;
    }
    for (final loc in tz.timeZoneDatabase.locations.values) {
      if (tz.TZDateTime.now(loc).timeZoneOffset == offset) return loc;
    }
    return tz.UTC;
  }
}

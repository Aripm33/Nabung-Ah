import '../../core/constants/app_constants.dart';
import 'currency.dart';
import 'enums.dart';

/// Target tabungan. Kolom sesuai kontrak bersama (Dokumen Perencanaan 5.1).
/// Tanggal dan waktu disimpan sebagai millisecondsSinceEpoch (INTEGER).
class Goal {
  const Goal({
    this.id,
    required this.name,
    required this.type,
    required this.targetAmount,
    required this.currency,
    required this.startDate,
    this.frequency,
    this.recurringAmount,
    this.reminderEnabled = false,
    this.reminderTime = AppConstants.defaultReminderTime,
    this.status = GoalStatus.active,
    this.archivedPreviousStatus,
    this.photoPath,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String name;
  final GoalType type;

  /// Satuan terkecil mata uang (lihat [CurrencyCode]).
  final int targetAmount;

  /// Terkunci setelah target dibuat.
  final CurrencyCode currency;

  /// Tampil sebagai "Dibuat" di detail.
  final DateTime startDate;

  /// Hanya untuk Nabung Berkala.
  final Frequency? frequency;

  /// Hanya untuk Nabung Berkala. Satuan terkecil mata uang.
  final int? recurringAmount;

  final bool reminderEnabled;

  /// Format "HH:mm".
  final String reminderTime;

  final GoalStatus status;

  /// Status sebelum diarsipkan, dipakai saat pemulihan.
  final GoalStatus? archivedPreviousStatus;

  final String? photoPath;

  /// Nilai ARGB dari salah satu `AppColors.goalColors`.
  final int colorValue;

  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isRecurring => type == GoalType.recurring;
  bool get isArchived => status == GoalStatus.archived;

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'type': type.name,
      'target_amount': targetAmount,
      'currency_code': currency.code,
      'start_date': startDate.millisecondsSinceEpoch,
      'frequency': frequency?.name,
      'recurring_amount': recurringAmount,
      'reminder_enabled': reminderEnabled ? 1 : 0,
      'reminder_time': reminderTime,
      'status': status.name,
      'archived_previous_status': archivedPreviousStatus?.name,
      'photo_path': photoPath,
      'color_value': colorValue,
      'created_at': createdAt.millisecondsSinceEpoch,
      'updated_at': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory Goal.fromMap(Map<String, Object?> map) {
    final frequency = map['frequency'] as String?;
    final previous = map['archived_previous_status'] as String?;
    return Goal(
      id: map['id'] as int?,
      name: map['name'] as String,
      type: GoalType.values.byName(map['type'] as String),
      targetAmount: map['target_amount'] as int,
      currency: CurrencyCode.fromCode(map['currency_code'] as String),
      startDate: DateTime.fromMillisecondsSinceEpoch(map['start_date'] as int),
      frequency: frequency == null ? null : Frequency.values.byName(frequency),
      recurringAmount: map['recurring_amount'] as int?,
      reminderEnabled: (map['reminder_enabled'] as int) == 1,
      reminderTime: map['reminder_time'] as String,
      status: GoalStatus.values.byName(map['status'] as String),
      archivedPreviousStatus:
          previous == null ? null : GoalStatus.values.byName(previous),
      photoPath: map['photo_path'] as String?,
      colorValue: map['color_value'] as int,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updated_at'] as int),
    );
  }

  /// `type` dan `currency` sengaja tidak bisa diubah (FR-08).
  /// Pakai `clearPhoto` / `clearArchivedPreviousStatus` untuk mengosongkan nilai.
  Goal copyWith({
    int? id,
    String? name,
    int? targetAmount,
    DateTime? startDate,
    Frequency? frequency,
    int? recurringAmount,
    bool? reminderEnabled,
    String? reminderTime,
    GoalStatus? status,
    GoalStatus? archivedPreviousStatus,
    bool clearArchivedPreviousStatus = false,
    String? photoPath,
    bool clearPhoto = false,
    int? colorValue,
    DateTime? updatedAt,
  }) {
    return Goal(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type,
      targetAmount: targetAmount ?? this.targetAmount,
      currency: currency,
      startDate: startDate ?? this.startDate,
      frequency: frequency ?? this.frequency,
      recurringAmount: recurringAmount ?? this.recurringAmount,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderTime: reminderTime ?? this.reminderTime,
      status: status ?? this.status,
      archivedPreviousStatus: clearArchivedPreviousStatus
          ? null
          : archivedPreviousStatus ?? this.archivedPreviousStatus,
      photoPath: clearPhoto ? null : photoPath ?? this.photoPath,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

import 'enums.dart';

/// Setoran atau penarikan pada satu target (Dokumen Perencanaan 5.1).
///
/// Catatan: paket sqflite juga punya kelas `Transaction`. Di file yang
/// mengimpor keduanya, pakai `import 'package:sqflite/sqflite.dart' hide Transaction;`.
class Transaction {
  const Transaction({
    this.id,
    required this.goalId,
    required this.type,
    required this.amount,
    required this.transactionDate,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final int goalId;
  final TransactionType type;

  /// Selalu positif. Tanda +/- ditentukan oleh [type].
  final int amount;

  /// Tanggal dan jam. Hari ini: jam saat disimpan. Tanggal lain: 12:00.
  final DateTime transactionDate;

  /// Ditampilkan di Riwayat, tidak dapat diedit.
  final String? note;

  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isDeposit => type == TransactionType.deposit;

  /// Nilai bertanda untuk menghitung saldo.
  int get signedAmount => isDeposit ? amount : -amount;

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'goal_id': goalId,
      'type': type.name,
      'amount': amount,
      'transaction_date': transactionDate.millisecondsSinceEpoch,
      'note': note,
      'created_at': createdAt.millisecondsSinceEpoch,
      'updated_at': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory Transaction.fromMap(Map<String, Object?> map) {
    return Transaction(
      id: map['id'] as int?,
      goalId: map['goal_id'] as int,
      type: TransactionType.values.byName(map['type'] as String),
      amount: map['amount'] as int,
      transactionDate:
          DateTime.fromMillisecondsSinceEpoch(map['transaction_date'] as int),
      note: map['note'] as String?,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updated_at'] as int),
    );
  }

  /// Hanya nominal dan tanggal yang boleh diubah (FR-06). Catatan tidak.
  Transaction copyWith({
    int? id,
    int? amount,
    DateTime? transactionDate,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      goalId: goalId,
      type: type,
      amount: amount ?? this.amount,
      transactionDate: transactionDate ?? this.transactionDate,
      note: note,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Konstanta aturan bisnis yang sudah dikunci (Dokumen Perencanaan bagian 10).
class AppConstants {
  AppConstants._();

  /// Jam pengingat bawaan bila pengguna tidak memilih (keputusan no. 4).
  static const String defaultReminderTime = '08:00';

  /// Persentase maksimal selama status belum Selesai (FR-07).
  static const int maxPercentBeforeCompleted = 99;

  /// Jam untuk transaksi yang tanggalnya bukan hari ini (keputusan no. 10).
  static const int backdatedTransactionHour = 12;

  /// Bahasa yang sudah punya file ARB. Negara lain sementara memakai English
  /// (keputusan no. 15).
  static const Set<String> translatedLanguages = {'id', 'en'};
  static const String fallbackLanguage = 'en';
}

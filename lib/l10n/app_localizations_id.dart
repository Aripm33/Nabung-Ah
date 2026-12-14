// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Nabung AH';

  @override
  String get tabOngoing => 'Berjalan';

  @override
  String get tabCompleted => 'Selesai';

  @override
  String ongoingCount(int count) {
    return '$count Target sedang berjalan';
  }

  @override
  String completedCount(int count) {
    return '$count Target sudah tercapai';
  }

  @override
  String get emptyOngoingTitle => 'Belum ada target aktif';

  @override
  String get emptyOngoingSubtitle => 'Ayo buat target untuk mulai menabung.';

  @override
  String get emptyCompletedTitle => 'Belum ada target tercapai';

  @override
  String get emptyCompletedSubtitle =>
      'Target yang sudah tercapai akan muncul di sini.';

  @override
  String get openSettings => 'Buka pengaturan';

  @override
  String get addGoal => 'Tambah target';

  @override
  String get chooseGoalType => 'Pilih tipe nabung:';

  @override
  String get goalTypeOrdinary => 'Nabung Biasa';

  @override
  String get goalTypeOrdinaryDesc =>
      'Buat target dan catat setoran kapan saja.';

  @override
  String get goalTypeRecurring => 'Nabung Berkala';

  @override
  String get goalTypeRecurringDesc =>
      'Atur jadwal menabung sesuai keinginanmu.';

  @override
  String get recurringLabel => 'Berkala';

  @override
  String percentReached(int percent) {
    return '$percent% tercapai';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get createGoalTitle => 'Buat Nabung';

  @override
  String get editGoalTitle => 'Edit Target';

  @override
  String get goalDetailTitle => 'Detail Target';

  @override
  String get historyTitle => 'Riwayat';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get archiveTitle => 'Arsip';

  @override
  String get viewArchive => 'Lihat arsip catatan nabungmu';

  @override
  String get insufficientBalance =>
      'Saldo tidak mencukupi untuk melakukan penarikan.';

  @override
  String get loadError => 'Data gagal dimuat.';

  @override
  String get underConstruction => 'Layar ini sedang dikerjakan.';
}

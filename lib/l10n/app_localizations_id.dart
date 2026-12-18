// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Nabung Ah';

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
  String collectedValue(String amount) {
    return 'Terkumpul: $amount';
  }

  @override
  String targetValue(String amount) {
    return 'Target: $amount';
  }

  @override
  String percentReached(int percent) {
    return '$percent% tercapai';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get genericError => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get loadError => 'Data gagal dimuat.';

  @override
  String get createGoalTitle => 'Buat Nabung';

  @override
  String get editGoalTitle => 'Edit Target';

  @override
  String get addPhoto => '+Tambah Foto (opsional)';

  @override
  String get changePhoto => 'Ketuk untuk ganti foto';

  @override
  String get colorLabel => 'Warna latar';

  @override
  String get titleLabel => 'Judul';

  @override
  String get titleRequired => 'Judul wajib diisi.';

  @override
  String get startDateLabel => 'Tanggal mulai (opsional)';

  @override
  String get targetLabel => 'Target';

  @override
  String get amountMustBePositive => 'Nominal harus lebih dari 0.';

  @override
  String get initialSavingLabel => 'Tabungan Awal (opsional)';

  @override
  String get scheduleLabel => 'Jadwal';

  @override
  String get freqDaily => 'Harian';

  @override
  String get freqWeekly => 'Mingguan';

  @override
  String get freqMonthly => 'Bulanan';

  @override
  String get recurringAmountLabel => 'Nominal setoran berkala';

  @override
  String get notificationLabel => 'Notifikasi';

  @override
  String get notificationHint => 'Aktifkan notifikasi di pengaturan handphone';

  @override
  String get reminderTimeLabel => 'Jam pengingat';

  @override
  String get currencyLocked =>
      'Mata uang tidak dapat diubah setelah target dibuat.';

  @override
  String get chooseCurrency => 'Pilih mata uang';

  @override
  String get goalDetailTitle => 'Detail Target';

  @override
  String get editTarget => 'Edit target';

  @override
  String get moreActions => 'Menu lainnya';

  @override
  String get archiveAction => 'Arsipkan';

  @override
  String get goalArchived => 'Target dipindahkan ke Arsip.';

  @override
  String get createdLabel => 'Dibuat';

  @override
  String get estimateLabel => 'Estimasi';

  @override
  String durationDays(int count) {
    return '$count hari';
  }

  @override
  String durationWeeks(int count) {
    return '$count minggu';
  }

  @override
  String durationMonths(int count) {
    return '$count bulan';
  }

  @override
  String get periodDay => 'hari';

  @override
  String get periodWeek => 'minggu';

  @override
  String get periodMonth => 'bulan';

  @override
  String estimateLeft(String duration) {
    return '$duration lagi sampai tercapai';
  }

  @override
  String recurringInfo(String amount, String period, String duration) {
    return 'Jika menabung $amount per $period, target tercapai $duration';
  }

  @override
  String get congratulations => 'Selamat target nabungmu sudah tercapai!';

  @override
  String achievedIn(String duration) {
    return 'Tercapai $duration';
  }

  @override
  String get collectedLabel => 'Terkumpul';

  @override
  String get remainingLabel => 'Kurang';

  @override
  String get addSavingButton => '+ Tambah Tabungan';

  @override
  String get historyTitle => 'Riwayat';

  @override
  String get seeAll => 'Lihat semua';

  @override
  String get noTransactions => 'Belum ada transaksi.';

  @override
  String get editTransactionTooltip => 'Edit transaksi';

  @override
  String get addSavingTitle => 'Tambah Tabungan';

  @override
  String get deposit => 'Setor';

  @override
  String get withdraw => 'Tarik';

  @override
  String get amountLabel => 'Nominal';

  @override
  String get dateLabel => 'Tanggal';

  @override
  String get noteLabel => 'Catatan (opsional)';

  @override
  String get depositDisabled =>
      'Target sudah tercapai. Kamu hanya bisa menarik tabungan.';

  @override
  String get insufficientBalance =>
      'Saldo tidak mencukupi untuk melakukan penarikan.';

  @override
  String get editTransactionTitle => 'Edit Transaksi';

  @override
  String get deleteTransactionTitle => 'Hapus transaksi?';

  @override
  String get deleteTransactionMessage =>
      'Transaksi ini akan dihapus dan saldo dihitung ulang.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get countryLabel => 'Negara';

  @override
  String get countryHelp =>
      'Negara yang kamu pilih menentukan bahasa dan mata uang default aplikasi.';

  @override
  String get currencyLabel => 'Mata Uang';

  @override
  String get currencyHelp =>
      'Saat negara diubah, mata uang default ikut berubah. Kamu tetap bisa menyesuaikannya di sini. Target yang sudah dibuat tidak berubah.';

  @override
  String get viewArchive => 'Lihat arsip catatan nabungmu';

  @override
  String get archiveTitle => 'Arsip';

  @override
  String get archiveEmpty => 'Belum ada target di arsip.';

  @override
  String get restoreTitle => 'Kembalikan target ke daftar aktif?';

  @override
  String get restore => 'Aktifkan';

  @override
  String get goalRestored => 'Target dikembalikan.';

  @override
  String get deletePermanentTooltip => 'Hapus permanen';

  @override
  String get deletePermanentTitle => 'Hapus permanen?';

  @override
  String deletePermanentMessage(String name) {
    return '\"$name\" dan seluruh riwayatnya akan dihapus dan tidak bisa dikembalikan.';
  }

  @override
  String get goalDeleted => 'Target dihapus permanen.';

  @override
  String get achievedLabel => 'Tercapai';

  @override
  String get goalMenuTitle => 'Pilih tindakan';

  @override
  String get archiveOptionDesc => 'Pindahkan target ke daftar arsip';

  @override
  String get deleteOption => 'Hapus';

  @override
  String get deleteOptionDesc => 'Hapus pencapaian beserta semua transaksi';

  @override
  String get reminderTitle => 'Waktunya menabung!';

  @override
  String reminderBody(String name, String amount) {
    return 'Sisihkan $amount untuk $name hari ini.';
  }

  @override
  String get editMakesBalanceNegative =>
      'Perubahan ini membuat saldo minus pada salah satu tanggal. Periksa nominal atau tanggalnya.';
}

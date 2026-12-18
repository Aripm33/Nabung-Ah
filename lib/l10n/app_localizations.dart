import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// Nama aplikasi di judul Beranda
  ///
  /// In id, this message translates to:
  /// **'Nabung AH'**
  String get appTitle;

  /// No description provided for @tabOngoing.
  ///
  /// In id, this message translates to:
  /// **'Berjalan'**
  String get tabOngoing;

  /// No description provided for @tabCompleted.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get tabCompleted;

  /// No description provided for @ongoingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} Target sedang berjalan'**
  String ongoingCount(int count);

  /// No description provided for @completedCount.
  ///
  /// In id, this message translates to:
  /// **'{count} Target sudah tercapai'**
  String completedCount(int count);

  /// No description provided for @emptyOngoingTitle.
  ///
  /// In id, this message translates to:
  /// **'Belum ada target aktif'**
  String get emptyOngoingTitle;

  /// No description provided for @emptyOngoingSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Ayo buat target untuk mulai menabung.'**
  String get emptyOngoingSubtitle;

  /// No description provided for @emptyCompletedTitle.
  ///
  /// In id, this message translates to:
  /// **'Belum ada target tercapai'**
  String get emptyCompletedTitle;

  /// No description provided for @emptyCompletedSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Target yang sudah tercapai akan muncul di sini.'**
  String get emptyCompletedSubtitle;

  /// No description provided for @openSettings.
  ///
  /// In id, this message translates to:
  /// **'Buka pengaturan'**
  String get openSettings;

  /// No description provided for @addGoal.
  ///
  /// In id, this message translates to:
  /// **'Tambah target'**
  String get addGoal;

  /// No description provided for @chooseGoalType.
  ///
  /// In id, this message translates to:
  /// **'Pilih tipe nabung:'**
  String get chooseGoalType;

  /// No description provided for @goalTypeOrdinary.
  ///
  /// In id, this message translates to:
  /// **'Nabung Biasa'**
  String get goalTypeOrdinary;

  /// No description provided for @goalTypeOrdinaryDesc.
  ///
  /// In id, this message translates to:
  /// **'Buat target dan catat setoran kapan saja.'**
  String get goalTypeOrdinaryDesc;

  /// No description provided for @goalTypeRecurring.
  ///
  /// In id, this message translates to:
  /// **'Nabung Berkala'**
  String get goalTypeRecurring;

  /// No description provided for @goalTypeRecurringDesc.
  ///
  /// In id, this message translates to:
  /// **'Atur jadwal menabung sesuai keinginanmu.'**
  String get goalTypeRecurringDesc;

  /// No description provided for @recurringLabel.
  ///
  /// In id, this message translates to:
  /// **'Berkala'**
  String get recurringLabel;

  /// No description provided for @collectedValue.
  ///
  /// In id, this message translates to:
  /// **'Terkumpul: {amount}'**
  String collectedValue(String amount);

  /// No description provided for @targetValue.
  ///
  /// In id, this message translates to:
  /// **'Target: {amount}'**
  String targetValue(String amount);

  /// No description provided for @percentReached.
  ///
  /// In id, this message translates to:
  /// **'{percent}% tercapai'**
  String percentReached(int percent);

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @genericError.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan. Coba lagi.'**
  String get genericError;

  /// No description provided for @loadError.
  ///
  /// In id, this message translates to:
  /// **'Data gagal dimuat.'**
  String get loadError;

  /// No description provided for @createGoalTitle.
  ///
  /// In id, this message translates to:
  /// **'Buat Nabung'**
  String get createGoalTitle;

  /// No description provided for @editGoalTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit Target'**
  String get editGoalTitle;

  /// No description provided for @addPhoto.
  ///
  /// In id, this message translates to:
  /// **'+Tambah Foto (opsional)'**
  String get addPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk ganti foto'**
  String get changePhoto;

  /// No description provided for @colorLabel.
  ///
  /// In id, this message translates to:
  /// **'Warna latar'**
  String get colorLabel;

  /// No description provided for @titleLabel.
  ///
  /// In id, this message translates to:
  /// **'Judul'**
  String get titleLabel;

  /// No description provided for @titleRequired.
  ///
  /// In id, this message translates to:
  /// **'Judul wajib diisi.'**
  String get titleRequired;

  /// No description provided for @startDateLabel.
  ///
  /// In id, this message translates to:
  /// **'Tanggal mulai (opsional)'**
  String get startDateLabel;

  /// No description provided for @targetLabel.
  ///
  /// In id, this message translates to:
  /// **'Target'**
  String get targetLabel;

  /// No description provided for @amountMustBePositive.
  ///
  /// In id, this message translates to:
  /// **'Nominal harus lebih dari 0.'**
  String get amountMustBePositive;

  /// No description provided for @initialSavingLabel.
  ///
  /// In id, this message translates to:
  /// **'Tabungan Awal (opsional)'**
  String get initialSavingLabel;

  /// No description provided for @scheduleLabel.
  ///
  /// In id, this message translates to:
  /// **'Jadwal'**
  String get scheduleLabel;

  /// No description provided for @freqDaily.
  ///
  /// In id, this message translates to:
  /// **'Harian'**
  String get freqDaily;

  /// No description provided for @freqWeekly.
  ///
  /// In id, this message translates to:
  /// **'Mingguan'**
  String get freqWeekly;

  /// No description provided for @freqMonthly.
  ///
  /// In id, this message translates to:
  /// **'Bulanan'**
  String get freqMonthly;

  /// No description provided for @recurringAmountLabel.
  ///
  /// In id, this message translates to:
  /// **'Nominal setoran berkala'**
  String get recurringAmountLabel;

  /// No description provided for @notificationLabel.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get notificationLabel;

  /// No description provided for @notificationHint.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan notifikasi di pengaturan handphone'**
  String get notificationHint;

  /// No description provided for @reminderTimeLabel.
  ///
  /// In id, this message translates to:
  /// **'Jam pengingat'**
  String get reminderTimeLabel;

  /// No description provided for @currencyLocked.
  ///
  /// In id, this message translates to:
  /// **'Mata uang tidak dapat diubah setelah target dibuat.'**
  String get currencyLocked;

  /// No description provided for @chooseCurrency.
  ///
  /// In id, this message translates to:
  /// **'Pilih mata uang'**
  String get chooseCurrency;

  /// No description provided for @goalDetailTitle.
  ///
  /// In id, this message translates to:
  /// **'Detail Target'**
  String get goalDetailTitle;

  /// No description provided for @editTarget.
  ///
  /// In id, this message translates to:
  /// **'Edit target'**
  String get editTarget;

  /// No description provided for @moreActions.
  ///
  /// In id, this message translates to:
  /// **'Menu lainnya'**
  String get moreActions;

  /// No description provided for @archiveAction.
  ///
  /// In id, this message translates to:
  /// **'Arsipkan'**
  String get archiveAction;

  /// No description provided for @goalArchived.
  ///
  /// In id, this message translates to:
  /// **'Target dipindahkan ke Arsip.'**
  String get goalArchived;

  /// No description provided for @createdLabel.
  ///
  /// In id, this message translates to:
  /// **'Dibuat'**
  String get createdLabel;

  /// No description provided for @estimateLabel.
  ///
  /// In id, this message translates to:
  /// **'Estimasi'**
  String get estimateLabel;

  /// No description provided for @durationDays.
  ///
  /// In id, this message translates to:
  /// **'{count} hari'**
  String durationDays(int count);

  /// No description provided for @durationWeeks.
  ///
  /// In id, this message translates to:
  /// **'{count} minggu'**
  String durationWeeks(int count);

  /// No description provided for @durationMonths.
  ///
  /// In id, this message translates to:
  /// **'{count} bulan'**
  String durationMonths(int count);

  /// No description provided for @periodDay.
  ///
  /// In id, this message translates to:
  /// **'hari'**
  String get periodDay;

  /// No description provided for @periodWeek.
  ///
  /// In id, this message translates to:
  /// **'minggu'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In id, this message translates to:
  /// **'bulan'**
  String get periodMonth;

  /// No description provided for @estimateLeft.
  ///
  /// In id, this message translates to:
  /// **'{duration} lagi sampai tercapai'**
  String estimateLeft(String duration);

  /// No description provided for @recurringInfo.
  ///
  /// In id, this message translates to:
  /// **'Jika menabung {amount} per {period}, target tercapai {duration}'**
  String recurringInfo(String amount, String period, String duration);

  /// No description provided for @congratulations.
  ///
  /// In id, this message translates to:
  /// **'Selamat target nabungmu sudah tercapai!'**
  String get congratulations;

  /// No description provided for @achievedIn.
  ///
  /// In id, this message translates to:
  /// **'Tercapai {duration}'**
  String achievedIn(String duration);

  /// No description provided for @collectedLabel.
  ///
  /// In id, this message translates to:
  /// **'Terkumpul'**
  String get collectedLabel;

  /// No description provided for @remainingLabel.
  ///
  /// In id, this message translates to:
  /// **'Kurang'**
  String get remainingLabel;

  /// No description provided for @addSavingButton.
  ///
  /// In id, this message translates to:
  /// **'+ Tambah Tabungan'**
  String get addSavingButton;

  /// No description provided for @historyTitle.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get historyTitle;

  /// No description provided for @seeAll.
  ///
  /// In id, this message translates to:
  /// **'Lihat semua'**
  String get seeAll;

  /// No description provided for @noTransactions.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi.'**
  String get noTransactions;

  /// No description provided for @editTransactionTooltip.
  ///
  /// In id, this message translates to:
  /// **'Edit transaksi'**
  String get editTransactionTooltip;

  /// No description provided for @addSavingTitle.
  ///
  /// In id, this message translates to:
  /// **'Tambah Tabungan'**
  String get addSavingTitle;

  /// No description provided for @deposit.
  ///
  /// In id, this message translates to:
  /// **'Setor'**
  String get deposit;

  /// No description provided for @withdraw.
  ///
  /// In id, this message translates to:
  /// **'Tarik'**
  String get withdraw;

  /// No description provided for @amountLabel.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get amountLabel;

  /// No description provided for @dateLabel.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get dateLabel;

  /// No description provided for @noteLabel.
  ///
  /// In id, this message translates to:
  /// **'Catatan (opsional)'**
  String get noteLabel;

  /// No description provided for @depositDisabled.
  ///
  /// In id, this message translates to:
  /// **'Target sudah tercapai. Kamu hanya bisa menarik tabungan.'**
  String get depositDisabled;

  /// No description provided for @insufficientBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo tidak mencukupi untuk melakukan penarikan.'**
  String get insufficientBalance;

  /// No description provided for @editTransactionTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit Transaksi'**
  String get editTransactionTitle;

  /// No description provided for @deleteTransactionTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus transaksi?'**
  String get deleteTransactionTitle;

  /// No description provided for @deleteTransactionMessage.
  ///
  /// In id, this message translates to:
  /// **'Transaksi ini akan dihapus dan saldo dihitung ulang.'**
  String get deleteTransactionMessage;

  /// No description provided for @settingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsTitle;

  /// No description provided for @countryLabel.
  ///
  /// In id, this message translates to:
  /// **'Negara'**
  String get countryLabel;

  /// No description provided for @countryHelp.
  ///
  /// In id, this message translates to:
  /// **'Negara yang kamu pilih menentukan bahasa dan mata uang default aplikasi.'**
  String get countryHelp;

  /// No description provided for @currencyLabel.
  ///
  /// In id, this message translates to:
  /// **'Mata Uang'**
  String get currencyLabel;

  /// No description provided for @currencyHelp.
  ///
  /// In id, this message translates to:
  /// **'Saat negara diubah, mata uang default ikut berubah. Kamu tetap bisa menyesuaikannya di sini. Target yang sudah dibuat tidak berubah.'**
  String get currencyHelp;

  /// No description provided for @viewArchive.
  ///
  /// In id, this message translates to:
  /// **'Lihat arsip catatan nabungmu'**
  String get viewArchive;

  /// No description provided for @archiveTitle.
  ///
  /// In id, this message translates to:
  /// **'Arsip'**
  String get archiveTitle;

  /// No description provided for @archiveEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada target di arsip.'**
  String get archiveEmpty;

  /// No description provided for @restoreTitle.
  ///
  /// In id, this message translates to:
  /// **'Kembalikan target ke daftar aktif?'**
  String get restoreTitle;

  /// No description provided for @restore.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan'**
  String get restore;

  /// No description provided for @goalRestored.
  ///
  /// In id, this message translates to:
  /// **'Target dikembalikan.'**
  String get goalRestored;

  /// No description provided for @deletePermanentTooltip.
  ///
  /// In id, this message translates to:
  /// **'Hapus permanen'**
  String get deletePermanentTooltip;

  /// No description provided for @deletePermanentTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus permanen?'**
  String get deletePermanentTitle;

  /// No description provided for @deletePermanentMessage.
  ///
  /// In id, this message translates to:
  /// **'\"{name}\" dan seluruh riwayatnya akan dihapus dan tidak bisa dikembalikan.'**
  String deletePermanentMessage(String name);

  /// No description provided for @goalDeleted.
  ///
  /// In id, this message translates to:
  /// **'Target dihapus permanen.'**
  String get goalDeleted;

  /// No description provided for @achievedLabel.
  ///
  /// In id, this message translates to:
  /// **'Tercapai'**
  String get achievedLabel;

  /// No description provided for @goalMenuTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih tindakan'**
  String get goalMenuTitle;

  /// No description provided for @archiveOptionDesc.
  ///
  /// In id, this message translates to:
  /// **'Pindahkan target ke daftar arsip'**
  String get archiveOptionDesc;

  /// No description provided for @deleteOption.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get deleteOption;

  /// No description provided for @deleteOptionDesc.
  ///
  /// In id, this message translates to:
  /// **'Hapus pencapaian beserta semua transaksi'**
  String get deleteOptionDesc;

  /// No description provided for @reminderTitle.
  ///
  /// In id, this message translates to:
  /// **'Waktunya menabung!'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In id, this message translates to:
  /// **'Sisihkan {amount} untuk {name} hari ini.'**
  String reminderBody(String name, String amount);

  /// No description provided for @editMakesBalanceNegative.
  ///
  /// In id, this message translates to:
  /// **'Perubahan ini membuat saldo minus pada salah satu tanggal. Periksa nominal atau tanggalnya.'**
  String get editMakesBalanceNegative;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

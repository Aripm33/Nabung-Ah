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

  /// No description provided for @goalDetailTitle.
  ///
  /// In id, this message translates to:
  /// **'Detail Target'**
  String get goalDetailTitle;

  /// No description provided for @historyTitle.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get historyTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsTitle;

  /// No description provided for @archiveTitle.
  ///
  /// In id, this message translates to:
  /// **'Arsip'**
  String get archiveTitle;

  /// No description provided for @viewArchive.
  ///
  /// In id, this message translates to:
  /// **'Lihat arsip catatan nabungmu'**
  String get viewArchive;

  /// No description provided for @insufficientBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo tidak mencukupi untuk melakukan penarikan.'**
  String get insufficientBalance;

  /// No description provided for @loadError.
  ///
  /// In id, this message translates to:
  /// **'Data gagal dimuat.'**
  String get loadError;

  /// No description provided for @underConstruction.
  ///
  /// In id, this message translates to:
  /// **'Layar ini sedang dikerjakan.'**
  String get underConstruction;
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

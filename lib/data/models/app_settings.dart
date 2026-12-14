import 'country.dart';
import 'currency.dart';

/// Pengaturan lokal yang disimpan di SharedPreferences (PRD bagian 8).
class AppSettings {
  const AppSettings({
    required this.country,
    required this.languageCode,
    required this.defaultCurrency,
  });

  /// Bahasa awal Bahasa Indonesia (FR-03).
  static const AppSettings initial = AppSettings(
    country: Country.indonesia,
    languageCode: 'id',
    defaultCurrency: CurrencyCode.idr,
  );

  final Country country;

  /// Disimpan sesuai negara (misalnya `es`), walaupun ARB-nya belum ada.
  final String languageCode;

  /// Hanya nilai awal di formulir. Mata uang target tetap memakai `Goal.currency`.
  final CurrencyCode defaultCurrency;

  String get uiLanguageCode => Country.uiLanguageFor(languageCode);

  AppSettings copyWith({
    Country? country,
    String? languageCode,
    CurrencyCode? defaultCurrency,
  }) {
    return AppSettings(
      country: country ?? this.country,
      languageCode: languageCode ?? this.languageCode,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
    );
  }
}

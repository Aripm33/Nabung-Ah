import '../../core/constants/app_constants.dart';
import 'currency.dart';

/// Pilihan Negara di Pengaturan (FR-03, keputusan no. 1 dan no. 15).
/// Negara menentukan bahasa antarmuka dan mata uang default.
enum Country {
  indonesia('ID', 'id', CurrencyCode.idr, 'Indonesia'),
  english('EN', 'en', CurrencyCode.gbp, 'English'),
  espanol('ES', 'es', CurrencyCode.eur, 'Español'),
  portugues('PT', 'pt', CurrencyCode.eur, 'Português'),
  malaysia('MY', 'ms', CurrencyCode.myr, 'Malaysia');

  const Country(this.code, this.languageCode, this.defaultCurrency, this.label);

  /// Nilai yang disimpan sebagai `country_code`.
  final String code;
  final String languageCode;
  final CurrencyCode defaultCurrency;

  /// Nama negara ditampilkan apa adanya (nama diri, tidak diterjemahkan).
  final String label;

  static Country fromCode(String? code) =>
      values.firstWhere((c) => c.code == code, orElse: () => Country.indonesia);

  /// Bahasa yang benar-benar dipakai antarmuka. ES/PT/MY sementara memakai
  /// English sampai file ARB-nya tersedia.
  static String uiLanguageFor(String languageCode) =>
      AppConstants.translatedLanguages.contains(languageCode)
          ? languageCode
          : AppConstants.fallbackLanguage;
}

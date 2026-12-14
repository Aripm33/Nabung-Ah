import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';
import '../models/country.dart';
import '../models/currency.dart';

/// Menyimpan Pengaturan di SharedPreferences. Pemilik: Anggota 2.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String _countryKey = 'country_code';
  static const String _languageKey = 'language_code';
  static const String _currencyKey = 'default_currency_code';

  AppSettings load() {
    final countryCode = _prefs.getString(_countryKey);
    if (countryCode == null) return AppSettings.initial;
    final country = Country.fromCode(countryCode);
    final currencyCode = _prefs.getString(_currencyKey);
    return AppSettings(
      country: country,
      languageCode: _prefs.getString(_languageKey) ?? country.languageCode,
      defaultCurrency: currencyCode == null
          ? country.defaultCurrency
          : CurrencyCode.fromCode(currencyCode),
    );
  }

  Future<void> save(AppSettings settings) async {
    await _prefs.setString(_countryKey, settings.country.code);
    await _prefs.setString(_languageKey, settings.languageCode);
    await _prefs.setString(_currencyKey, settings.defaultCurrency.code);
  }
}

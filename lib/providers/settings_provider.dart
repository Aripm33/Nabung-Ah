import 'package:flutter/material.dart';

import '../data/models/app_settings.dart';
import '../data/models/country.dart';
import '../data/models/currency.dart';
import '../data/repositories/settings_repository.dart';

/// State Pengaturan: negara, bahasa, dan mata uang default. Pemilik: Anggota 2.
/// Perubahan bahasa langsung berlaku tanpa restart (FR-03).
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._repository) : _settings = _repository.load();

  final SettingsRepository _repository;
  AppSettings _settings;

  AppSettings get settings => _settings;
  Locale get locale => Locale(_settings.uiLanguageCode);

  /// Mengganti negara juga mengganti bahasa dan mata uang default.
  Future<void> setCountry(Country country) async {
    _settings = _settings.copyWith(
      country: country,
      languageCode: country.languageCode,
      defaultCurrency: country.defaultCurrency,
    );
    notifyListeners();
    await _repository.save(_settings);
  }

  /// Mata uang default bisa diganti terpisah. Target lama tidak berubah.
  Future<void> setDefaultCurrency(CurrencyCode currency) async {
    _settings = _settings.copyWith(defaultCurrency: currency);
    notifyListeners();
    await _repository.save(_settings);
  }
}

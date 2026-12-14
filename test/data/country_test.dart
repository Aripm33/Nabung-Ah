import 'package:flutter_test/flutter_test.dart';
import 'package:nabung/data/models/app_settings.dart';
import 'package:nabung/data/models/country.dart';
import 'package:nabung/data/models/currency.dart';

void main() {
  group('Country (keputusan no. 1 dan no. 15)', () {
    test('pemetaan negara ke mata uang default', () {
      expect(Country.indonesia.defaultCurrency, CurrencyCode.idr);
      expect(Country.english.defaultCurrency, CurrencyCode.gbp);
      expect(Country.espanol.defaultCurrency, CurrencyCode.eur);
      expect(Country.portugues.defaultCurrency, CurrencyCode.eur);
      expect(Country.malaysia.defaultCurrency, CurrencyCode.myr);
    });

    test('ES, PT, dan MY sementara memakai antarmuka English', () {
      expect(Country.uiLanguageFor('id'), 'id');
      expect(Country.uiLanguageFor('en'), 'en');
      expect(Country.uiLanguageFor('es'), 'en');
      expect(Country.uiLanguageFor('pt'), 'en');
      expect(Country.uiLanguageFor('ms'), 'en');
    });

    test('kode tidak dikenal kembali ke Indonesia', () {
      expect(Country.fromCode(null), Country.indonesia);
      expect(Country.fromCode('XX'), Country.indonesia);
    });

    test('pengaturan awal Bahasa Indonesia dan Rp', () {
      expect(AppSettings.initial.uiLanguageCode, 'id');
      expect(AppSettings.initial.defaultCurrency, CurrencyCode.idr);
    });
  });
}

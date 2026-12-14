import 'package:flutter/widgets.dart';

import '../data/models/enums.dart';
import '../l10n/app_localizations.dart';

/// Teks yang bergantung pada jadwal (harian, mingguan, bulanan).
extension FrequencyText on AppLocalizations {
  String frequencyLabel(Frequency f) {
    switch (f) {
      case Frequency.daily:
        return freqDaily;
      case Frequency.weekly:
        return freqWeekly;
      case Frequency.monthly:
        return freqMonthly;
    }
  }

  /// "33 bulan", "16 minggu", "5 hari".
  String duration(Frequency f, int count) {
    switch (f) {
      case Frequency.daily:
        return durationDays(count);
      case Frequency.weekly:
        return durationWeeks(count);
      case Frequency.monthly:
        return durationMonths(count);
    }
  }

  /// "hari", "minggu", "bulan".
  String period(Frequency f) {
    switch (f) {
      case Frequency.daily:
        return periodDay;
      case Frequency.weekly:
        return periodWeek;
      case Frequency.monthly:
        return periodMonth;
    }
  }
}

/// Kode bahasa yang sedang dipakai, untuk format nominal dan tanggal.
String localeOf(BuildContext context) => Localizations.localeOf(context).languageCode;

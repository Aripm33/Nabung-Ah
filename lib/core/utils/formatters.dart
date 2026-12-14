import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../data/models/currency.dart';

/// Format nominal dan tanggal (intl). Pemilik: Anggota 2.
class Formatters {
  Formatters._();

  /// Nominal dalam satuan terkecil -> teks, misalnya 3000000 IDR -> "Rp3.000.000".
  static String money(int amount, CurrencyCode currency, String locale) {
    final f = NumberFormat.currency(
      locale: locale,
      symbol: currency.symbol,
      decimalDigits: currency.decimalDigits,
    );
    return f.format(amount / math.pow(10, currency.decimalDigits));
  }

  /// "+Rp30.000" atau "−Rp30.000".
  static String signedMoney(int signedAmount, CurrencyCode currency, String locale) {
    final sign = signedAmount < 0 ? '−' : '+';
    return '$sign${money(signedAmount.abs(), currency, locale)}';
  }

  /// Nominal tanpa simbol, untuk isi kolom input: 3000000 -> "3.000.000".
  static String plainAmount(int amount, CurrencyCode currency, String locale) {
    final f = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: currency.decimalDigits,
    );
    return f.format(amount / math.pow(10, currency.decimalDigits));
  }

  /// Teks input -> satuan terkecil. Null bila kosong atau tidak valid.
  static int? parseAmount(String text, CurrencyCode currency, String locale) {
    final cleaned = text.trim();
    if (cleaned.isEmpty) return null;
    if (currency.decimalDigits == 0) {
      final digits = cleaned.replaceAll(RegExp(r'[^0-9]'), '');
      return digits.isEmpty ? null : int.tryParse(digits);
    }
    final f = NumberFormat.decimalPattern(locale);
    final group = f.symbols.GROUP_SEP;
    final decimal = f.symbols.DECIMAL_SEP;
    final normalized = cleaned.replaceAll(group, '').replaceAll(decimal, '.');
    final value = double.tryParse(normalized);
    if (value == null) return null;
    return (value * math.pow(10, currency.decimalDigits)).round();
  }

  static String date(DateTime date, String locale) =>
      DateFormat('d MMMM yyyy', locale).format(date);

  static String dateTime(DateTime date, String locale) =>
      '${DateFormat('d MMMM yyyy', locale).format(date)}  ${DateFormat('HH:mm').format(date)}';

  static String shortDate(DateTime date) => DateFormat('dd-MM-yyyy').format(date);
}

/// Memberi titik ribuan saat mengetik nominal tanpa desimal (Rupiah).
class ThousandsInputFormatter extends TextInputFormatter {
  ThousandsInputFormatter(this.locale);

  final String locale;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return const TextEditingValue();
    final number = int.tryParse(digits);
    if (number == null) return oldValue;
    final text = NumberFormat.decimalPattern(locale).format(number);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Input formatter yang cocok untuk mata uang tertentu.
List<TextInputFormatter> amountInputFormatters(CurrencyCode currency, String locale) {
  if (currency.decimalDigits == 0) return [ThousandsInputFormatter(locale)];
  return [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
}

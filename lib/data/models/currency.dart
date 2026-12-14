/// Empat mata uang yang didukung (FR-03). Nominal disimpan sebagai bilangan
/// bulat dalam satuan terkecil: IDR satuan penuh, GBP/EUR/MYR dalam sen.
enum CurrencyCode {
  idr('IDR', 'Rp', 0),
  gbp('GBP', '£', 2),
  eur('EUR', '€', 2),
  myr('MYR', 'RM', 2);

  const CurrencyCode(this.code, this.symbol, this.decimalDigits);

  /// Nilai yang disimpan di kolom `currency_code`.
  final String code;
  final String symbol;
  final int decimalDigits;

  static CurrencyCode fromCode(String code) =>
      values.firstWhere((c) => c.code == code, orElse: () => CurrencyCode.idr);
}

import "package:intl/intl.dart";

class FosNumberFormatter {
  static String compactCurrency(num number,
      {String? locale = "en_IN",
      String? name,
      String? symbol,
      int? decimalDigits = 0}) {
    return NumberFormat.compactCurrency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(number);
  }
}

import "package:dls/widgets/cards/amount_formatter_extension.dart";

class FosNumberFormatter {
  static String formatAmount(
    num number, {
    String? symbol = "",
  }) {
    if (number < 100000) {
      // If less than 1 lakh, display actual amount without decimals
      return "${symbol}${number.toInt().toString().toAmountWithCommas}";
    } else if (number < 10000000) {
      // If between 1 lakh and 1 crore, display in lakh representation with two decimal places
      double lakhAmount = number / 100000;
      return "${symbol}${lakhAmount.toStringAsFixed(2).toAmountWithCommas} L";
    } else {
      // If 1 crore or more, display in crore representation with one decimal place
      double croreAmount = number / 10000000;
      return "${symbol}${croreAmount.toStringAsFixed(1).toAmountWithCommas} CR";
    }
  }
}

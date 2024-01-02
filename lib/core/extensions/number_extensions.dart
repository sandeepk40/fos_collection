
import "../constants/app_strings.dart";

extension IntExtension on int {

  String amountInLacsString() {
    var lacsValue = this / 100000;
    return "${lacsValue.removeDecimalZeroFormat()} $kLacs";
  }
}

extension DoubleExtension on double {
  String removeDecimalZeroFormat() {
    RegExp regex = RegExp(r"([.]*0)(?!.*\d)");
    return toString().replaceAll(regex, "");
  }
}
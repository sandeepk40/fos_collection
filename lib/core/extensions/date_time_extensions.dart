import "package:intl/intl.dart";

extension DateTimeExtension on DateTime {
  int numberOfDaysFromCurrentDate() {
    DateTime currentDate = DateTime.now();
    return (currentDate.difference(this).inHours / 24).round();
  }
}

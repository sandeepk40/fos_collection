extension DateTimeExtension on DateTime {
  int numberOfDaysFromCurrentDate() {
    DateTime currentDate = DateTime.now().copyWith(
        hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);
    DateTime pastDate =
        copyWith(hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);
    return currentDate.difference(pastDate).inDays;
  }
}

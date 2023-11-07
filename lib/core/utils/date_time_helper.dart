import "package:intl/intl.dart";

class DateTimeHelper {
  static const String dateFormat_ddMMMyyyy = "dd MMM yyyy";

  static String changeDateFormatAllocatedAccount(String inputDate) {
    final inputFormat = DateFormat("ddMMyyyy");
    final outputFormat = DateFormat("dd MMM yyyy");
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static List<DateTime> getNextSevenDays() {
    List<DateTime> nextSevenDays = [];
    DateTime now = DateTime.now();

    for (int i = 0; i < 8; i++) {
      DateTime nextDay = now.add(Duration(days: i));
      if (now.month == nextDay.month) {
        nextSevenDays.add(nextDay);
      }
    }
    return nextSevenDays;
  }

  static String getDayName(DateTime dateTime) {
    String dayName = DateFormat('EE').format(dateTime);
    return dayName.toUpperCase();
  }
}

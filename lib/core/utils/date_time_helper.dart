import "package:flutter/material.dart";
import "package:intl/intl.dart";

import "../constants/app_constants.dart";
import "../extensions/date_time_extensions.dart";
import "functions_utils.dart";

class DateTimeHelper {
  static const String dateFormatDdMmmYyyy = "dd MMM yyyy";
  static const String dateFormatDdMMyyyy = "dd/MM/yyyy";

  static String changeDateFormatPtpMomHistory(String inputDate) {
    final inputFormat = DateFormat(DateFormater.yyyyMMddTHHmmss);
    final outputFormat = DateFormat(DateFormater.ddMMMyy);
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static DateTime? parseDate(String dateString) {
    return tryFunction(() => DateFormat("yyyy-MM-dd").parse(dateString));
  }

  static DateTime getCalendarDateFromString(String datetime) {
    final outputFormat = DateFormat(DateFormater.yyyyMMdd);
    DateTime date = outputFormat.parse(datetime);
    return date;
  }

  static String getCalendarDate(DateTime datetime) {
    return DateFormat(DateFormater.yyyyMMdd).format(datetime);
  }

  static int getDaysLeftTillSaturday() {
    DateTime now = DateTime.now();
    int currentWeekDays = now.weekday;
    int daysUntilSaturday = DateTime.saturday - currentWeekDays;
    return daysUntilSaturday;
  }

  static DateTime getSelectedCalendarDateFromString(String? dateString) {
    if (dateString == null) {
      return DateTime.now();
    }
    final outputFormat = DateFormat(DateFormater.yyyyMMdd);
    DateTime date = outputFormat.parse(dateString);
    return date;
  }

  static String getMonthFromDate(String inputDate) {
    final inputFormat = DateFormat(DateFormater.yyyyMMdd);
    final outputFormat = DateFormat(DateFormater.mmm);
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static String getDayFromDate(String inputDate) {
    final inputFormat = DateFormat(DateFormater.yyyyMMdd);
    final outputFormat = DateFormat(DateFormater.dd);
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static String getSelectedDateCalendar(DateTime datetime) {
    return DateFormat(DateFormater.mmmyyyy).format(datetime);
  }

  static DateTime getLastDayCalendar() {
    DateTime now = DateTime.now();
    return DateTime(now.year, now.month + 3, 0);
  }

  static String changeDateFormatCalendarDate(DateTime datetime) {
    return DateFormat(DateFormater.yyyyMMdd).format(datetime);
  }

  static String getCurrentCreationDate() {
    return DateFormat(DateFormater.yyyyMMddTHHmmss).format(DateTime.now());
  }

  static String changeDateFormatAllocatedAccount(String inputDate) {
    final inputFormat = DateFormat("ddMMyyyy");
    final outputFormat = DateFormat("dd MMM yyyy");
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static String changeDateFormatRecordPtp(DateTime? dateTime) {
    if (dateTime == null) {
      return "";
    }
    final outputFormat = DateFormat("dd-MM-yyyy");
    final formattedDate = outputFormat.format(dateTime);
    return formattedDate;
  }

  static String getDateddMMMyyyyFormat(DateTime? dateTime) {
    if (dateTime == null) {
      return "";
    }
    final outputFormat = DateFormat("dd-MMM-yyyy");
    final formattedDate = outputFormat.format(dateTime);
    return formattedDate;
  }

  static String changeDateFormatRecordPtpPopup(DateTime? dateTime) {
    if (dateTime == null) {
      return "";
    }
    final outputFormat = DateFormat("dd MMM yyyy, EEEE");
    final formattedDate = outputFormat.format(dateTime);
    return formattedDate;
  }

  static DateTime getDateFromString(String? dateString, [String? formatType]) {
    final outputFormat;
    if (dateString == null) {
      return DateTime.now();
    }
    if (formatType == kDashCharacter) {
      outputFormat = DateFormat("dd-MM-yyyy");
    } else {
      outputFormat = DateFormat("dd/MM/yyyy");
    }
    DateTime date = outputFormat.parse(dateString);
    return date;
  }

  static List<DateTime> getNextCalenderDays(
      {required int numberOfDays, required DateTime dateTime}) {
    List<DateTime> daysList = [];
    for (int i = 0; i < numberOfDays; i++) {
      DateTime nextDay = dateTime.add(Duration(days: i));
      daysList.add(nextDay);
    }
    return daysList;
  }

  static String getDayName(DateTime dateTime) {
    String dayName = DateFormat("EE").format(dateTime);
    return dayName.toUpperCase();
  }

  static List<String> generateTimeSlots(
      int startTime, int endTime, DateTime selectedDate) {
    List<String> timeSlots = [];
    int startingHour = 0;
    startingHour = startingHour;
    TimeOfDay currentTime = TimeOfDay.fromDateTime(roundToNearestHour());
    if (DateTime.now().day == selectedDate.day) {
      if (currentTime.hour >= kStartTime) {
        startingHour = currentTime.hour;
      }
    } else {
      currentTime = TimeOfDay.fromDateTime(DateTime(
          selectedDate.year, selectedDate.month, selectedDate.day, startTime));
    }

    while (currentTime.hour < endTime ||
        (currentTime.hour == endTime && currentTime.minute == 0)) {
      String period = currentTime.period == DayPeriod.am ? "AM" : "PM";
      String formattedTime =
          '${currentTime.hourOfPeriod}:${currentTime.minute.toString().padLeft(2, '0')} $period';
      timeSlots.add(formattedTime);
      currentTime = currentTime.replacing(
          hour: currentTime.hour + 1, minute: currentTime.minute);
    }
    return timeSlots;
  }

  static DateTime roundToNearestHour() {
    DateTime now = DateTime.now();
    int remainingMinutes = 60 - now.minute;
    return now.add(Duration(minutes: remainingMinutes));
  }

  static DateTime dayOfToday() {
    DateTime currentDate = DateTime.now();
    return DateTime(currentDate.year, currentDate.month, currentDate.day)
        .toLocal();
  }

  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  static DateTime? lastServerSyncDate(String? severLastSyncTimeString) {
    if (severLastSyncTimeString?.isNotEmpty ?? false) {
      DateFormat serverFormat = DateFormat(DateFormater.yyyyMMddTHHmmss);
      DateTime? serverLastSyncDateTime =
          tryFunction(() => serverFormat.parse(severLastSyncTimeString!));
      return serverLastSyncDateTime;
    }
    return null;
  }

  static bool isGreaterOrEqualToDateTime(
      DateTime dateTimeOne, DateTime dateTimeTwo) {
    if (dateTimeOne.isAfter(dateTimeTwo) ||
        (dateTimeOne.isAtSameMomentAs(dateTimeTwo))) {
      return true;
    } else {
      return false;
    }
  }

  static DateTime dayOfDate(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day);
  }

  static bool checkDateWithinDays(String date, int days,
      {String dateFormat = DateFormater.yyyyMMdd}) {
    if (date.isNotEmpty) {
      DateTime requestedDate = DateFormat(dateFormat).parse(date);
      if (requestedDate.numberOfDaysFromCurrentDate() <= days) {
        return true;
      }
    }
    return false;
  }

  static String? changeDateFormat(String? inputDate,
      {String dateFormat = DateFormater.yyyyMMdd}) {
    if (inputDate != null && inputDate.isNotEmpty) {
      final inputFormat = DateFormat(dateFormat);
      final outputFormat = DateFormat(DateFormater.ddMMMyyyy);
      final parsedDate = tryFunction(() => inputFormat.parse(inputDate));
      if (parsedDate != null) {
        return outputFormat.format(parsedDate);
      }
    }
    return null;
  }

  static String? getFormatDateForCollectPaymentToPaymentHistoryDB(
      String? inputDate) {
    if (inputDate == null) {
      return null;
    }
    final parsedDate =
        tryFunction(() => DateFormat(DateFormater.ddMMyyyy).parse(inputDate));
    return getFormatDateForPaymentHistoryDB(parsedDate);
  }

  static String? getFormatDateForPaymentHistoryDB(DateTime? parsedDate) {
    if (parsedDate == null) {
      return null;
    }
    final format = DateFormat(DateFormater.yyyyMMddHHmmss);
    final formattedDate = format.format(parsedDate);
    return formattedDate;
  }

  static String getCollectionsLastSyncedDate(DateTime? dateTime) {
    String formattedDate = "";
    if (dateTime != null) {
      formattedDate = DateFormat(DateFormater.ddMMMyyyyhhmma).format(dateTime);
    }
    return formattedDate;
  }

  static bool isNotExpired(
      {required DateTime currentDate, required DateTime futureDate}) {
    return currentDate.isBefore(futureDate);
  }
}

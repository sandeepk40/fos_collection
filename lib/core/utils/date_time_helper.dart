import "package:flutter/material.dart";
import "package:intl/intl.dart";

import "../constants/app_constants.dart";

class DateTimeHelper {
  static const String dateFormat_ddMMMyyyy = "dd MMM yyyy";

  static String changeDateFormatAllocatedAccount(String inputDate) {
    final inputFormat = DateFormat("ddMMyyyy");
    final outputFormat = DateFormat("dd MMM yyyy");
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }

  static List<DateTime> getNextDays(int numberOfDays, DateTime dateTime) {
    List<DateTime> nextSevenDays = [];
    for (int i = 0; i < numberOfDays; i++) {
      DateTime nextDay = dateTime.add(Duration(days: i));
      if (dateTime.month == nextDay.month) {
        nextSevenDays.add(nextDay);
      }
    }
    return nextSevenDays;
  }

  static String getDayName(DateTime dateTime) {
    String dayName = DateFormat('EE').format(dateTime);
    return dayName.toUpperCase();
  }

  static List<String> generateTimeSlots(int startingHour, int endingHour) {
    List<String> timeSlots = [];
    int startingHour = kStartTimeHour;
    TimeOfDay startTime = TimeOfDay.fromDateTime(roundToNearestHour());
    if (startTime.hour >= kStartTimeHour) {
      startingHour = startTime.hour;
    }
    while (startTime.hour < endingHour ||
        (startTime.hour == endingHour && startTime.minute == 0)) {
      String period = startTime.period == DayPeriod.am ? 'AM' : 'PM';
      String formattedTime =
          '${startTime.hourOfPeriod}:${startTime.minute.toString().padLeft(2, '0')} $period';
      timeSlots.add(formattedTime);
      startTime = startTime.replacing(
          hour: startTime.hour + 1, minute: startTime.minute);
    }
    return timeSlots;
  }

  static DateTime roundToNearestHour() {
    DateTime now = DateTime.now();
    int remainingMinutes = 60 - now.minute;
    return now.add(Duration(minutes: remainingMinutes));
  }
}

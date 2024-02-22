import "package:equatable/equatable.dart";

import "../../../../core/collection_enums.dart";

class ActivitiesCalendarEntity extends Equatable {
  String date;
  int ptpCount;
  int followupCount;
  int cycleCount;
  int total;
  CalendarNudgeType calendarNudgeType;

  ActivitiesCalendarEntity(
      {required this.date,
      required this.ptpCount,
      required this.followupCount,
      required this.cycleCount,
      required this.calendarNudgeType,
      required this.total});

  @override
  List<Object?> get props =>
      [date, ptpCount, followupCount, cycleCount, total, calendarNudgeType];
}

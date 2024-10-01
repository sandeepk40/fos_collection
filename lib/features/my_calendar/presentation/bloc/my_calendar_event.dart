part of "my_calendar_bloc.dart";

sealed class MyCalendarEvent {}

final class ChangeCalendarFormat extends MyCalendarEvent {
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;
  bool isToggleCalendar;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? date;
  CalendarActivityType? calendarActivityType;

  ChangeCalendarFormat({
    required this.currentCalendarFormat,
    required this.toggleCalendarFormat,
    required this.isToggleCalendar,
    this.startDate,
    this.endDate,
    this.date,
    this.calendarActivityType,
  });
}

final class IntialHeatIntensityApiEvent extends MyCalendarEvent {
  ReporteeEntity? selectedReporteeDetailsEntity;

  IntialHeatIntensityApiEvent({this.selectedReporteeDetailsEntity});
}

final class ChangedCalendarMonthEvent extends MyCalendarEvent {}

final class ActivitiesCalendarApiEvent extends MyCalendarEvent {
  DateTime? startDate;
  DateTime? endDate;
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;

  ActivitiesCalendarApiEvent({
    this.startDate,
    this.endDate,
    this.currentCalendarFormat,
    this.toggleCalendarFormat,
  });
}

final class AllocatedAccountsApiEvent extends MyCalendarEvent {
  DateTime? date;
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;
  CalendarActivityType? calendarActivityType;

  AllocatedAccountsApiEvent({
    this.date,
    this.currentCalendarFormat,
    this.toggleCalendarFormat,
    this.calendarActivityType,
  });
}

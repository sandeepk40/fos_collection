part of 'my_calendar_bloc.dart';

@immutable
abstract class MyCalendarEvent {}

class ChangeCalendarFormat extends MyCalendarEvent {
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;
  bool isToggleCalendar;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? date;

  ChangeCalendarFormat({
    required this.currentCalendarFormat,
    required this.toggleCalendarFormat,
    required this.isToggleCalendar,
    this.startDate,
    this.endDate,
    this.date,
  });
}

class ActivitiesCalendarApiEvent extends MyCalendarEvent {
  DateTime? startDate;
  DateTime? endDate;

  ActivitiesCalendarApiEvent({this.startDate, this.endDate});
}

class AllocatedAccountsApiEvent extends MyCalendarEvent {
  DateTime? date;
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;

  AllocatedAccountsApiEvent({
    this.date,
    this.currentCalendarFormat,
    this.toggleCalendarFormat,
  });
}

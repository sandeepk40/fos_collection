part of 'my_calendar_bloc.dart';

@immutable
abstract class MyCalendarEvent {}

class ChangeCalendarFormat extends MyCalendarEvent {
  CalendarFormat? currentCalendarFormat;
  CalendarFormat? toggleCalendarFormat;

  ChangeCalendarFormat(
      {required this.currentCalendarFormat,
      required this.toggleCalendarFormat});
}

class ActivitiesCalendarApiEvent extends MyCalendarEvent {
  DateTime? startDate;
  DateTime? endDate;

  ActivitiesCalendarApiEvent({this.startDate, this.endDate});
}

class AllocatedAccountsApiEvent extends MyCalendarEvent {
  DateTime? date;

  AllocatedAccountsApiEvent({this.date});
}

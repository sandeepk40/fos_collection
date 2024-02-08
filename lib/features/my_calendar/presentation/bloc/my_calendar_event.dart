part of 'my_calendar_bloc.dart';

@immutable
abstract class MyCalendarEvent {}

class ChangeCalendarFormat extends MyCalendarEvent {
  CalendarFormat calendarFormat;

  ChangeCalendarFormat({required this.calendarFormat});
}

class AllocatedAccountsApiEvent extends MyCalendarEvent {
  DateTime? startDate;
  DateTime? endDate;

  AllocatedAccountsApiEvent({this.startDate, this.endDate});
}

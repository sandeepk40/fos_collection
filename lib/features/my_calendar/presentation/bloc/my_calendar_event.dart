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

class AllocatedAccountsApiEvent extends MyCalendarEvent {
  DateTime? startDate;
  DateTime? endDate;

  AllocatedAccountsApiEvent({this.startDate, this.endDate});
}

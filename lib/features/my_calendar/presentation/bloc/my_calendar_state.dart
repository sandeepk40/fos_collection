part of 'my_calendar_bloc.dart';

enum MyCalendarScreenStatus {
  initial,
  changeCalendarFormat,
  allocatedAccountsSuccess,
  allocatedAccountsNotFound,
  allocatedAccountsFailure,
  loading,
  none,
}

class MyCalendarDataState extends Equatable {
  MyCalendarDataState(
      {required this.toggleCalendarFormat,
      required this.currentCalendarFormat,
      this.key,
      this.errorMessage,
      this.activitiesCalendar,
      this.calendarNudgeType,
      this.selectedDate,
      this.rangeStartDate,
      this.rangeEndDate,
      this.allAllocatedAccounts,
      this.ptpAllocatedAccounts,
      this.cycleDueAllocatedAccounts,
      this.followUpAllocatedAccounts,
      this.calendarActivityType,
      this.myCalendarScreenStatus});

  CalendarFormat toggleCalendarFormat;
  CalendarFormat currentCalendarFormat;
  MyCalendarScreenStatus? myCalendarScreenStatus;
  DateTime? selectedDate;
  final DateTime? rangeStartDate;
  final DateTime? rangeEndDate;
  final Key? key;
  final String? errorMessage;
  final CalendarNudgeType? calendarNudgeType;
  List<AllocatedAccountEntity>? allAllocatedAccounts;
  List<AllocatedAccountEntity>? ptpAllocatedAccounts;
  List<AllocatedAccountEntity>? cycleDueAllocatedAccounts;
  List<AllocatedAccountEntity>? followUpAllocatedAccounts;
  List<ActivitiesCalendarEntity>? activitiesCalendar;
  CalendarActivityType? calendarActivityType;

  MyCalendarDataState copyWith({
    Key? key,
    final CalendarFormat? toggleCalendarFormat,
    final CalendarFormat? currentCalendarFormat,
    final CalendarNudgeType? calendarNudgeType,
    final MyCalendarScreenStatus? myCalendarScreenStatus,
    final List<AllocatedAccountEntity>? allAllocatedAccounts,
    final List<AllocatedAccountEntity>? ptpAllocatedAccounts,
    final List<AllocatedAccountEntity>? cycleDueAllocatedAccounts,
    final List<AllocatedAccountEntity>? followUpAllocatedAccounts,
    List<ActivitiesCalendarEntity>? activitiesCalendar,
    final DateTime? selectedDate,
    final DateTime? rangeStartDate,
    final DateTime? rangeEndDate,
    final String? errorMessage,
    final CalendarActivityType? calendarActivityType,
  }) {
    return MyCalendarDataState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? this.errorMessage,
      activitiesCalendar: activitiesCalendar ?? this.activitiesCalendar,
      toggleCalendarFormat: toggleCalendarFormat ?? this.toggleCalendarFormat,
      currentCalendarFormat:
          currentCalendarFormat ?? this.currentCalendarFormat,
      calendarNudgeType: calendarNudgeType ?? this.calendarNudgeType,
      allAllocatedAccounts: allAllocatedAccounts ?? this.allAllocatedAccounts,
      ptpAllocatedAccounts: ptpAllocatedAccounts ?? this.ptpAllocatedAccounts,
      cycleDueAllocatedAccounts:
          cycleDueAllocatedAccounts ?? this.cycleDueAllocatedAccounts,
      followUpAllocatedAccounts:
          followUpAllocatedAccounts ?? this.followUpAllocatedAccounts,
      myCalendarScreenStatus:
          myCalendarScreenStatus ?? this.myCalendarScreenStatus,
      selectedDate: selectedDate ?? this.selectedDate,
      rangeStartDate: rangeStartDate ?? this.rangeStartDate,
      rangeEndDate: rangeEndDate ?? this.rangeEndDate,
      calendarActivityType: calendarActivityType ?? null,
    );
  }

  @override
  List<Object?> get props => [
        toggleCalendarFormat,
        currentCalendarFormat,
        key,
        selectedDate,
        myCalendarScreenStatus,
        allAllocatedAccounts,
        ptpAllocatedAccounts,
        cycleDueAllocatedAccounts,
        followUpAllocatedAccounts,
        calendarNudgeType,
        errorMessage,
        activitiesCalendar,
        rangeStartDate,
        rangeEndDate,
        calendarActivityType,
      ];
}

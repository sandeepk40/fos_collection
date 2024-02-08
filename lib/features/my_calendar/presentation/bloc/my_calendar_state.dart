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
      {required this.calendarFormat,
      this.key,
      this.errorMessage,
      this.calendarNudgeType,
      this.selectedDate,
      this.allAllocatedAccounts,
      this.ptpAllocatedAccounts,
      this.cycleDueAllocatedAccounts,
      this.followUpAllocatedAccounts,
      this.myCalendarScreenStatus});

  CalendarFormat calendarFormat;
  MyCalendarScreenStatus? myCalendarScreenStatus;
  DateTime? selectedDate;
  final Key? key;
  final String? errorMessage;
  final CalendarNudgeType? calendarNudgeType;
  List<AllocatedAccountEntity>? allAllocatedAccounts;
  List<AllocatedAccountEntity>? ptpAllocatedAccounts;
  List<AllocatedAccountEntity>? cycleDueAllocatedAccounts;
  List<AllocatedAccountEntity>? followUpAllocatedAccounts;

  MyCalendarDataState copyWith({
    Key? key,
    final CalendarFormat? calendarFormat,
    final CalendarNudgeType? calendarNudgeType,
    final MyCalendarScreenStatus? myCalendarScreenStatus,
    final List<AllocatedAccountEntity>? allAllocatedAccounts,
    final List<AllocatedAccountEntity>? ptpAllocatedAccounts,
    final List<AllocatedAccountEntity>? cycleDueAllocatedAccounts,
    final List<AllocatedAccountEntity>? followUpAllocatedAccounts,
    final DateTime? selectedDate,
    final String? errorMessage,
  }) {
    return MyCalendarDataState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? this.errorMessage,
      calendarFormat: calendarFormat ?? this.calendarFormat,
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
    );
  }

  @override
  List<Object?> get props => [
        calendarFormat,
        key,
        selectedDate,
        myCalendarScreenStatus,
        allAllocatedAccounts,
        ptpAllocatedAccounts,
        cycleDueAllocatedAccounts,
        followUpAllocatedAccounts,
        calendarNudgeType,
        errorMessage,
      ];
}

part of "my_calendar_bloc.dart";

enum MyCalendarScreenStatus {
  initial,
  changeCalendarFormat,
  allocatedAccountsSuccess,
  allocatedAccountsNotFound,
  allocatedAccountsFailure,
  changedCalendarMonth,
  updateHeatIntensity,
  loading,
  none,
}

final class MyCalendarDataState extends Equatable {
  MyCalendarDataState(
      {required this.toggleCalendarFormat,
      required this.currentCalendarFormat,
      this.key,
      this.allCount,
      this.ptpCount,
      this.cycleDueCount,
      this.followUpCount,
      this.errorMessage,
      this.activitiesCalendar,
      this.calendarNudgeType,
      this.userInfoEntity,
      this.selectedDate,
      this.rangeStartDate,
      this.isConnected,
      this.isUpdateCalendar,
      this.highIntensityDates,
      this.lowIntensityDates,
      this.rangeEndDate,
      this.allAllocatedAccounts,
      this.ptpAllocatedAccounts,
      this.cycleDueAllocatedAccounts,
      this.followUpAllocatedAccounts,
      this.calendarActivityType,
      this.reporteeEntity,
      this.selectedReportee,
      this.myCalendarScreenStatus});

  CalendarFormat toggleCalendarFormat;
  CalendarFormat currentCalendarFormat;
  List<ReporteeEntity>? reporteeEntity;
  ReporteeEntity? selectedReportee;
  MyCalendarScreenStatus? myCalendarScreenStatus;
  DateTime? selectedDate;
  final DateTime? rangeStartDate;
  final DateTime? rangeEndDate;
  final Key? key;
  final String? errorMessage;
  final int? allCount;
  final int? ptpCount;
  final int? cycleDueCount;
  final int? followUpCount;
  final UserInfoEntity? userInfoEntity;
  final CalendarNudgeType? calendarNudgeType;
  List<AllocatedAccountEntity>? allAllocatedAccounts;
  List<AllocatedAccountEntity>? ptpAllocatedAccounts;
  List<AllocatedAccountEntity>? cycleDueAllocatedAccounts;
  List<AllocatedAccountEntity>? followUpAllocatedAccounts;
  List<WeekViewCalendarEntity>? activitiesCalendar;
  CalendarActivityType? calendarActivityType;
  bool? isConnected;
  bool? isUpdateCalendar;
  List<DateTime>? highIntensityDates;
  List<DateTime>? lowIntensityDates;

  MyCalendarDataState copyWith(
      {Key? key,
      final CalendarFormat? toggleCalendarFormat,
      final CalendarFormat? currentCalendarFormat,
      final CalendarNudgeType? calendarNudgeType,
      final MyCalendarScreenStatus? myCalendarScreenStatus,
      final List<AllocatedAccountEntity>? allAllocatedAccounts,
      final List<AllocatedAccountEntity>? ptpAllocatedAccounts,
      final List<AllocatedAccountEntity>? cycleDueAllocatedAccounts,
      final List<AllocatedAccountEntity>? followUpAllocatedAccounts,
      List<WeekViewCalendarEntity>? activitiesCalendar,
      final DateTime? selectedDate,
      final DateTime? rangeStartDate,
      final DateTime? rangeEndDate,
      final String? errorMessage,
      final int? allCount,
      final int? ptpCount,
      final int? cycleDueCount,
      final int? followUpCount,
      final bool? isConnected,
      final bool? isUpdateCalendar,
      final CalendarActivityType? calendarActivityType,
      final UserInfoEntity? userInfoEntity,
      List<DateTime>? highIntensityDates,
      List<ReporteeEntity>? reporteeEntity,
      ReporteeEntity? selectedReportee,
      List<DateTime>? lowIntensityDates}) {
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
      ptpCount: ptpCount ?? this.ptpCount,
      cycleDueCount: cycleDueCount ?? this.cycleDueCount,
      followUpCount: followUpCount ?? this.followUpCount,
      allCount: allCount ?? this.allCount,
      isConnected: isConnected ?? this.isConnected,
      userInfoEntity: userInfoEntity ?? this.userInfoEntity,
      highIntensityDates: highIntensityDates ?? this.highIntensityDates,
      lowIntensityDates: lowIntensityDates ?? this.lowIntensityDates,
      selectedReportee: selectedReportee ?? this.selectedReportee,
      reporteeEntity: reporteeEntity ?? this.reporteeEntity,
      isUpdateCalendar: isUpdateCalendar ?? false,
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
        allCount,
        ptpCount,
        cycleDueCount,
        followUpCount,
        isConnected,
        highIntensityDates,
        lowIntensityDates,
        userInfoEntity,
        reporteeEntity,
        selectedReportee,
        isUpdateCalendar,
      ];
}

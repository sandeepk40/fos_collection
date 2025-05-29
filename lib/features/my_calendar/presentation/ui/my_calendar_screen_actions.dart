import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:table_calendar/table_calendar.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../domain/entities/reportee_entity.dart";
import "../bloc/my_calendar_bloc.dart";

class MyCalendarScreenActions {
  MyCalendarScreenActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
          builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }

  void callActivitiesCalendarApiEvent(BuildContext context,
      {DateTime? startDate, DateTime? endDate}) {
    BlocProvider.of<MyCalendarBloc>(context).add(
        ActivitiesCalendarApiEvent(startDate: startDate, endDate: endDate));
  }

  void callIntialHeatIntensityApiEvent(BuildContext context,
      {required ReporteeEntity? reporteeDetailsEntity}) {
    BlocProvider.of<MyCalendarBloc>(context).add(IntialHeatIntensityApiEvent(
        selectedReporteeDetailsEntity: reporteeDetailsEntity));
  }

  void callAllocatedAccountApiEvent(BuildContext context, {DateTime? date}) {
    BlocProvider.of<MyCalendarBloc>(context)
        .add(AllocatedAccountsApiEvent(date: date));
  }

  void onChangeCalendarMonth({required BuildContext context}) {
    BlocProvider.of<MyCalendarBloc>(context).add(ChangedCalendarMonthEvent());
  }

  void onChangeCalendarFormat(
      {required BuildContext context,
      CalendarFormat? currentCalendarFormat,
      CalendarFormat? toggleCalendarformat,
      bool? isToggle,
      CalendarActivityType? calendarActivityType,
      DateTime? dateSelected}) {
    BlocProvider.of<MyCalendarBloc>(context).add(ChangeCalendarFormat(
        currentCalendarFormat: currentCalendarFormat,
        toggleCalendarFormat: toggleCalendarformat,
        date: dateSelected,
        calendarActivityType: calendarActivityType,
        isToggleCalendar: isToggle ?? false));
  }
}

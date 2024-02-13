import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:table_calendar/table_calendar.dart";

import "../../../../core/constants/app_constants.dart";
import "../bloc/my_calendar_bloc.dart";

class MyCalendarScreenActions {
  MyCalendarScreenActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void callAllocatedAccountApiEvent(BuildContext context,
      {DateTime? startDate, DateTime? endDate}) {
    BlocProvider.of<MyCalendarBloc>(context)
        .add(AllocatedAccountsApiEvent(startDate: startDate, endDate: endDate));
  }

  void onChangeCalendarFormat(
      {required BuildContext context,
      CalendarFormat? currentCalendarFormat,
      CalendarFormat? toggleCalendarformat}) {
    BlocProvider.of<MyCalendarBloc>(context).add(ChangeCalendarFormat(
        currentCalendarFormat: currentCalendarFormat,
        toggleCalendarFormat: toggleCalendarformat));
  }
}

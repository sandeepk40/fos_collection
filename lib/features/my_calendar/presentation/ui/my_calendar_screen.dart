import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:table_calendar/table_calendar.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../my_calendar_widget_keys.dart";
import "../bloc/my_calendar_bloc.dart";
import "components/calendar_accounts_list_widget.dart";
import '../../../../core/components/calendar/calendar_widget.dart';
import '../../../../core/components/calendar/toggle_button_calendar_widget.dart';
import "my_calendar_screen_actions.dart";

class MyCalendarScreen extends StatelessWidget {
  final MyCalendarScreenActions? calendarScreenActions;

  MyCalendarScreen({this.calendarScreenActions});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCalendarBloc()
        ..add(AllocatedAccountsApiEvent(date: DateTime.now())),
      child: CalendarView(
        calendarScreenActions:
            calendarScreenActions ?? MyCalendarScreenActions(),
      ),
    );
  }
}

class CalendarView extends StatelessWidget {
  final MyCalendarScreenActions? calendarScreenActions;

  CalendarView({this.calendarScreenActions});

  // DateTime _focusedDay = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: MyCalendarWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: const EdgeInsets.only(left: Constants.kPadding16),
          child: Text(
            context.collectionCommonLocalization.myCalendar,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
          ),
          onPressed: () {
            calendarScreenActions?.onBackButtonTap();
          },
        ),
        trailingIcons: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: Constants.kSize20),
            child: BlocConsumer<MyCalendarBloc, MyCalendarDataState>(
              listener: (context, state) {},
              builder: (context, state) {
                return ToggleButtonCalendarWidget(
                  selectedToggle:
                      state.toggleCalendarFormat == CalendarFormat.week
                          ? [true, false]
                          : [false, true],
                  onToggleSelectioncallback: (value) {
                    calendarScreenActions?.onChangeCalendarFormat(
                        context: context,
                        isToggle: true,
                        toggleCalendarformat: value == 0
                            ? CalendarFormat.week
                            : CalendarFormat.month);
                  },
                );
              },
            ),
          )
        ],
      ),
      body: BlocConsumer<MyCalendarBloc, MyCalendarDataState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(Constants.kSize20),
                  child: CalendarWidget(
                    selectedDate: state.selectedDate,
                    rangeStartDate: state.rangeStartDate,
                    rangeEndDate: state.rangeEndDate,
                    onRangeSelection: (startDate, endDate) {
                      calendarScreenActions?.callActivitiesCalendarApiEvent(
                          context,
                          startDate: startDate,
                          endDate: endDate);
                    },
                    onSingleDaySelection: (selectedDate) {
                      calendarScreenActions?.callAllocatedAccountApiEvent(
                          context,
                          date: selectedDate);
                    },
                    calendarFormat: state.currentCalendarFormat,
                    availableFormats: {
                      CalendarFormat.week:
                          context.collectionCommonLocalization.day,
                      CalendarFormat.month:
                          context.collectionCommonLocalization.week,
                    },
                    selectedCalendarFormat: state.toggleCalendarFormat,
                  ),
                ),
                Expanded(
                  child: CalendarAccountsListWidget(
                    myCalendarScreenActions: calendarScreenActions,
                    calendarFormat: state.currentCalendarFormat,
                    onFormatChanged: (calendarFormat) {
                      calendarScreenActions?.onChangeCalendarFormat(
                          isToggle: false,
                          context: context,
                          currentCalendarFormat: calendarFormat);
                    },
                  ),
                  // child: _PeopleDraggableSheet(onFormatChanged: onFormatChanged),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

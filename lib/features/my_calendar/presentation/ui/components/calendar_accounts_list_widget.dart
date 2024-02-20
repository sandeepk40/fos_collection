import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/tabs/tab_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:table_calendar/table_calendar.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_list_widget.dart";
import "../../../my_calendar_widget_keys.dart";
import "../../bloc/my_calendar_bloc.dart";
import "../my_calendar_screen_actions.dart";
import "day_wise_summary_card_widget.dart";
import "day_wise_summary_header_widget.dart";
import "nudge_activity_widget.dart";

class CalendarAccountsListWidget extends StatefulWidget {
  final Function(CalendarFormat) onFormatChanged;
  final CalendarFormat calendarFormat;
  MyCalendarScreenActions? myCalendarScreenActions;

  CalendarAccountsListWidget(
      {Key? key,
      required this.onFormatChanged,
      required this.calendarFormat,
      this.myCalendarScreenActions})
      : super(key: key);

  @override
  State<CalendarAccountsListWidget> createState() =>
      _CalendarAccountsListWidgetState();
}

class _CalendarAccountsListWidgetState extends State<CalendarAccountsListWidget>
    with TickerProviderStateMixin {
  double top = 0;
  double initY = double.nan;
  late double dy;
  late double height;
  static const double triggerDy = 80;

  @override
  void initState() {
    super.initState();
  }

  Future<bool> getNetWorkStatus() async {
    return CommonUtils.getNetworkStatus();
  }

  double calculateTopSpace(MyCalendarDataState state) {
    if (state.myCalendarScreenStatus ==
            MyCalendarScreenStatus.allocatedAccountsSuccess &&
        state.calendarNudgeType != CalendarNudgeType.none) {
      return top + Constants.kSize48;
    } else {
      return top;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      height = constraints.maxHeight;
      return GestureDetector(
        onPanEnd: (details) {
          setState(() {
            top = 0;
            height = constraints.maxHeight;
          });
        },
        onPanUpdate: (details) {
          initY = initY.isNaN ? details.globalPosition.dy : initY;
          var dy = details.globalPosition.dy - initY;
          initY = details.globalPosition.dy;

          final newTop = top + dy;

          if (widget.calendarFormat == CalendarFormat.month) {
            if (dy > 0) {
              return;
            }
            if (newTop <= -triggerDy) {
              widget.onFormatChanged(CalendarFormat.week);
              top = 0;
              return;
            }
          }

          if (widget.calendarFormat == CalendarFormat.week) {
            if (dy < 0) {
              return;
            }
            if (newTop >= triggerDy) {
              widget.onFormatChanged(CalendarFormat.month);
              top = 0;
              return;
            }
          }

          setState(() {
            top = newTop;
          });
        },
        onTapDown: (details) {
          initY = details.globalPosition.dy;
          top = 0;
          height = constraints.maxHeight;
        },
        child: BlocConsumer<MyCalendarBloc, MyCalendarDataState>(
          listener: (context, state) {
            if (state.myCalendarScreenStatus ==
                MyCalendarScreenStatus.allocatedAccountsFailure) {
              context.showSnackBarView(
                  state.errorMessage ??
                      context.collectionCommonLocalization.failureText,
                  key: MyCalendarWidgetKeys.failureSnakbar);
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                if (state.myCalendarScreenStatus ==
                        MyCalendarScreenStatus.allocatedAccountsSuccess &&
                    state.calendarNudgeType != CalendarNudgeType.none) ...[
                  NudgeActivityWidget(
                    nudgeTextColor: state.calendarNudgeType ==
                            CalendarNudgeType.highActivity
                        ? context.getColor(AppColor.dark_error_red)
                        : context.getColor(AppColor.secondary_orange),
                    nudgeText: state.calendarNudgeType ==
                            CalendarNudgeType.highActivity
                        ? context.collectionCommonLocalization.highActivityToday
                        : context.collectionCommonLocalization.lowActivityToday,
                    nudgeBackground: state.calendarNudgeType ==
                            CalendarNudgeType.highActivity
                        ? context.getColor(AppColor.primary_red_background2)
                        : context.getColor(AppColor.secondary_orange_light),
                  ),
                ],
                Positioned(
                  top: calculateTopSpace(state),
                  left: 0,
                  width: constraints.maxWidth,
                  child: Container(
                    width: double.infinity,
                    height: height,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(Constants.kSize8),
                          topRight: Radius.circular(Constants.kSize8),
                        ),
                      ),
                      shadows: [
                        BoxShadow(
                          color: context.getColor(AppColor.primary_light_grey1),
                          blurRadius: Constants.kSize24,
                          offset: Offset(0, Constants.kSize4),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: Constants.kSize14,
                              horizontal: Constants.kSize80),
                          child: Container(
                            width: Constants.kSize88,
                            height: Constants.kSize4,
                            color:
                                context.getColor(AppColor.primary_light_grey1),
                          ),
                        ),
                        if (state.myCalendarScreenStatus ==
                            MyCalendarScreenStatus
                                .allocatedAccountsNotFound) ...[
                          Expanded(
                              key: MyCalendarWidgetKeys.noDataFound,
                              child: NoDataFoundWidget())
                        ],
                        if (state.myCalendarScreenStatus ==
                            MyCalendarScreenStatus
                                .allocatedAccountsSuccess) ...[
                          if (state.toggleCalendarFormat ==
                              CalendarFormat.month) ...[
                            Expanded(
                              key: MyCalendarWidgetKeys.calendarWeekViewListing,
                              child: Padding(
                                padding: EdgeInsets.only(
                                    bottom: state.calendarNudgeType !=
                                            CalendarNudgeType.none
                                        ? Constants.kSize48
                                        : 0.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    DayWiseSummaryHeaderWidget(
                                      ptpCount: state.ptpCount.toString(),
                                      cycleDueCount:
                                          state.cycleDueCount.toString(),
                                      followUpCount:
                                          state.followUpCount.toString(),
                                      totalCount: state.allCount.toString(),
                                    ),
                                    Padding(
                                        padding: EdgeInsets.only(
                                          left: Constants.kSize20,
                                          right: Constants.kSize20,
                                          bottom: Constants.kSize10,
                                        ),
                                        child: Text(
                                            context.collectionCommonLocalization
                                                .dayWiseSummary,
                                            style: AppFonts.georamaMedium14)),
                                    ListView.builder(
                                      shrinkWrap: true,
                                      controller: ScrollController(),
                                      itemCount:
                                          state.activitiesCalendar?.length,
                                      padding: EdgeInsets.only(
                                          bottom: Constants.kSize24),
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return DayWiseSummaryCardWidget(
                                          index: index,
                                          onTapCard: (activitiesCalendarEntity,
                                              index, activityType) {
                                            widget.myCalendarScreenActions
                                                ?.onChangeCalendarFormat(
                                                    dateSelected: DateTimeHelper
                                                        .getSelectedCalendarDateFromString(
                                                            activitiesCalendarEntity
                                                                .date),
                                                    context: context,
                                                    isToggle: true,
                                                    toggleCalendarformat:
                                                        CalendarFormat.week,
                                                    calendarActivityType:
                                                        activityType);
                                          },
                                          activitiesCalendarEntity:
                                              state.activitiesCalendar![index],
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                          if (state.toggleCalendarFormat ==
                              CalendarFormat.week) ...[
                            Expanded(
                              key: MyCalendarWidgetKeys.calendarDayViewListing,
                              child: TabWidget(
                                selectedIndex: state.calendarActivityType !=
                                        null
                                    ? state.calendarActivityType ==
                                            CalendarActivityType.ptp
                                        ? 1
                                        : state.calendarActivityType ==
                                                CalendarActivityType.cycleDue
                                            ? 2
                                            : state.calendarActivityType ==
                                                    CalendarActivityType
                                                        .followUp
                                                ? 3
                                                : 0
                                    : 0,
                                tabController:
                                    TabController(length: 4, vsync: this),
                                tabTitles: [
                                  "${context.collectionCommonLocalization.all} (${state.allAllocatedAccounts?.length ?? 0})",
                                  "${context.collectionCommonLocalization.ptp} (${state.ptpAllocatedAccounts?.length ?? 0})",
                                  "${context.collectionCommonLocalization.cycleDue} (${state.cycleDueAllocatedAccounts?.length ?? 0})",
                                  "${context.collectionCommonLocalization.followUp} (${state.followUpAllocatedAccounts?.length ?? 0})",
                                ],
                                tabContent: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        bottom: state.calendarNudgeType !=
                                                CalendarNudgeType.none
                                            ? Constants.kSize48
                                            : 0.0),
                                    child: AllocatedAccountsListWidget(
                                        listAccounts:
                                            state.allAllocatedAccounts ?? [],
                                        scrollController: ScrollController(),
                                        loadMore: false,
                                        allocatedAccountsActions:
                                            AllocatedAccountsActions()),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        bottom: state.calendarNudgeType !=
                                                CalendarNudgeType.none
                                            ? Constants.kSize48
                                            : 0.0),
                                    child: AllocatedAccountsListWidget(
                                        listAccounts:
                                            state.ptpAllocatedAccounts ?? [],
                                        scrollController: ScrollController(),
                                        loadMore: false,
                                        allocatedAccountsActions:
                                            AllocatedAccountsActions()),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        bottom: state.calendarNudgeType !=
                                                CalendarNudgeType.none
                                            ? Constants.kSize48
                                            : 0.0),
                                    child: AllocatedAccountsListWidget(
                                        listAccounts:
                                            state.cycleDueAllocatedAccounts ??
                                                [],
                                        scrollController: ScrollController(),
                                        loadMore: false,
                                        allocatedAccountsActions:
                                            AllocatedAccountsActions()),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        bottom: state.calendarNudgeType !=
                                                CalendarNudgeType.none
                                            ? Constants.kSize48
                                            : 0.0),
                                    child: AllocatedAccountsListWidget(
                                        listAccounts:
                                            state.followUpAllocatedAccounts ??
                                                [],
                                        scrollController: ScrollController(),
                                        loadMore: false,
                                        allocatedAccountsActions:
                                            AllocatedAccountsActions()),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ],
                        if (state.myCalendarScreenStatus ==
                            MyCalendarScreenStatus.loading) ...[
                          Expanded(
                            child: Center(
                              child: Center(
                                child: CustomLoadingIndicator(),
                              ),
                            ),
                          )
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
    });
  }
}

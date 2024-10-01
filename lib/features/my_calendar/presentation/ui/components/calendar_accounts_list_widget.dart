import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/tabs/tab_widget.dart";
import "package:flutter/material.dart";
import "package:table_calendar/table_calendar.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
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
  final MyCalendarScreenActions? myCalendarScreenActions;
  final MyCalendarDataState state;

  CalendarAccountsListWidget(
      {Key? key,
      required this.onFormatChanged,
      required this.calendarFormat,
      required this.state,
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
        child: Stack(
          children: [
            if (widget.state.myCalendarScreenStatus ==
                    MyCalendarScreenStatus.allocatedAccountsSuccess &&
                widget.state.calendarNudgeType != CalendarNudgeType.none) ...[
              NudgeActivityWidget(
                nudgeTextColor: widget.state.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.getColor(AppColor.dark_error_red)
                    : context.getColor(AppColor.secondary_orange),
                nudgeText: widget.state.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.collectionCommonLocalization.highActivityToday
                    : context.collectionCommonLocalization.lowActivityToday,
                nudgeBackground: widget.state.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.getColor(AppColor.primary_red_background2)
                    : context.getColor(AppColor.secondary_orange_light),
              ),
            ],
            Positioned(
              top: calculateTopSpace(widget.state),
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
                        color: context.getColor(AppColor.primary_light_grey1),
                      ),
                    ),
                    if (widget.state.myCalendarScreenStatus ==
                        MyCalendarScreenStatus.allocatedAccountsNotFound) ...[
                      Expanded(
                          key: MyCalendarWidgetKeys.noDataFound,
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  bottom: Constants.kSize20),
                              child: NoDataFoundWidget(),
                            ),
                          ))
                    ],
                    if (widget.state.myCalendarScreenStatus ==
                        MyCalendarScreenStatus.allocatedAccountsSuccess) ...[
                      if (widget.state.toggleCalendarFormat ==
                          CalendarFormat.month) ...[
                        Expanded(
                          key: MyCalendarWidgetKeys.calendarWeekViewListing,
                          child: Column(
                            children: [
                              DayWiseSummaryHeaderWidget(
                                ptpCount: widget.state.ptpCount.toString(),
                                cycleDueCount:
                                    widget.state.cycleDueCount.toString(),
                                followUpCount:
                                    widget.state.followUpCount.toString(),
                                totalCount: widget.state.allCount.toString(),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(
                                  Constants.kSize20,
                                ),
                                child: Divider(
                                  color: context
                                      .getColor(AppColor.primary_light_grey1),
                                  thickness: Constants.kSize0_5,
                                  height: Constants.kSize0_5,
                                ),
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Wrap(
                                    children: [
                                      Padding(
                                          padding: EdgeInsets.only(
                                            left: Constants.kSize20,
                                            right: Constants.kSize20,
                                            bottom: Constants.kSize10,
                                          ),
                                          child: Text(
                                              context
                                                  .collectionCommonLocalization
                                                  .dayWiseSummary,
                                              style: AppFonts.georamaMedium14)),
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: widget
                                            .state.activitiesCalendar?.length,
                                        padding: EdgeInsets.only(
                                            bottom: Constants.kSize24),
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return DayWiseSummaryCardWidget(
                                            index: index,
                                            onTapCard:
                                                (activitiesCalendarEntity,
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
                                            activitiesCalendarEntity: widget
                                                .state
                                                .activitiesCalendar![index],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                      if (widget.state.toggleCalendarFormat ==
                          CalendarFormat.week) ...[
                        Expanded(
                          key: MyCalendarWidgetKeys.calendarDayViewListing,
                          child: Padding(
                            padding: widget.state.myCalendarScreenStatus ==
                                        MyCalendarScreenStatus
                                            .allocatedAccountsSuccess &&
                                    widget.state.calendarNudgeType !=
                                        CalendarNudgeType.none
                                ? EdgeInsets.only(bottom: Constants.kSize50)
                                : EdgeInsets.only(),
                            child: TabWidget(
                              selectedIndex: widget
                                          .state.calendarActivityType !=
                                      null
                                  ? widget.state.calendarActivityType ==
                                          CalendarActivityType.ptp
                                      ? 1
                                      : widget.state.calendarActivityType ==
                                              CalendarActivityType.cycleDue
                                          ? 2
                                          : widget.state.calendarActivityType ==
                                                  CalendarActivityType.followUp
                                              ? 3
                                              : 0
                                  : 0,
                              tabController:
                                  TabController(length: 4, vsync: this),
                              tabTitles: [
                                "${context.collectionCommonLocalization.all} (${widget.state.allAllocatedAccounts?.length ?? 0})",
                                "${context.collectionCommonLocalization.ptp} (${widget.state.ptpAllocatedAccounts?.length ?? 0})",
                                "${context.collectionCommonLocalization.cycleDue} (${widget.state.cycleDueAllocatedAccounts?.length ?? 0})",
                                "${context.collectionCommonLocalization.followUp} (${widget.state.followUpAllocatedAccounts?.length ?? 0})",
                              ],
                              tabContent: [
                                AllocatedAccountsListWidget(
                                    listAccounts:
                                        widget.state.allAllocatedAccounts ?? [],
                                    scrollController: ScrollController(),
                                    loadMore: false,
                                    allocatedAccountsActions:
                                        AllocatedAccountsActions()),
                                AllocatedAccountsListWidget(
                                    listAccounts:
                                        widget.state.ptpAllocatedAccounts ?? [],
                                    scrollController: ScrollController(),
                                    loadMore: false,
                                    allocatedAccountsActions:
                                        AllocatedAccountsActions()),
                                AllocatedAccountsListWidget(
                                    listAccounts: widget
                                            .state.cycleDueAllocatedAccounts ??
                                        [],
                                    scrollController: ScrollController(),
                                    loadMore: false,
                                    allocatedAccountsActions:
                                        AllocatedAccountsActions()),
                                AllocatedAccountsListWidget(
                                    listAccounts: widget
                                            .state.followUpAllocatedAccounts ??
                                        [],
                                    scrollController: ScrollController(),
                                    loadMore: false,
                                    allocatedAccountsActions:
                                        AllocatedAccountsActions()),
                              ],
                            ),
                          ),
                        )
                      ],
                    ],
                    if (widget.state.myCalendarScreenStatus ==
                            MyCalendarScreenStatus.changedCalendarMonth ||
                        widget.state.myCalendarScreenStatus ==
                            MyCalendarScreenStatus.updateHeatIntensity) ...[
                      Expanded(
                        child: Container(),
                      )
                    ],
                    if (widget.state.myCalendarScreenStatus ==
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
        ),
      );
    });
  }
}

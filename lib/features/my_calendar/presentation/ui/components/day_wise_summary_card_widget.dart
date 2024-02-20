import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import 'package:flutter/material.dart';
import 'package:dls/colors/app_colors.dart';
import 'package:dls/fonts/app_fonts.dart';
import "package:realm/realm.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/activities_calendar_entity.dart";
import "nudge_activity_widget.dart";

class DayWiseSummaryCardWidget extends StatelessWidget {
  ActivitiesCalendarEntity activitiesCalendarEntity;
  int index;
  Function(ActivitiesCalendarEntity, int, CalendarActivityType)? onTapCard;

  DayWiseSummaryCardWidget(
      {super.key,
      required this.activitiesCalendarEntity,
      this.onTapCard,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Visibility(
          visible: activitiesCalendarEntity.calendarNudgeType !=
              CalendarNudgeType.none,
          child: Padding(
            padding: const EdgeInsets.only(
                left: Constants.kSize20,
                right: Constants.kSize20,
                bottom: Constants.kSize10),
            child: Padding(
              padding:
                  EdgeInsets.only(top: Constants.kSize80 + Constants.kSize4),
              child: NudgeActivityWidget(
                roundedBottom: true,
                roundedTop: false,
                height: Constants.kSize36,
                paddingTop: Constants.kSize6,
                nudgeTextColor: activitiesCalendarEntity.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.getColor(AppColor.dark_error_red)
                    : context.getColor(AppColor.secondary_orange),
                nudgeText: activitiesCalendarEntity.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.collectionCommonLocalization.highActivityToday
                    : context.collectionCommonLocalization.lowActivityToday,
                nudgeBackground: activitiesCalendarEntity.calendarNudgeType ==
                        CalendarNudgeType.highActivity
                    ? context.getColor(AppColor.primary_red_background2)
                    : context.getColor(AppColor.secondary_orange_light),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
              left: Constants.kSize20,
              right: Constants.kSize20,
              top: Constants.kSize10,
              bottom: activitiesCalendarEntity.calendarNudgeType ==
                      CalendarNudgeType.none
                  ? Constants.kSize10
                  : 0),
          child: Container(
            decoration: ShapeDecoration(
              color: context.getColor(AppColor.primary_white),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  Constants.kSize4,
                ),
              ),
              shadows: [
                BoxShadow(
                  color: context.getColor(AppColor.primary_light_grey1),
                  blurRadius: Constants.kSize6,
                )
              ],
            ),
            child: Container(
              height: Constants.kSize80,
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: AppColors.secondaryBlue,
                    width: Constants
                        .kSize5, // Adjust the width of the blue line as needed
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateTimeHelper.getDayFromDate(
                              activitiesCalendarEntity.date),
                          style: AppFonts.georamaSemiBold16,
                        ),
                        Text(
                          DateTimeHelper.getMonthFromDate(
                              activitiesCalendarEntity.date),
                          style: AppFonts.georamaSemiBold10.copyWith(
                              color:
                                  context.getColor(AppColor.primary_dark_grey)),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        onTapCard?.call(activitiesCalendarEntity, index,
                            CalendarActivityType.followUp);
                      },
                      child: DayCircularItem(
                          label: context.collectionCommonLocalization.ptp,
                          value: activitiesCalendarEntity.ptpCount.toString(),
                          isSelected: false),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        onTapCard?.call(activitiesCalendarEntity, index,
                            CalendarActivityType.cycleDue);
                      },
                      child: DayCircularItem(
                          label: context.collectionCommonLocalization.cycleDue,
                          value: activitiesCalendarEntity.cycleCount.toString(),
                          isSelected: false),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        onTapCard?.call(activitiesCalendarEntity, index,
                            CalendarActivityType.followUp);
                      },
                      child: DayCircularItem(
                          label: context.collectionCommonLocalization.followUp,
                          value:
                              activitiesCalendarEntity.followupCount.toString(),
                          isSelected: false),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        onTapCard?.call(activitiesCalendarEntity, index,
                            CalendarActivityType.all);
                      },
                      child: DayCircularItem(
                          label: context.collectionCommonLocalization.total,
                          value: activitiesCalendarEntity.total.toString(),
                          isSelected: false),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}

class DayCircularItem extends StatelessWidget {
  String label;
  String value;
  bool isSelected;

  DayCircularItem(
      {super.key,
      required this.label,
      required this.value,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: Constants.kSize36,
          height: Constants.kSize36,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? context.getColor(AppColor.primary_dark_grey)
                  : context.getColor(AppColor.primary_white),
              border: Border.all(
                  color: context.getColor(AppColor.primary_light_grey1))),
          child: Center(
              child: Text(value,
                  style: AppFonts.georamaRegular12.copyWith(
                      color: isSelected
                          ? context.getColor(AppColor.primary_white)
                          : context.getColor(AppColor.primary_dark_grey)))),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Constants.kSize8),
          child: Center(
              child: Text(
            label,
            style: AppFonts.georamaRegular12,
          )),
        )
      ],
    );
  }
}

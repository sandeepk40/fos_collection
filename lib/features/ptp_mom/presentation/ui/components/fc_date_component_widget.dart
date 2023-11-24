import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";

class FcDateComponentWidget extends StatefulWidget {
  FcDateComponentWidget(
      {super.key,
      this.selectedDate,
      required this.numberOfNextCalenderDays,
      this.isOnlyCurrentMonth = true,
      this.onSelected,
      required this.title});

  DateTime? selectedDate;
  final int numberOfNextCalenderDays;
  final bool isOnlyCurrentMonth;
  final Function(DateTime?)? onSelected;
  final String title;

  @override
  State<FcDateComponentWidget> createState() => _FcDateComponentWidgetState();
}

class _FcDateComponentWidgetState extends State<FcDateComponentWidget> {
  @override
  Widget build(BuildContext context) {
    List<DateTime> dateOption = DateTimeHelper.getNextCalenderDays(
        widget.numberOfNextCalenderDays,
        DateTime.now(),
        widget.isOnlyCurrentMonth);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: widget.title,
                style: AppFonts.georamaRegular12,
              ),
              TextSpan(
                text: kStar,
                style: AppFonts.georamaRegular12
                    .copyWith(color: context.getColor(AppColor.primary_red)),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: Constants.kSize8,
        ),
        Container(
          height: Constants.kSize48,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: dateOption.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: Constants.kPadding10),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.selectedDate = dateOption[index];
                    });
                    widget.onSelected?.call(dateOption[index]);
                  },
                  child: DateComponentCircleWidget(
                    dateTime: dateOption[index],
                    isSelected: widget.selectedDate != null
                        ? DateTimeHelper.isSameDay(
                            widget.selectedDate!, dateOption[index])
                        : false,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class DateComponentCircleWidget extends StatelessWidget {
  DateComponentCircleWidget(
      {super.key, required this.dateTime, this.isSelected = false});

  final DateTime dateTime;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Constants.kSize48,
      height: Constants.kSize48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? context.getColor(AppColor.secondary_blue)
            : Colors.white,
        border: Border.all(
          color: context.getColor(AppColor.primary_light_grey1),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            dateTime.day.toString(),
            textAlign: TextAlign.center,
            style: isSelected
                ? AppFonts.georamaSemiBold12.copyWith(color: Colors.white)
                : AppFonts.georamaRegular12.copyWith(
                    color: context.getColor(AppColor.primary_prefilled_grey)),
          ),
          const SizedBox(
            height: Constants.kSize4,
          ),
          Text(
            DateTimeHelper.getDayName(dateTime),
            textAlign: TextAlign.center,
            style: isSelected
                ? AppFonts.georamaRegular12
                    .copyWith(color: Colors.white, fontSize: Constants.kSize10)
                : AppFonts.georamaRegular12.copyWith(
                    color: context.getColor(AppColor.primary_prefilled_grey),
                    fontSize: Constants.kSize10),
          )
        ],
      ),
    );
  }
}

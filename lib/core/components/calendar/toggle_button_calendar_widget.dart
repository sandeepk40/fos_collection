import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import '../../extensions/collection_localization_extension.dart';

class ToggleButtonCalendarWidget extends StatefulWidget {
  final Function(int num)? onToggleSelectioncallback;

  ToggleButtonCalendarWidget({
    super.key,
    this.onToggleSelectioncallback,
  });

  @override
  State<ToggleButtonCalendarWidget> createState() =>
      _ToggleButtonCalendarWidgetState();
}

class _ToggleButtonCalendarWidgetState
    extends State<ToggleButtonCalendarWidget> {
  List<bool> selectedToggle = [true, false];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ToggleButtons(
        constraints: BoxConstraints(
            maxHeight: Constants.kSize32,
            minHeight: Constants.kSize32,
            maxWidth: Constants.kSize60,
            minWidth: Constants.kSize60),
        fillColor: context.getColor(AppColor.secondary_blue),
        color: context.getColor(AppColor.primary_disabled_grey),
        selectedBorderColor: context.getColor(AppColor.secondary_blue),
        selectedColor: context.getColor(AppColor.primary_white),
        borderRadius: BorderRadius.circular(Constants.kSize4),
        borderWidth: Constants.kSize1,
        borderColor: context.getColor(AppColor.primary_prefilled_grey),
        onPressed: (int index) {
          widget.onToggleSelectioncallback?.call(index);
          setState(() {
            if (index == 0) {
              selectedToggle = [true, false];
            } else {
              selectedToggle = [false, true];
            }
          });
        },
        isSelected: selectedToggle,
        children: <Widget>[
          Text(context.collectionCommonLocalization.day,
              style: AppFonts.georamaRegular12WithoutColor
                ..copyWith(
                    fontWeight: FontWeight.w400, fontSize: Constants.kSize12)),
          Text(context.collectionCommonLocalization.week,
              style: AppFonts.georamaRegular12WithoutColor
                ..copyWith(
                    fontWeight: FontWeight.w400, fontSize: Constants.kSize12)),
        ],
      ),
    );
  }
}

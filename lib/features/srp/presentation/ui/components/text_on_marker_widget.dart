import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class TextOnMarkerWidget extends StatelessWidget {
  const TextOnMarkerWidget(
      {super.key, required this.startIndex, this.lastIndex});
  final int startIndex;
  final int? lastIndex;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: context.getColor(AppColor.primary_black),
      child: startIndex == 0
          ? Padding(
              padding: const EdgeInsets.all(Constants.kSize8),
              child: CircleAvatar(
                backgroundColor: context.getColor(AppColor.primary_white),
              ),
            )
          : Text(
              lastIndex != null ? "$startIndex-${lastIndex!}" : "$startIndex",
              style: AppFonts.georamaMedium16.copyWith(
                fontSize: Constants.kSize15,
                fontWeight: FontWeight.w600,
                color: context.getColor(AppColor.primary_white),
              ),
            ),
    );
  }
}

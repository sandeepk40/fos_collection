import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class TextOnMarkerWidget extends StatelessWidget {
  const TextOnMarkerWidget({super.key, required this.count});
  final int count;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: context.getColor(AppColor.primary_black),
      child: count == 0
          ? Padding(
              padding: const EdgeInsets.all(Constants.kSize8),
              child: CircleAvatar(
                backgroundColor: context.getColor(AppColor.primary_white),
              ),
            )
          : Text(
              "$count",
              style: AppFonts.georamaMedium16.copyWith(
                fontSize: Constants.kSize15,
                fontWeight: FontWeight.w600,
                color: context.getColor(AppColor.primary_white),
              ),
            ),
    );
  }
}

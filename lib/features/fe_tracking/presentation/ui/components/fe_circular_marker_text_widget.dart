import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class FECircularMarkerTextWidget extends StatelessWidget {
  FECircularMarkerTextWidget({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: context.getColor(AppColor.primary_black),
      child: Text(
        name,
        style: AppFonts.georamaMedium16.copyWith(
          fontSize: Constants.kSize15,
          fontWeight: FontWeight.w600,
          color: context.getColor(AppColor.primary_white),
        ),
      ),
    );
  }
}

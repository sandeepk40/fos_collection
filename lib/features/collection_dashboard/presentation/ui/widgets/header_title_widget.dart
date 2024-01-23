import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class HeaderTitleWidget extends StatelessWidget {
  final String title;
  final IconData iconData;

  const HeaderTitleWidget(
      {super.key, required this.title, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          iconData,
          color: context.getColor(AppColor.primary_black),
          size: Constants.kSize14,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: Constants.kPadding8),
            child: Text(
              title,
              style: TextStyle(
                  fontSize: Constants.kSize14,
                  fontWeight: FontWeight.w600,
                  color: context.getColor(AppColor.primary_black)),
            ),
          ),
        ),
      ],
    );
  }
}

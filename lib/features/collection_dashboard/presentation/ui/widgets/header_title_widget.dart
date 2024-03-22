import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class HeaderTitleWidget extends StatelessWidget {
  final String title;
  final IconData iconData;
  final IconData? trailingIconData;

  const HeaderTitleWidget({
    super.key,
    required this.title,
    required this.iconData,
    this.trailingIconData,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          iconData,
          color: context.getColor(AppColor.primary_black),
          size: Constants.kSize16,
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
        Visibility(
          visible: trailingIconData != null,
          child: Icon(
            trailingIconData,
            color: context.getColor(AppColor.primary_grey),
            size: Constants.kSize12,
          ),
        )
      ],
    );
  }
}

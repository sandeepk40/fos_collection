import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

class HomePerformanceItem extends StatelessWidget {
  final String title;
  final String subTitle;

  const HomePerformanceItem(
      {super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: TextStyle(
              fontSize: Constants.kSize14,
              fontWeight: FontWeight.w700,
              color: context.getColor(AppColor.primary_dark_grey)),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Text(
              subTitle,
              style: TextStyle(
                  fontSize: Constants.kSize10,
                  fontWeight: FontWeight.w400,
                  color: context.getColor(AppColor.primary_dark_grey)),
            ),
          ),
        )
      ],
    );
  }
}

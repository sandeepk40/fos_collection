import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class HomeCollectionSummaryItem extends StatelessWidget {
  final String title;
  final String subTitle;

  const HomeCollectionSummaryItem(
      {super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: Constants.kSize8, right: Constants.kSize8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: Constants.kSize14,
                fontWeight: FontWeight.w700,
                color: context.getColor(AppColor.primary_black)),
            textAlign: TextAlign.left,
          ),
          Padding(
            padding: const EdgeInsets.only(top: Constants.kPadding2),
            child: Text(
              subTitle,
              style: TextStyle(
                  fontSize: Constants.kSize10,
                  fontWeight: FontWeight.w400,
                  color: context.getColor(AppColor.primary_dark_grey)),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}

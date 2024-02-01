import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class HomeCollectionActivityDetailsItem extends StatelessWidget {
  const HomeCollectionActivityDetailsItem(
      {super.key, required this.title, required this.count});
  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      visualDensity: const VisualDensity(vertical: -4),
      leading: Text(
        title,
        style: TextStyle(
            fontSize: Constants.kSize14,
            fontWeight: FontWeight.w400,
            color: context.getColor(AppColor.primary_dark_grey)),
        textAlign: TextAlign.left,
      ),
      trailing: Text(
        count,
        style: TextStyle(
            fontSize: Constants.kSize12,
            fontWeight: FontWeight.w500,
            color: context.getColor(AppColor.primary_dark_grey)),
        textAlign: TextAlign.left,
      ),
    );
  }
}

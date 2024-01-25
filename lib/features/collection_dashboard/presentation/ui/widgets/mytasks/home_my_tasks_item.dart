import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class HomeMyTasksItem extends StatelessWidget {
  BoxConstraints constraints;
  Color tileColor;
  HomeMyTasksItem(
      {super.key, required this.constraints, required this.tileColor});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: tileColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Constants.kSize8),
      ),
      child: SizedBox(
        width: ((constraints.maxWidth - Constants.kSize30) / 4),
        child: Card(
            clipBehavior: Clip.antiAliasWithSaveLayer,
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Constants.kSize4),
            ),
            color: context.getColor(AppColor.primary_white),
            margin: EdgeInsets.only(bottom: Constants.kSize5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: Constants.kSize6, right: Constants.kSize6, top: Constants.kSize8),
                  child: Text(
                    "₹XX.XX L",
                    style: TextStyle(
                        fontSize: Constants.kSize14,
                        fontWeight: FontWeight.w700,
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: Constants.kSize6, right: Constants.kSize6, bottom: Constants.kSize8, top: Constants.kSize5),
                  child: Text(
                    "Cases Today",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: Constants.kSize14,
                        fontWeight: FontWeight.w400,
                        color: context.getColor(AppColor.primary_dark_grey)),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}

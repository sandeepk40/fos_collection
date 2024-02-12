import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../domain/entities/my_task/my_task_type.dart";

class HomeMyTasksItem extends StatelessWidget {
  BoxConstraints constraints;
  Color tileColor;
  String title;
  String subTitle;
  String? unit;
  MyTaskType myTaskType;
  final Function(MyTaskType) onItemSelected;

  HomeMyTasksItem(
      {super.key,
      required this.constraints,
      required this.tileColor,
      required this.title,
      this.unit,
      required this.myTaskType,
      required this.onItemSelected,
      required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(
        color: tileColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize8),
        ),
        child: SizedBox(
          width: ((constraints.maxWidth - Constants.kSize30) / 3.5),
          child: Card(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Constants.kSize8),
              ),
              color: context.getColor(AppColor.primary_white),
              margin: EdgeInsets.only(bottom: Constants.kSize5),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Constants.kSize6, vertical: Constants.kSize8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                          fontSize: Constants.kSize14,
                          fontWeight: FontWeight.w700,
                          color: (title == "0" || title == unit! + "0")
                              ? context.getColor(AppColor.primary_disabled_grey)
                              : context.getColor(AppColor.primary_dark_grey)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: Constants.kSize2),
                        child: Text(
                          subTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: Constants.kSize12,
                              fontWeight: FontWeight.w400,
                              color: (title == "0" || title == unit! + "0")
                                  ? context
                                      .getColor(AppColor.primary_disabled_grey)
                                  : context
                                      .getColor(AppColor.primary_dark_grey)),
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ),
      ),
      onTap: () {
        (title == "0" || title == unit! + "0")
            ? null
            : onItemSelected(myTaskType);
      },
    );
  }
}

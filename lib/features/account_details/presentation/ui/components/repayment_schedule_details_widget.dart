import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class RepaymentScheduleDetailsWidget extends StatelessWidget {
  const RepaymentScheduleDetailsWidget({super.key, this.keyValueHash});
  final LinkedHashMap<String, String>? keyValueHash;

  @override
  Widget build(BuildContext context) {
    List<Widget> rows = [];
    keyValueHash?.forEach((rowKey, value) {
      rows.add(Row(
        children: [
          Expanded(
            child: Text(rowKey,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: context.getColor(AppColor.primary_shadow_black),
                    )),
          ),
          SizedBox(
            width: Constants.kPadding8,
          ),
          Expanded(
            child: Text(value,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: context.getColor(AppColor.primary_shadow_black),
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ));
      rows.add(SizedBox(
        height: Constants.kPadding10,
      ));
    });
    return Center(
        child: ListView(
      shrinkWrap: true,
      children: rows,
    ));
  }
}

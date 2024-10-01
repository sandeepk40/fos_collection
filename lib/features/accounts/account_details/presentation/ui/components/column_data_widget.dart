import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class ColumnDataWidget extends StatelessWidget {
  const ColumnDataWidget({super.key, required this.label, required this.data});
  final String label;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: context.getColor(AppColor.primary_shadow_black),
                )),
        SizedBox(
          height: Constants.kPadding10,
        ),
        Text(data,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: context.getColor(AppColor.primary_shadow_black),
                ))
      ],
    );
  }
}

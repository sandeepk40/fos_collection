import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class AlertLabelWithIconWidget extends StatelessWidget {
  final String alertText;
  const AlertLabelWithIconWidget({super.key, required this.alertText});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(
              Icons.warning_amber_sharp,
              color: context.getColor(AppColor.dark_error_red),
              size: Constants.kSize20,
            ),
            SizedBox(width: Constants.kPadding4),
            Text(
              alertText,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: context.getColor(AppColor.dark_error_red)),
            ),
          ],
        ),
        const SizedBox(height: Constants.kPadding10),
      ],
    );
  }
}

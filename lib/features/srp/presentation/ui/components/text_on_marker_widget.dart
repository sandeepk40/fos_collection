import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../srp_constants.dart";

class TextOnMarkerWidget extends StatelessWidget {
  const TextOnMarkerWidget(
      {super.key, required this.startIndex, this.endIndex});
  final int startIndex;
  final int? endIndex;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: context.getColor(AppColor.primary_black),
      child: startIndex == 0
          ? Padding(
              padding: const EdgeInsets.all(Constants.kSize8),
              child: CircleAvatar(
                backgroundColor: context.getColor(AppColor.primary_white),
              ),
            )
          : Text(
              startIndex != endIndex
                  ? "$startIndex-${endIndex!}"
                  : "$startIndex",
              style: AppFonts.georamaMedium16.copyWith(
                fontSize: (startIndex != endIndex &&
                        (startIndex > SRPConstants.kMarkerIndexCondition ||
                            (endIndex ?? 1) >
                                SRPConstants.kMarkerIndexCondition))
                    ? Constants.kSize10
                    : Constants.kSize15,
                fontWeight: FontWeight.w600,
                color: context.getColor(AppColor.primary_white),
              ),
            ),
    );
  }
}

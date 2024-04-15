import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../core/constants/app_colors.dart";

class QuickLinksItemWidget extends StatelessWidget {
  const QuickLinksItemWidget(
      {super.key, this.onIconPressed, required this.itemName});

  final Function? onIconPressed;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.getColor(AppColor.primary_white),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Constants.kSize20, vertical: Constants.kSize5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  itemName,
                  style: AppFonts.georamaRegular14.copyWith(fontSize: 16),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: InkWell(
                    onTap: () {
                      onIconPressed!();
                    },
                    child: Icon(
                      FOSIcons.up_arrow_right,
                      size: Constants.kSize20,
                      color: context.getColor(AppColor.primary_grey),
                      semanticLabel: "backButton",
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Constants.kSize20),
            child: Divider(
              thickness: Constants.kSize1_2,
              color: kLightGreyColor,
            ),
          )
        ],
      ),
    );
  }
}

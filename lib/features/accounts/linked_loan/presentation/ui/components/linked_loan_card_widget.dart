import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../widgets/key_value_widget.dart";

class LinkedLoanCardWidget extends StatelessWidget {
  const LinkedLoanCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16),
            margin: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            decoration: _getShadowDecoration(context),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget(
                    "${context.collectionCommonLocalization.hpaText}: ",
                    "POCL"),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget(
                    "${context.collectionCommonLocalization.hpaText}: ",
                    "LOREM327872"),
                const SizedBox(height: Constants.kPadding4),
                Row(
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: Constants.kPadding4),
                        KeyValueWidget(
                            "${context.collectionCommonLocalization.hpaText}: ",
                            "LOREM327872"),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  ShapeDecoration _getShadowDecoration(BuildContext context) {
    return ShapeDecoration(
      color: context.getColor(AppColor.primary_white),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            Constants.kBorderRadius10,
          ),
          side:
              BorderSide(color: context.getColor(AppColor.primary_dark_grey))),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
        )
      ],
    );
  }
}

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";

class DayWiseSummaryHeaderWidget extends StatelessWidget {
  final String ptpCount;
  final String cycleDueCount;
  final String followUpCount;
  final String totalCount;

  DayWiseSummaryHeaderWidget(
      {Key? key,
      required this.ptpCount,
      required this.cycleDueCount,
      required this.totalCount,
      required this.followUpCount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: Constants.kSize20,
        right: Constants.kSize20,
        top: Constants.kSize10,
      ),
      child: Container(
        decoration: ShapeDecoration(
          color: context.getColor(AppColor.primary_white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              Constants.kSize5,
            ),
          ),
          shadows: [
            BoxShadow(
              color: context.getColor(AppColor.primary_light_grey1),
              blurRadius: Constants.kSize6,
            )
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: Constants.kSize14,
                      right: Constants.kSize14,
                      top: Constants.kSize14),
                  child: Text(
                    "${context.collectionCommonLocalization.total} ($totalCount)",
                    style: AppFonts.georamaSemiBold14,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: Constants.kSize12, bottom: Constants.kSize20),
                  child: Divider(
                    color: context.getColor(AppColor.primary_light_grey1),
                    thickness: Constants.kSize0_5,
                    height: Constants.kSize0_5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: Constants.kSize14,
                    right: Constants.kSize14,
                    bottom: Constants.kSize20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: Constants.kSize8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ptpCount,
                              style: AppFonts.georamaSemiBold20,
                            ),
                            SizedBox(height: Constants.kSize4),
                            Text(
                              context.collectionCommonLocalization.ptp,
                              style: AppFonts.georamaRegular14,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cycleDueCount,
                            style: AppFonts.georamaSemiBold20,
                          ),
                          SizedBox(height: Constants.kSize4),
                          Text(
                            context.collectionCommonLocalization.cycleDue,
                            style: AppFonts.georamaRegular14,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            followUpCount,
                            style: AppFonts.georamaSemiBold20,
                          ),
                          SizedBox(height: Constants.kSize4),
                          Text(
                            context.collectionCommonLocalization.followUp,
                            style: AppFonts.georamaRegular14,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                child: Image.asset(
                  context.getAsset(AppAsset.red_line_background),
                  package: "dls",
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class KeyValueHeader extends StatelessWidget {
  final String headerKey;
  final String headerValue;
  final bool? isAlignStart;

  KeyValueHeader(
      {Key? key,
      required this.headerKey,
      required this.headerValue,
      this.isAlignStart = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isAlignStart == true
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          headerValue,
          style: AppFonts.georamaSemiBold20,
        ),
        SizedBox(height: Constants.kSize4),
        Text(
          headerKey,
          style: AppFonts.georamaRegular14,
        ),
      ],
    );
  }
}

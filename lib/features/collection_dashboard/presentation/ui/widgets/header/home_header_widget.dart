import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class HomeHeaderWidget extends StatelessWidget {
  final String xoXoDayIncentive;
  final String xoXoDayUrl;
  final Function(String url) onXOXOClick;
  final bool isSuperVisor;

  const HomeHeaderWidget(
      {super.key,
      required this.xoXoDayIncentive,
      required this.xoXoDayUrl,
      required this.onXOXOClick,
      bool? isSuperVisor})
      : isSuperVisor = isSuperVisor ?? false;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(top: Constants.kPadding32),
        color: AppColors.primaryBlack,
        child: Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              top: Constants.kPadding24,
              bottom: Constants.kPadding12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      context.getAsset(AppAsset.star_img),
                      package: "dls",
                      alignment: Alignment.centerLeft,
                      width: Constants.kSize24,
                      height: Constants.kSize24,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding1, left: Constants.kPadding4),
                      child: Text(
                        xoXoDayIncentive,
                        style: TextStyle(
                          fontSize: Constants.kSize24,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Flexible(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: Constants.kPadding1,
                                right: Constants.kPadding4,
                                left: Constants.kPadding4),
                            child: Text(
                              context.collectionCommonLocalization
                                  .incentiveThisMonth,
                              style: TextStyle(
                                fontSize: Constants.kSize14,
                                color: AppColors.primaryWhite,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: Constants.kPadding10),
                            child: Image.asset(
                              context.getAsset(AppAsset.star_img),
                              package: "dls",
                              alignment: Alignment.centerLeft,
                              width: Constants.kSize30,
                              height: Constants.kSize30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  onXOXOClick(xoXoDayUrl);
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.primaryWhite,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(14),
                          bottomLeft: Radius.circular(14))),
                  child: Padding(
                    padding: const EdgeInsets.all(Constants.kPadding6),
                    child: Row(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(left: Constants.kPadding4),
                          child: Image.asset(
                            context.getAsset(AppAsset.xoxo_day_img),
                            package: "dls",
                            height: Constants.kSize16,
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: Constants.kPadding4),
                          child: Icon(
                            FOSIcons.up_arrow_right,
                            color: context.getColor(AppColor.primary_black),
                            size: Constants.kSize16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

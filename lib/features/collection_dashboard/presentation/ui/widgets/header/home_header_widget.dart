import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:url_launcher/url_launcher.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class HomeHeaderWidget extends StatelessWidget {
  final String xoXoDayIncentive;
  final String xoXoDayUrl;

  const HomeHeaderWidget(
      {super.key, required this.xoXoDayIncentive, required this.xoXoDayUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(top: Constants.kPadding32),
        color: AppColors.primaryBlack,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(Constants.kPadding16),
              child: Image.asset(
                context.getAsset(AppAsset.black_background_header),
                package: "dls",
                alignment: Alignment.centerLeft,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding16,
                  top: Constants.kPadding16,
                  bottom: Constants.kPadding16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding20),
                          child: Text(
                            xoXoDayIncentive,
                            style: TextStyle(
                              fontSize: Constants.kSize24,
                              color: AppColors.primaryWhite,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding10),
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
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _launchXOXOURL(context, xoXoDayUrl);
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
                            Image.asset(
                              context.getAsset(AppAsset.xoxo_day_img),
                              package: "dls",
                            ),
                            Icon(
                              FOSIcons.up_arrow_right,
                              color: context.getColor(AppColor.primary_black),
                              size: Constants.kSize16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  Future<void> _launchXOXOURL(BuildContext context, String xoXoURL) async {
    final Uri url = Uri.parse(xoXoURL);
    String exceptionText = context.collectionCommonLocalization.couldNotLaunch;
    if (!await URLLauncherHelper()
        .launchUri(url, mode: LaunchMode.externalApplication)) {
      throw Exception("$exceptionText $url");
    }
  }
}

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:url_launcher/url_launcher.dart";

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
              padding: const EdgeInsets.all(Constants.kPadding16),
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
                  //TODO: Add XOXODAY Image
                  InkWell(
                    onTap: () {
                      _launchXOXOURL(context, xoXoDayUrl);
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                          0, Constants.kPadding10, 0, 0),
                      child: Text(
                        "XOXOIMAGE",
                        style: TextStyle(
                          fontSize: Constants.kSize14,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.w400,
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
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("$exceptionText $url");
    }
  }
}

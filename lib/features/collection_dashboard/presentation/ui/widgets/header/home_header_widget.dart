import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/widgets.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class HomeHeaderWidget extends StatelessWidget {
  final String xoxodayIncentive;
  final String xoxodayUrl;

  const HomeHeaderWidget({
    super.key,
    required this.xoxodayIncentive,required this.xoxodayUrl
  });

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
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(Constants.kPadding16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                          0, Constants.kPadding20, 0, 0),
                      child: Text(
                        xoxodayIncentive,
                        style: TextStyle(
                          fontSize: Constants.kSize24,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                          0, Constants.kPadding10, 0, 0),
                      child: Text(
                        context.collectionCommonLocalization.incentiveThisMonth,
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
            ),
          ],
        ));
  }
}

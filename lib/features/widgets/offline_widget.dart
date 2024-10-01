import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../core/constants/app_colors.dart";
import "../../core/extensions/collection_localization_extension.dart";
import "../../core/utils/common_utils.dart";
import "package:storage/storage_manager.dart";

class OfflineWidget extends StatelessWidget {
  const OfflineWidget(
      {super.key, required this.localStorage, this.subTitle = ""});
  final String subTitle;
  final Storage localStorage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kOfflineWidgetBGColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: Constants.kSize20, vertical: Constants.kSize16),
        child: Row(
          children: [
            Icon(
              FOSIcons.offline_internet,
              color: Colors.black,
              size: Constants.kSize24,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: Constants.kSize12, right: Constants.kSize16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.allocatedAccountLocalization
                          .currentlyYouAreInOfflineModeText,
                      style: AppFonts.georamaSemiBold12,
                    ),
                    const SizedBox(height: Constants.kSize5),
                    FutureBuilder<String>(
                      future: CommonUtils.getLastSyncDate(localStorage),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const SizedBox();
                        } else if (snapshot.hasError) {
                          return const SizedBox();
                        } else {
                          return Text(
                            subTitle.isNotEmpty
                                ? subTitle
                                : "${context.collectionCommonLocalization.lastSyncOnText} : ${snapshot.requireData}",
                            style: AppFonts.georamaMedium12
                                .copyWith(fontWeight: FontWeight.w400),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

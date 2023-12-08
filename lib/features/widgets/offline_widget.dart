import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../core/constants/app_colors.dart";
import "../../core/constants/app_constants.dart";
import "../../core/utils/date_time_helper.dart";
import "../allocated_accounts/allocated_accounts_constants.dart";
import "package:intl/intl.dart";
import "package:storage/storage_manager.dart";

class OfflineWidget extends StatelessWidget {
  const OfflineWidget(
      {super.key, required this.localStorage, this.visibleIcon = false});

  final Storage localStorage;
  final bool visibleIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kOfflineCardBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: Constants.kSize20, vertical: Constants.kSize16),
        child: Row(
          children: [
            Visibility(
                visible: visibleIcon,
                child: Icon(
                  FOSIcons.offline_internet,
                  color: Colors.black,
                  size: 28,
                )),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: Constants.kSize16, right: Constants.kSize16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AllocatedAccountsConstants.kCurrentlyYouAreOffline,
                      style: AppFonts.georamaMedium14,
                    ),
                    const SizedBox(height: Constants.kSize5),
                    FutureBuilder<String>(
                      future: getLastSyncDate(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const SizedBox();
                        } else if (snapshot.hasError) {
                          return const SizedBox();
                        } else {
                          return Text(
                            "${AllocatedAccountsConstants.kLastSyncOn} ${snapshot.requireData}",
                            style: AppFonts.georamaMedium12,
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

  Future<String> getLastSyncDate() async {
    DateTime? lastSyncDate =
        await localStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    return lastSyncDate != null
        ? DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy).format(lastSyncDate)
        : "";
  }
}

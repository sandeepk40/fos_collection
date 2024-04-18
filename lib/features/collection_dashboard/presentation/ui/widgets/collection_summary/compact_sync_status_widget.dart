import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../common/collection_summary/domain/sync_status.dart";

class CompactSyncStatusWidget extends StatelessWidget {
  final SyncStatus syncStatus;

  CompactSyncStatusWidget({
    required this.syncStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: syncStatus != SyncStatus.success,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: _getBackgroundColor(context, syncStatus)),
        padding: const EdgeInsets.all(
          Constants.kPadding4,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            isFetching(syncStatus)
                ? Icon(
                    FOSIcons.info_blue,
                    color: context.getColor(AppColor.secondary_orange),
                    size: Constants.kPadding15,
                  )
                : Icon(
                    FOSIcons.error_icon,
                    color: context.getColor(AppColor.dark_error_red),
                    size: Constants.kPadding15,
                  ),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                _getSyncStatusLabel(
                  context,
                  syncStatus,
                ),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool isFetching(SyncStatus syncStatus) {
    return syncStatus == SyncStatus.inProgress;
  }

  Color _getBackgroundColor(BuildContext context, SyncStatus syncStatus) {
    switch (syncStatus) {
      case SyncStatus.inProgress:
        return context.getColor(AppColor.secondary_orange_light);
      case SyncStatus.success:
        return context.getColor(AppColor.primary_light_grey1);
      case SyncStatus.failed:
        return context.getColor(AppColor.primary_red_background3);
      case SyncStatus.none:
        return context.getColor(AppColor.primary_prefilled_grey);
    }
  }

  String _getSyncStatusLabel(BuildContext context, SyncStatus syncStatus) {
    switch (syncStatus) {
      case SyncStatus.inProgress:
        return context.collectionCommonLocalization.syncInProcess;
      case SyncStatus.success:
        return context.collectionCommonLocalization.syncSuccess;
      case SyncStatus.failed:
        return context.collectionCommonLocalization.syncFailed;
      case SyncStatus.none:
        return "-";
    }
  }
}

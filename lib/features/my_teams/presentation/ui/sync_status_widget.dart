import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../common/collection_summary/domain/sync_status.dart";

class SyncStatusWidget extends StatelessWidget {
  final SyncStatus syncStatus;
  final DateTime? date;
  final Function() refreshCallBack;

  SyncStatusWidget({
    required this.syncStatus,
    required this.date,
    required this.refreshCallBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _getBackgroundColor(context, syncStatus),
      padding: const EdgeInsets.fromLTRB(
        Constants.kPadding20,
        Constants.kPadding15,
        Constants.kPadding5,
        Constants.kPadding15,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getSyncStatusLabel(
                  context,
                  syncStatus,
                ),
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
              ),
              date != null
                  ? Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        _formatDate(date),
                        style: TextStyle(
                            fontSize: 12.0, fontWeight: FontWeight.w400),
                      ),
                    )
                  : SizedBox(),
            ],
          ),
          Flexible(
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: MaterialButton(
                    color: context.getColor(AppColor.primary_white),
                    disabledColor: context
                        .getColor(AppColor.primary_white)
                        .withAlpha(getAlphaColorForState()),
                    padding: EdgeInsets.zero,
                    shape: CircleBorder(),
                    onPressed:
                        isRefreshEnabled(syncStatus) ? refreshCallBack : null,
                    child: Icon(
                      FOSIcons.refresh,
                      size: Constants.kPadding24,
                      color: context
                          .getColor(AppColor.secondary_blue)
                          .withAlpha(getAlphaColorForState()),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int getAlphaColorForState() {
    return isRefreshEnabled(syncStatus) ? 255 : 145;
  }

  bool isRefreshEnabled(SyncStatus syncStatus) {
    return syncStatus != SyncStatus.inProgress;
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

  String _formatDate(DateTime? dateTime) {
    return DateTimeHelper.getCollectionsLastSyncedDate(dateTime);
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

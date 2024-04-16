import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:flutter/cupertino.dart";

import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../common/collection_summary/domain/sync_status.dart";

class EmptyResultsWidget extends StatelessWidget {
  final SyncStatus syncStatus;

  EmptyResultsWidget({
    required this.syncStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: syncStatus != SyncStatus.inProgress,
      child: Container(
        child: Padding(
          padding: const EdgeInsets.only(
            left: Constants.kPadding8,
            right: Constants.kPadding8,
            bottom: Constants.kPadding16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: Constants.kPadding54,
                    ),
                    child: Image.asset(
                      context.getAsset(AppAsset.no_data_found_img),
                      package: "dls",
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              Expanded(
                  child: Text(
                _getSyncStatusLabel(context, syncStatus),
                textAlign: TextAlign.center,
              )),
            ],
          ),
        ),
      ),
    );
  }

  String _getSyncStatusLabel(BuildContext context, SyncStatus syncStatus) {
    switch (syncStatus) {
      case SyncStatus.inProgress:
        return context.collectionCommonLocalization.syncInProcess;
      case SyncStatus.failed:
      case SyncStatus.success:
        return context.collectionCommonLocalization.noDataExists;
      case SyncStatus.none:
        return "-";
    }
  }
}

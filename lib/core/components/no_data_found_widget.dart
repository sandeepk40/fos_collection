import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

import "../../features/allocated_accounts/allocated_accounts_constants.dart";

class NoDataFoundWidget extends StatelessWidget {
  final String? searchText;
  final Key? noDataWidgetKey;
  const NoDataFoundWidget({this.searchText,this.noDataWidgetKey});

  @override
  Widget build(BuildContext context) {
    final noRecFoundMsg = (searchText != null && searchText!.isNotEmpty)
        ? "${AllocatedAccountsConstants.kNoResultFound} $searchText"
        : "${AllocatedAccountsConstants.kNoRecordFound}";
    return Center(
      key: noDataWidgetKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            context.getAsset(AppAsset.searching_database),
            package: "dls",
          ),
          Padding(
            padding: const EdgeInsets.only(
                top: Constants.kPadding16,
                left: Constants.kPadding8,
                right: Constants.kPadding8),
            child: Text(
              noRecFoundMsg,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

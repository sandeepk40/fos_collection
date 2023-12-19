import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_strings.dart";

import "../../features/allocated_accounts/allocated_accounts_constants.dart";
import "../constants/allocated_accounts_widget_keys.dart";


class NoDataFoundWidget extends StatelessWidget {
  final String? searchText;
  final Key? noDataWidgetKey;
  const NoDataFoundWidget({this.searchText, this.noDataWidgetKey});

  @override
  Widget build(BuildContext context) {
    final noRecFoundMsg = (searchText != null && searchText!.isNotEmpty)
        ? "${AllocatedAccountsConstants.kNoResultFound} $searchText"
        : "${AllocatedAccountsConstants.kNoRecordFound}";
    return Center(
      key: AllocatedAccountsWidgetKeys.noDataFoundKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            context.getAsset(AppAsset.no_data_found_img),
            package: "dls",
          ),
          Padding(
            padding: const EdgeInsets.only(
                top: Constants.kPadding16,
                left: Constants.kPadding8,
                right: Constants.kPadding8),
            child: Text.rich(
              TextSpan(
                text: (searchText?.isNotEmpty ?? false)
                    ? kNoResultsFoundFor
                    : kNoResultsFound,
                style: AppFonts.georamaRegular16,
                children: <InlineSpan>[
                  if (searchText?.isNotEmpty ?? false) ...[
                    TextSpan(
                      text: " '${searchText}'",
                      style: AppFonts.georamaSemiBold16,
                    ),
                  ],
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

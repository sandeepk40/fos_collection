import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../constants/allocated_accounts_widget_keys.dart";
import "../extensions/collection_localization_extension.dart";

class NoDataFoundWidget extends StatelessWidget {
  final String? searchText;
  final bool? isHpaSearched;
  final String? title;
  final Key? noDataWidgetKey;
  const NoDataFoundWidget(
      {this.searchText, this.isHpaSearched, this.noDataWidgetKey, this.title});

  @override
  Widget build(BuildContext context) {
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
                text: (title?.isNotEmpty ?? false)
                    ? title
                    : (searchText?.isNotEmpty ?? false)
                        ? isHpaSearched ?? false
                            ? context.dispositionAndDepositionLocalization
                                .noSearchRecordFoundText
                            : context.collectionCommonLocalization
                                .noMatchingRecordFoundText
                        : context
                            .collectionCommonLocalization.noRecordFoundText,
                style: AppFonts.georamaRegular16,
                children: <InlineSpan>[
                  if (searchText?.isNotEmpty ?? false) ...[
                    TextSpan(
                      text: " '$searchText'",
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

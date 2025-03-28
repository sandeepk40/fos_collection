import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../allocated_accounts_constants.dart";

class AccountCountWidget extends StatelessWidget {
  const AccountCountWidget(
      {Key? key,
      this.title,
      this.casesCount = AllocatedAccountsConstants.kDefaultCaseValue})
      : super(key: key);
  final int? casesCount;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title ?? context.allocatedAccountLocalization.allocatedAccountsText,
          style: AppFonts.georamaMedium16,
        ),
        casesCount != AllocatedAccountsConstants.kDefaultCaseValue
            ? Text(
                "$casesCount ${context.allocatedAccountLocalization.casesText}",
                style: AppFonts.georamaRegular14,
              )
            : const SizedBox()
      ],
    );
  }
}

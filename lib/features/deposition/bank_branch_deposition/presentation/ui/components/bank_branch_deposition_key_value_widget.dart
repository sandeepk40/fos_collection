import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class BankBranchDepositionKeyValueWidget extends StatelessWidget {
  const BankBranchDepositionKeyValueWidget(
    this.keyData,
    this.value, {
    super.key,
    this.color = AppColors.primaryDarkGrey,
    this.bottomPadding = 0.0,
  });

  final String keyData;
  final String value;
  final Color color;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: bottomPadding,
          left: Constants.kPadding20,
          right: Constants.kPadding20),
      child: Row(
        children: [
          Text(
            keyData,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Spacer(),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .displayMedium
                ?.copyWith(color: AppColors.primaryShadowBlack),
          ),
        ],
      ),
    );
  }
}

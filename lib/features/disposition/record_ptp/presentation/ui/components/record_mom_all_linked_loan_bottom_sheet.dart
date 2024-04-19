import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";

class RecordMomAllLinkedLoanBottomSheet extends StatelessWidget {
  const RecordMomAllLinkedLoanBottomSheet(
      {super.key,
      this.onSkipButtonTap,
      this.onConfirmButtonTap,
      this.linkedLoanCount});
  final Function? onSkipButtonTap;
  final Function? onConfirmButtonTap;
  final int? linkedLoanCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: Constants.kPadding16, horizontal: Constants.kPadding18),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Spacer(),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  FOSIcons.close,
                  color: context.getColor(AppColor.primary_shadow_black),
                  size: Constants.kSize24,
                ),
              ),
              const SizedBox(width: Constants.kSize12),
            ],
          ),
          Padding(
              padding: const EdgeInsets.symmetric(vertical: Constants.kSize20),
              child: Column(
                children: [
                  Text(
                      context.dispositionAndDepositionLocalization
                          .recordMOMAllLinkedLoanAccountTitleFE,
                      style: Theme.of(context).textTheme.displayLarge),
                  SizedBox(height: Constants.kSize18),
                  Text(
                      context.dispositionAndDepositionLocalization
                          .recordMOMAllLinkedLoanAccountSubTitleFE(
                              linkedLoanCount ?? 0),
                      style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(height: Constants.kSize20),
                  Divider(
                    thickness: Constants.kSize1,
                    color: context.getColor(AppColor.primary_light_grey1),
                  ),
                  SizedBox(height: Constants.kSize20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: OutlinedButtonWidget(
                          title: context
                              .dispositionAndDepositionLocalization.skipText,
                          height: Constants.kSize40,
                          onButtonPress: () => onSkipButtonTap?.call(),
                        ),
                      ),
                      SizedBox(width: Constants.kSize20),
                      Expanded(
                        child: FilledButtonWidget(
                          title: context
                              .dispositionAndDepositionLocalization.confirmText,
                          onButtonPress: () => onConfirmButtonTap?.call(),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
        ],
      ),
    );
  }
}

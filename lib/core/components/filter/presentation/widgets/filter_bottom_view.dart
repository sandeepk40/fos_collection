import "package:dls/colors/app_color.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";

class FilterBottomView extends StatelessWidget {
  final Function() clearAll;
  final Function() applyFilters;
  final String strApply;
  final bool disabled;
  final String strClearAll;
  const FilterBottomView({
    super.key,
    required this.clearAll,
    required this.applyFilters,
    required this.strApply,
    required this.strClearAll,
    required this.disabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Bottom view buttons container
      color: AppColors.primaryWhite,
      width: double.infinity,
      height: Constants.kSize70,
      padding: const EdgeInsets.symmetric(
          vertical: Constants.kBorderRadius16,
          horizontal: Constants.kBorderRadius16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              key: AllocatedAccountsWidgetKeys.clearAllFilterKey,
              onButtonPress: () {
                clearAll();
              },
              title: strClearAll,
              //disabled: disabled,
              buttonColor: disabled
                  ? context.getColor(AppColor.primary_disabled_grey)
                  : context.getColor(AppColor.primary_red),
              buttonPressColor: disabled
                  ? context.getColor(AppColor.primary_disabled_grey)
                  : context.getColor(AppColor.primary_red),
            ),
          ),
          const SizedBox(width: Constants.kBorderRadius16),
          Expanded(
            child: FilledButtonWidget(
              key: AllocatedAccountsWidgetKeys.applyFilterKey,
              title: strApply,
              onButtonPress: () {
                applyFilters();
              },
            ),
          ),
        ],
      ),
    );
  }
}

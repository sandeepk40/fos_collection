import 'package:dls/assets/constants.dart';
import "package:dls/colors/app_colors.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";
import 'package:fos_collection/core/constants/app_strings.dart';

class FilterBottomView extends StatelessWidget {
  final Function() clearAll;
  final Function() applyFilters;
  final String strApply;
  final String strClearAll;
  const FilterBottomView({
    super.key,
    required this.clearAll,
    required this.applyFilters,
    required this.strApply,
    required this.strClearAll,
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
              onButtonPress: () {
                clearAll();
              },
              disabled: false,
              title: strClearAll,
            ),
          ),
          const SizedBox(width: Constants.kBorderRadius16),
          Expanded(
            child: FilledButtonWidget(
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

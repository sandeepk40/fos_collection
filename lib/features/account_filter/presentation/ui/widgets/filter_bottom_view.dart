import "package:dls/colors/app_colors.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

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
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              onButtonPress: () {
                clearAll();
              },
              title: "Clear all",
              // disabled: false,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: FilledButtonWidget(
              title: "Apply",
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

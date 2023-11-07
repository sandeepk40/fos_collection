import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

class FilterBottomView extends StatelessWidget{
  final Function() clearAll;
  final Function() applyFilters;
  final String strApply ;
  final bool disabled ;
  final String strClearAll ;
  const FilterBottomView({super.key, required this.clearAll, required this.applyFilters, required this.strApply, required this.strClearAll,required this.disabled,});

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
              disabled: disabled,
              buttonColor: disabled ? context.getColor(AppColor.primary_disabled_grey) : context.getColor(AppColor.primary_red),
              buttonPressColor: disabled ? context.getColor(AppColor.primary_disabled_grey) : context.getColor(AppColor.primary_red),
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
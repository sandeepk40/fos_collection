import "package:dls/colors/app_colors.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_strings.dart";

class CheckBoxItem extends StatelessWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function(SubCategoryEntity selectedCategory)? onSubCategorySelected;
  CheckBoxItem({this.subFilterCategory, this.onSubCategorySelected});

  String getTitle(String value) {
    if (value == kAIC) {
      return kPenalCharges;
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: subFilterCategory?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              getTitle(subFilterCategory?[index].name ?? ""),
              style: AppFonts.georamaRegular14,
            ),
            trailing: Checkbox(
              key: AllocatedAccountsWidgetKeys.subFilterCheckBoxKey,
              value: subFilterCategory?[index].isOptionSelected,
              activeColor: AppColors.secondaryBlue,
              onChanged: (value) {
                SubCategoryEntity? selectedSubCat = subFilterCategory?[index];
                onSubCategorySelected!(selectedSubCat!);
              },
            ),
          );
        },
      ),
    );
  }
}

import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../domain/entities/category_entity.dart";


class CheckBoxItem extends StatelessWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function(SubCategoryEntity selectedCategory)? onSubCategorySelected;
  CheckBoxItem({this.subFilterCategory,this.onSubCategorySelected}) ;

  @override
  Widget build(BuildContext context) {
    List<SubCategoryEntity>? subFilterItems = this.subFilterCategory;
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: subFilterItems?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              subFilterItems?[index].name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: Checkbox(
              key:AllocatedAccountsWidgetKeys.subFilterCheckBoxKey,
              value: subFilterItems?[index].isOptionSelected,
              activeColor: AppColors.secondaryBlue,
              onChanged: (value) {
                SubCategoryEntity? selectedSubCat = subFilterItems?[index];
              onSubCategorySelected!(selectedSubCat!);
              },
            ),
          );
        },
      ),
    );
  }

}

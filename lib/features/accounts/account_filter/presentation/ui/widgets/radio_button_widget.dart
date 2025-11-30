import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/colors/app_colors.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";

class RadioButtonView extends StatelessWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function(SubCategoryEntity selectedCategory)? onSubCategorySelected;

  RadioButtonView(this.subFilterCategory, this.onSubCategorySelected,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: subFilterCategory?.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              subFilterCategory?[index].name ?? "",
              style: AppFonts.georamaRegular14,
            ),
            trailing: RadioGroup<int>(
              key: AllocatedAccountsWidgetKeys.subFilterRadioBoxKey,
              groupValue: subFilterCategory
                  ?.indexWhere((item) => item.isOptionSelected),
              onChanged: (value) {
                SubCategoryEntity? selectedSubCat = subFilterCategory?[index];
                onSubCategorySelected!(selectedSubCat!);
              },
              child: Radio<int>(
                value: index,
                activeColor: AppColors.secondaryBlue,
              ),
            ),
          );
        },
      ),
    );
  }
}

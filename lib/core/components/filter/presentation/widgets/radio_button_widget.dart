import "package:flutter/material.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/colors/app_colors.dart";
import "../../domain/category_entity.dart";
import "../../filter_keys.dart";

class RadioButtonView extends StatelessWidget {
  final List<SubCategoryEntity>? subFilterCategory;
  final Function(SubCategoryEntity selectedCategory)? onSubCategorySelected;

  RadioButtonView(
      {Key? key, this.subFilterCategory, this.onSubCategorySelected})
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
            trailing: Radio<int>(
              key: FilterKeys.subFilterRadioBoxKey,
              value: index,
              activeColor: AppColors.secondaryBlue,
              groupValue: subFilterCategory
                  ?.indexWhere((item) => item.isOptionSelected),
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

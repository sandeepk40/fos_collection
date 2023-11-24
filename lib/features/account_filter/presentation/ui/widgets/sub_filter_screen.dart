import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "../../../domain/entities/category_entity.dart";
import "../screens/filter_screen.dart";
import "check_box_item.dart";
import "radio_button_view.dart";

class SubFilterWidget extends StatelessWidget {
  final SubFilterTypeEnum viewTypeEnum;
  final  List<SubCategoryEntity>? subFilterCategory;
  final Function(SubCategoryEntity selectedCategory)? onSubCategorySelected;

   SubFilterWidget({required this.viewTypeEnum, this.subFilterCategory,this.onSubCategorySelected});

  @override
  Widget build(BuildContext context) {
    switch (viewTypeEnum) {
      case SubFilterTypeEnum.checkBoxMultiSelectView:
        return CheckBoxItem(subFilterCategory:subFilterCategory,onSubCategorySelected: onSubCategorySelected) ;
      default :
        return RadioButtonView(subFilterCategory,onSubCategorySelected);

    }
  }
}

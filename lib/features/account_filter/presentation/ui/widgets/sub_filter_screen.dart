import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../domain/entities/category_entity.dart';
import '../screens/filter_screen.dart';
import 'check_box_item.dart';
import 'radio_button_view.dart';

class SubFilterWidget extends StatelessWidget {
  final SubFilterTypeEnum viewTypeEnum;
  List<SubCategoryEntity>? subFilterCategory;
  final Function(List<SubCategoryEntity>) onFilterModified;

  SubFilterWidget(this.viewTypeEnum, this.subFilterCategory,this.onFilterModified,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (viewTypeEnum) {
      case SubFilterTypeEnum.checkBoxMultiSelectView:
        return CheckBoxItem(subFilterCategory, (index) {
          debugPrint("OnCheckbox Selected $index");
          subFilterCategory?[index].isSelected = !(subFilterCategory?[index].isSelected ?? false);
          onFilterModified(subFilterCategory!);
        });
      default :
        return RadioButtonView(subFilterCategory,
            (List<SubCategoryEntity>? filterCategory) {
           subFilterCategory = filterCategory;
           onFilterModified(subFilterCategory!);
        });
    }
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/price_range_item.dart';
import '../../../domain/entities/mainfiltercategory.dart';
import '../screens/filter_screen.dart';
import 'check_box_item.dart';
import 'radio_button_view.dart';

class SubFilterWidget extends StatelessWidget {
  SubFilterTypeEnum viewTypeEnum;
  List<SubFilterCategory>? subFilterCategory;
  //Function onFilterModified;

  SubFilterWidget(this.viewTypeEnum, this.subFilterCategory,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (viewTypeEnum) {
      case SubFilterTypeEnum.checkBoxMultiSelectView:
        return CheckBoxItem(subFilterCategory, (index) {
          debugPrint("OnCheckbox Selected $index");
          subFilterCategory?[index].isSelected = !(subFilterCategory?[index].isSelected ?? false);
         // onFilterModified(subFilterCategory);
        });
      default :
        return RadioButtonView(subFilterCategory,
            (List<SubFilterCategory>? filterCategory) {
           subFilterCategory = filterCategory;
          // onFilterModified(subFilterCategory);
        });
    }
  }
}

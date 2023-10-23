import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mfin/feature/filter/domain/entities/mainfiltercategory.dart';
import 'package:mfin/feature/filter/presentation/ui/screens/filter_screen.dart';
import 'package:mfin/feature/filter/presentation/ui/widgets/price_range_item.dart';
import 'package:mfin/feature/filter/presentation/ui/widgets/radio_button_view.dart';
import 'check_box_item.dart';

class SubFilterWidget extends StatelessWidget {
  SubFilterTypeEnum viewTypeEnum;
  List<SubFilterCategory>? subFilterCategory;
  final Price? price;
  //Function onFilterModified;

  SubFilterWidget(this.viewTypeEnum, this.subFilterCategory, this.price,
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
      case SubFilterTypeEnum.rangeView:
        return PriceRangeWidget(price);
      case SubFilterTypeEnum.radioSingleSelectView:
        return RadioButtonView(subFilterCategory,
            (List<SubFilterCategory>? filterCategory) {
           subFilterCategory = filterCategory;
          // onFilterModified(subFilterCategory);
        });
    }
  }
}

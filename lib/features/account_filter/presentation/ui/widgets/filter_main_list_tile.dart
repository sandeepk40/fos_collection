import 'package:flutter/material.dart';
import 'package:mfin/core/constants/app_colors.dart';
import 'package:mfin/core/styles/app_styles.dart';
import 'package:mfin/feature/filter/domain/entities/mainfiltercategory.dart';

class FilterMainTileItem extends StatelessWidget {
  final MainFilterCategory? filterItem;
  bool isSelected = false;
  final Function onSelect;

  FilterMainTileItem(
      {Key? key,
      this.filterItem,
      required this.onSelect,
      required this.isSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: ListTile(
        title: Text(filterItem?.name ?? "",
            style: isSelected ? AppStyles.semiBoldTextStyle() : AppStyles.regularTextStyle()),
        onTap: () {
          onSelect();
        },
        trailing: Visibility(
            visible: (filterItem?.filterSelectedCount ?? 0) > 0,
            child: Text(
              "${filterItem?.filterSelectedCount}",
              style: AppStyles.textStyleRegularW400(AppColors.secondaryColor, 14.00)
            )),
        splashColor: Colors.transparent,
        selected: isSelected,
        selectedTileColor: Colors.white,
        tileColor: AppColors.colorBackgroundPrimary,
      ),
    );
  }
}

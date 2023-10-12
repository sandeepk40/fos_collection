import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/styles/app_styles.dart';
import 'package:fos_collection/features/accounts/domain/entities/filter_category_entity.dart';

class SearchFilterItem extends StatelessWidget {
  final FilterCategoryEntity filterCategory;
  final Color colorSelectedView;
  final Color colorUnSelectedView;
  final Color borderColorSelected;
  final Color borderColorUnSelected;
  final double borderWidth;
  final Color backgroundSelected;
  final Color backgroundUnSelected;

  SearchFilterItem({
    required this.filterCategory,
    this.borderColorSelected = kPrimaryColor,
    this.borderColorUnSelected = kPrimaryColor,
    this.colorSelectedView = kWhiteColor,
    this.colorUnSelectedView = kPrimaryColor,
    this.borderWidth = 1,
    this.backgroundSelected = kPrimaryColor,
    this.backgroundUnSelected = kWhiteColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
          color: !filterCategory.isSelected
              ? backgroundUnSelected
              : backgroundSelected,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              side: BorderSide(
                  width: borderWidth,
                  color: filterCategory.isSelected
                      ? borderColorSelected
                      : borderColorUnSelected))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text(filterCategory.categoryName,
                style: textStyleRegularW400(
                    filterCategory.isSelected
                        ? colorSelectedView
                        : colorUnSelectedView,
                    15.0)),
            filterCategory.count.isNotEmpty
                ? Text(' (' + filterCategory.count + ')',
                    style: textStyleRegularW400(
                        filterCategory.isSelected
                            ? colorSelectedView
                            : colorUnSelectedView,
                        15.0))
                : SizedBox(),
            filterCategory.icon.isNotEmpty
                ? SizedBox(
                    height: 20.0,
                    width: 25.0,
                    child: IconButton(
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        icon: ImageIcon(
                          AssetImage(filterCategory.icon),
                          color: filterCategory.isSelected
                              ? colorSelectedView
                              : colorUnSelectedView,
                        )),
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}

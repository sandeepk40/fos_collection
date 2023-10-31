import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/filter_category_entity.dart';

class SearchFilterItem extends StatelessWidget {
  final FilterCategoryEntity filterCategory;
  final double borderWidth;

  const SearchFilterItem({
    super.key,
    required this.filterCategory,
    this.borderWidth = Constants.kSize1_2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
          color: !filterCategory.isSelected
              ? context.getColor(AppColor.primary_white)
              : context.getColor(AppColor.secondary_blue),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
              side: BorderSide(
                  width: borderWidth,
                  color: filterCategory.isSelected
                      ? context.getColor(AppColor.secondary_blue)
                      : context.getColor(AppColor.secondary_blue)))),
      child: Padding(
        padding: const EdgeInsets.only(
            left: Constants.kPadding8, right: Constants.kPadding8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            filterCategory.filterCategoryType == FilterCategoryType.filter
                ? Padding(
                    padding: const EdgeInsets.only(right: Constants.kPadding8),
                    child: Icon(
                      FOSIcons.filter_icon,
                      color: filterCategory.isSelected
                          ? context.getColor(AppColor.primary_white)
                          : context.getColor(AppColor.secondary_blue),
                      size: Constants.kSize12,
                    ),
                  )
                : const SizedBox(),
            Center(
              child: Text(filterCategory.categoryName,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: filterCategory.isSelected
                          ? context.getColor(AppColor.primary_white)
                          : context.getColor(AppColor.secondary_blue))),
            ),
            filterCategory.count != 0
                ? Padding(
                    padding: const EdgeInsets.only(left: Constants.kPadding8),
                    child: filterCategory.filterCategoryType ==
                            FilterCategoryType.none
                        ? Center(
                            child: Text(
                              '(${filterCategory.count})',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: context
                                        .getColor(AppColor.secondary_blue),
                                  ),
                            ),
                          )
                        : Container(
                            width: Constants.kSize18,
                            height: Constants.kSize18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.getColor(AppColor
                                  .primary_white), // White circular background
                            ),
                            child: Center(
                              child: Text(
                                filterCategory.count.toString(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: filterCategory.isSelected
                                          ? context
                                              .getColor(AppColor.secondary_blue)
                                          : context
                                              .getColor(AppColor.primary_white),
                                    ),
                              ),
                            ),
                          ),
                  )
                : const SizedBox(),
            filterCategory.filterCategoryType == FilterCategoryType.sort
                ? Padding(
                    padding: const EdgeInsets.only(left: Constants.kPadding8),
                    child: Icon(
                      FOSIcons.drop_down_down_arrow,
                      color: context.getColor(AppColor.primary_dark_grey),
                      size: Constants.kSize20,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_strings.dart";
import "sub_filter_screen.dart";
import "../../../domain/entities/category_entity.dart";
import "../screens/filter_screen.dart";
import "filter_main_list_tile.dart";

class MainFilterView extends StatelessWidget {
  final Function(
      CategoryEntity? selectedCategory,
      SubCategoryEntity? selectedSubCategory,
      int? currentIndex) updateSelectedData;
  List<CategoryEntity> filterDataList;
  int currentSelectedMainIndex;

  MainFilterView(
      {super.key,
      required this.filterDataList,
      required this.updateSelectedData,
      required this.currentSelectedMainIndex});

  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          //left main filter container
          color: AppColors.primaryBackgroundGrey,
          width: Constants.kSize152,
          child: ListView.builder(
            itemCount: filterDataList.length,
            itemBuilder: (context, index) {
              return FilterMainTileItem(
                filterItem: filterDataList[index],
                isSelected: currentSelectedMainIndex == index,
                onSelect: () {
                  filterDataList[currentSelectedMainIndex].filterSelectedCount =
                      filterDataList[currentSelectedMainIndex]
                              .subCategories
                              ?.where((item) => item.isApplied)
                              .length ??
                          0;
                  currentSelectedMainIndex = index;
                  switch (filterDataList[currentSelectedMainIndex].viewType) {
                    case 0:
                      viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
                      break;
                    case 1:
                      viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
                      break;
                    case 2:
                      viewTypeEnum = SubFilterTypeEnum.radioSingleSelectView;
                  }
                  updateSelectedData(filterDataList[index], null, index);
                },
              );
            },
          ),
        ),
        const SizedBox(
          width: Constants.kSize1_2,
          height: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.grey),
          ),
        ),
        Expanded(
          // Right sublist container
          child: SubFilterWidget(
              viewTypeEnum: viewTypeEnum,
              subFilterCategory:
                  filterDataList[currentSelectedMainIndex].subCategories,
              onSubCategorySelected: (value) {
                updateSelectedData(null, value, 0);
              }),
        )
      ],
    );
  }

  // void _onSubFilterUpdated(List<SubCategoryEntity> list) {
  //   filterDataList[currentSelectedMainIndex].subCategories = list;
  //   for (var element in filterDataList) {
  //     element.filterSelectedCount = 0;
  //     element.subCategories?.forEach((element2) {
  //       if (element2.isOptionSelected) {
  //         element.filterSelectedCount = element.filterSelectedCount + 1;
  //       }
  //     });
  //   }
  //   updateData.call(filterDataList, currentSelectedMainIndex);
  // }
}

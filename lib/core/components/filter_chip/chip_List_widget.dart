import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/components/filter/bloc/filter_bloc.dart";
import "../../../../../../core/components/filter/domain/category_entity.dart";
import "../../../../../../core/components/filter/domain/search_filter_entity.dart";
import "../../../../../../core/components/filter/presentation/ui/filter_widget.dart";
import "chip_list_keys.dart";
import "filter_chip_widget.dart";

class ChipListWidget extends StatelessWidget {
  ChipListWidget({
    super.key,
    required this.filterListWithSelectedItems,
    required this.selectedFilterCount,
    required this.updateSelectedFiltersClosure,
    required this.onCloseFilter,
    this.chipsList,
    this.searchFilterModel,
    this.onTapSelectChip,
  });

  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity>? chipsList;
  final int selectedFilterCount;
  final SearchFilterEntity? searchFilterModel;
  final Function(SubCategoryEntity selectedCategory)? onTapSelectChip;
  final Function(List<CategoryEntity> selectedCategory)
      updateSelectedFiltersClosure;
  final Function() onCloseFilter;

  final borderWidth = Constants.kSize1_2;
  final spaceBetweenItems = Constants.kSize10;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: Constants.kSize40,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
                key: ChipListKeys.filterChipKey,
                onTap: () async {
                  // Display bottom sheet for filters
                  _tapOnFilterOrSortChip(
                      isFilterChipTapped: true,
                      context: context,
                      filterList: filterListWithSelectedItems);
                },
                child: FilterChipWidget(
                    filterCategory: searchFilterModel?.filterItem,
                    selectedFilterCount: selectedFilterCount)),
            SizedBox(width: spaceBetweenItems),
            if (searchFilterModel?.sortItem != null)
              Row(
                children: [
                  GestureDetector(
                      key: ChipListKeys.sortChipKey,
                      onTap: () {
                        _tapOnFilterOrSortChip(
                            isFilterChipTapped: false,
                            context: context,
                            filterList: filterListWithSelectedItems);
                      },
                      child: FilterChipWidget(
                          filterCategory: searchFilterModel?.sortItem)),
                  SizedBox(width: spaceBetweenItems),
                ],
              ),
            _ChipsWidget(chipsList: chipsList, onTapSelectChip: onTapSelectChip)
          ],
        ),
      ),
    );
  }

  void _tapOnFilterOrSortChip(
      {required bool isFilterChipTapped,
      required BuildContext context,
      required List<CategoryEntity> filterList}) {
    showModalBottomSheet<List<CategoryEntity>>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Constants.kSize12),
          ),
        ),
        backgroundColor: Colors.white,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        builder: (BuildContext context) {
          return SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: BlocProvider(
                  create: (BuildContext context) {
                    FilterBloc filterBloc = FilterBloc();
                    // filterBloc.selectedFilterList = widget.selectedFilterList;
                    filterBloc
                      ..add(UpdateFilterDataEvent(
                          filterList: filterListWithSelectedItems,
                          isSortOptionSelected: !isFilterChipTapped));
                    return filterBloc;
                  },
                  child: FilterWidget(
                      filterData: filterListWithSelectedItems,
                      updateSelectedFilters: updateSelectedFiltersClosure,
                      onCloseFilter: onCloseFilter)));
        });
  }
}

class _ChipsWidget extends StatelessWidget {
  const _ChipsWidget({this.chipsList, this.onTapSelectChip});

  final List<SubCategoryEntity>? chipsList;
  final Function(SubCategoryEntity)? onTapSelectChip;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: chipsList?.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var item = chipsList?[index];
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: Constants.kPadding8),
              child: GestureDetector(
                onTap: () {
                  var selectedChip = item;
                  onTapSelectChip!(selectedChip);
                },
                child: Container(
                  height: Constants.kSize40,
                  decoration: ShapeDecoration(
                      color: item!.isApplied == true
                          ? context.getColor(AppColor.secondary_blue)
                          : context.getColor(AppColor.primary_white),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(Constants.kBorderRadius4),
                          side: BorderSide(
                              width: 1.2,
                              color:
                                  context.getColor(AppColor.secondary_blue)))),
                  child: Center(
                      child: Padding(
                    padding: const EdgeInsets.only(
                        left: Constants.kPadding8, right: Constants.kPadding8),
                    child: Text(
                      item.name,
                      style: TextStyle(
                          color: item.isApplied == true
                              ? context.getColor(AppColor.primary_white)
                              : context.getColor(AppColor.secondary_blue)),
                    ),
                  )),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

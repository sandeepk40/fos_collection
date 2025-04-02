import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:dls/widgets/filter_chip/filter_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import "../../../../account_filter/presentation/ui/filter_screen.dart";

class ChipFilterWidget extends StatelessWidget {
  const ChipFilterWidget(
    this.filterListWithSelectedItems,
    this.collectionStatusList,
    this.selectedFilterCount,
    this.searchFilterModel,
    this.selectedFilterClosure,
    this.updateSelectedFiltersClosure,
    this.onCloseFilter, {
    super.key,
    this.isSortByRequired,
  });

  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity>? collectionStatusList;
  final int selectedFilterCount;
  final SearchFilterEntity? searchFilterModel;
  final Function(SubCategoryEntity selectedCategory)? selectedFilterClosure;
  final Function(List<CategoryEntity> selectedCategory)
      updateSelectedFiltersClosure;
  final Function() onCloseFilter;
  final bool? isSortByRequired;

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
                key: AllocatedAccountsWidgetKeys.filterChipKey,
                onTap: () async {
                  // Display bottom sheet for filters
                  _tapOnFilterOrSortChip(
                      0, context, filterListWithSelectedItems);
                },
                child: FilterChipWidget(
                    filterCategory: searchFilterModel?.filterItem,
                    selectedFilterCount: selectedFilterCount)),
            Visibility(
                visible: isSortByRequired ?? true,
                child: Row(
                  children: [
                    SizedBox(width: spaceBetweenItems),
                    GestureDetector(
                        key: AllocatedAccountsWidgetKeys.sortChipKey,
                        onTap: () {
                          _tapOnFilterOrSortChip(
                              1, context, filterListWithSelectedItems);
                        },
                        child: FilterChipWidget(
                            filterCategory: searchFilterModel?.sortItem)),
                    SizedBox(width: spaceBetweenItems),
                  ],
                )),
            GestureDetector(
                key: AllocatedAccountsWidgetKeys.sortFilterByFEKey,
                onTap: () {
                  _tapOnFilterOrSortChip(
                      2, context, filterListWithSelectedItems);
                },
                child: searchFilterModel?.filterByFeItem != null &&
                        isSortByRequired == true
                    ? Row(children: [
                        FilterChipWidget(
                          filterCategory: searchFilterModel?.filterByFeItem!,
                          selectedFilterCount: filterListWithSelectedItems
                              .firstWhere((element) =>
                                  element.name == kMapKeyFilterByFE)
                              .filterSelectedCount,
                        ),
                        SizedBox(width: spaceBetweenItems),
                        _CollectionFilterChipsWidget(
                            collectionStatusList, selectedFilterClosure)
                      ])
                    : _CollectionFilterChipsWidget(
                        collectionStatusList, selectedFilterClosure)),
          ],
        ),
      ),
    );
  }

  void _tapOnFilterOrSortChip(int isFilterChipTapped, BuildContext context,
      List<CategoryEntity> filterList) {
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
                    AllocatedAccountsFilterBloc filterBloc =
                        AllocatedAccountsFilterBloc();
                    // filterBloc.selectedFilterList = widget.selectedFilterList;
                    filterBloc
                      ..add(UpdateFilterDateEvent(
                          filterList: filterListWithSelectedItems,
                          isSortOptionSelected: isFilterChipTapped));
                    return filterBloc;
                  },
                  child: FilterScreen(filterListWithSelectedItems,
                      updateSelectedFiltersClosure, onCloseFilter)));
        });
  }

  void updateSelectedFilters(int count, List<CategoryEntity> selectedFilters) {
    //TODO Get details from Filter screen
  }
}

class _CollectionFilterChipsWidget extends StatelessWidget {
  const _CollectionFilterChipsWidget(
      this.collectionStatusList, this.collectionChipTapped);

  final List<SubCategoryEntity>? collectionStatusList;
  final Function(SubCategoryEntity)? collectionChipTapped;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: collectionStatusList?.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var item = collectionStatusList?[index];
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8.0, 0, 0, 0),
              child: GestureDetector(
                onTap: () {
                  var selectedChip = item;
                  collectionChipTapped!(selectedChip);
                },
                child: Container(
                  height: 40,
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
                    padding: const EdgeInsets.fromLTRB(8.0, 0, 8, 0),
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

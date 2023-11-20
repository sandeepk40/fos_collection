import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../account_filter/domain/entities/category_entity.dart";
import "../../../../account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
//import "../../../../account_filter/presentation/ui/screens/filter_screen.dart";
import "../../../../account_filter/presentation/ui/filter_screen.dart";
import "../../../domain/entities/search_filter_entity.dart";
import "../../bloc/allocated_accounts_bloc.dart";
import "item_search_filter_widget.dart";

class ChipFilterWidget extends StatelessWidget {
  const ChipFilterWidget(
      this.filterListWithSelectedItems,
      this.collectionStatusList,
      this.selectedFilterCount,
      this.searchFilterModel,
      this.selectedFilterClosure,
      {super.key});

  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity>? collectionStatusList;
  final int selectedFilterCount;
  final SearchFilterEntity searchFilterModel;
  final Function(SubCategoryEntity selectedCategory)? selectedFilterClosure;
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
                onTap: () async {
                  // Display bottom sheet for filters
                  _tapOnFilterOrSortChip(true, context,filterListWithSelectedItems);
                },
                child: SearchFilterItem(
                    filterCategory: searchFilterModel.filterItem)),
            SizedBox(width: spaceBetweenItems),
            GestureDetector(
                onTap: () {
                  _tapOnFilterOrSortChip(false, context,filterListWithSelectedItems);
                },
                child: SearchFilterItem(
                    filterCategory: searchFilterModel.sortItem)),
            SizedBox(width: spaceBetweenItems),
            _CollectionFilterChipsWidget(
                collectionStatusList, selectedFilterClosure)
          ],
        ),
      ),
    );
  }

  void collectionChipTapped(SubCategoryEntity selectedCategory){
    //TODO
    SubCategoryEntity selectedChip = selectedCategory;

  }
  void _tapOnFilterOrSortChip(bool isFilterChipTapped, BuildContext context,List<CategoryEntity> filterList) {
    Future<List<CategoryEntity>?> future =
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
                        filterBloc..add(UpdateFilterDateEvent(filterList:filterList));
                        return filterBloc;
                      },
                      child: FilterScreen(
                          filterListWithSelectedItems, updateSelectedFilters)));
            });
    // get response from filter bottom sheet
    future.then((List<CategoryEntity>? list) {
      //widget.filterList = widget.selectedFilterList;
      // selectedFilterList = list ?? [];
      // widget.selectedFilterClosure?.call(list ?? []);
    });
  }

  void updateSelectedFilters(int count, List<CategoryEntity> selectedFilters){

  }
  void updateCounter(int count) {
    // setState(() {
    //   widget.searchFilterModel.filterItem.isSelected = count >0;
    //   widget.searchFilterModel.filterItem.count = count;
    // });
  }
}

class _CollectionFilterChipsWidget extends StatelessWidget {
  const _CollectionFilterChipsWidget(
      this.collectionStatusList, this.collectionChipTapped,
      {super.key});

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
                  child: Center(
                      child: Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 0, 8, 0),
                    child: Text(
                      item!.name,
                      style: TextStyle(
                          color: item?.isApplied == true
                              ? context.getColor(AppColor.primary_white)
                              : context.getColor(AppColor.secondary_blue)),
                    ),
                  )),
                  height: 40,
                  // color: item.isSelected == true ? context.getColor(AppColor.primary_black) : context.getColor(AppColor.primary_white),
                  decoration: ShapeDecoration(
                      color: item.isApplied == true
                          ? context.getColor(AppColor.secondary_blue)
                          : context.getColor(AppColor.primary_white),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(Constants.kBorderRadius4),
                          side: BorderSide(
                              width: 1.2,
                              color:
                                  context.getColor(AppColor.secondary_blue)))),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

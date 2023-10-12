import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/accounts/domain/entities/main_filter_category_entity.dart';
import 'package:fos_collection/features/accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/item_search_filter_widget.dart';

class SearchFilterWidget extends StatelessWidget {
  final SearchFilterEntity searchFilterModel;
  final Function? itemSelection;
  final Function(List<MainFilterCategoryEntity>)? selectedFilterClosure;
  final Color colorSelectedView;
  final Color colorUnSelectedView;
  final Color borderColorSelected;
  final Color borderColorUnSelected;
  final double borderWidth;
  final double spaceBetweenItems;
  final Color backgroundSelected;
  final Color backgroundUnSelected;

  SearchFilterWidget({
    required this.searchFilterModel,
    this.itemSelection,
    this.selectedFilterClosure,
    this.borderColorSelected = kPrimaryColor,
    this.borderColorUnSelected = kPrimaryColor,
    this.colorSelectedView = kWhiteColor,
    this.colorUnSelectedView = kPrimaryColor,
    this.borderWidth = 1,
    this.spaceBetweenItems = 5,
    this.backgroundSelected = kPrimaryColor,
    this.backgroundUnSelected = kWhiteColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40.0,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
                onTap: () async {
                  // context.read<SearchBloc>().add(SearchFilterCategoriesListEvent(
                  //     isSelectedFilter: true, countFilter: '2'));
                  print("Filter Selected");
                  // final List<MainFilterCategory> filterData= await showDialog(context: context, builder: (context) => FilterScreen());
                  // selectedFilterClosure!(filterData);
                },
                child: SearchFilterItem(
                    filterCategory: searchFilterModel.filterItem)),
            SizedBox(width: spaceBetweenItems),
            GestureDetector(
                onTap: () {
                  // context.read<SearchBloc>().add(SearchFilterCategoriesListEvent(
                  //     isSelectedSort: true, countSort: '2'));
                },
                child: SearchFilterItem(
                    filterCategory: searchFilterModel.sortItem)),
            SizedBox(width: spaceBetweenItems),
            (searchFilterModel.listFilterCategories != null &&
                    searchFilterModel.listFilterCategories!.isNotEmpty)
                ? ListView.separated(
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: spaceBetweenItems);
                    },
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {
                            // searchFilterModel.listFilterCategories!
                            //     .forEach((f) => f.isSelected = false);
                            // setState(() {
                            //   searchFilterModel.listFilterCategories![index]
                            //       .isSelected = true;
                            // });
                            // itemSelection?.call(
                            //     searchFilterModel.listFilterCategories![index]);
                          },
                          child: SearchFilterItem(
                              filterCategory: searchFilterModel
                                  .listFilterCategories![index]));
                    },
                    shrinkWrap: true,
                    // physics: NeverScrollableScrollPhysics(),
                    itemCount: searchFilterModel.listFilterCategories!.length,
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}

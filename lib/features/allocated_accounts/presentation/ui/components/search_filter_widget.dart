import 'package:dls/assets/constants.dart';
import 'package:dls/widgets/bottom_sheet/bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/main_filter_category_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/allocated_accounts//presentation/ui/components/item_search_filter_widget.dart';
import 'package:fos_collection/features/home/presentation/ui/collection_home_screen.dart';

import '../../../../account_filter/domain/entities/mainfiltercategory.dart';
import '../../../../account_filter/presentation/ui/screens/filter_screen.dart';

class SearchFilterWidget extends StatelessWidget {
  final SearchFilterEntity searchFilterModel;
  final Function? itemSelection;
  final Function(List<MainFilterCategoryEntity>)? selectedFilterClosure;
  final double borderWidth;
  final double spaceBetweenItems;

  const SearchFilterWidget({super.key,
    required this.searchFilterModel,
    this.itemSelection,
    this.selectedFilterClosure,
    this.borderWidth = Constants.kSize1_2,
    this.spaceBetweenItems = Constants.kSize10,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: Constants.kSize40,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
                onTap: () async {
                  showBottomSheet(context);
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
                : const SizedBox(),
          ],
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {

    Navigator.push(context, MaterialPageRoute(builder: (context) =>  FilterScreen()));

    /*showModalBottomSheet<void>(
      isDismissible: false,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Constants.kSize12),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return BottomSheetWidget(
          content: FilterScreen()
        );
      },
    );*/
  }
}

import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/search_filter_entity.dart';
import 'package:fos_collection/features/allocated_accounts//presentation/ui/components/item_search_filter_widget.dart';

import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart';
import '../../../../account_filter/presentation/ui/screens/filter_screen.dart';

class SearchFilterWidget extends StatefulWidget {
  final SearchFilterEntity searchFilterModel;
  final Function? itemSelection;
  final Function(List<CategoryEntity>)? selectedFilterClosure;
  final double borderWidth;
  final double spaceBetweenItems;
  List<CategoryEntity> selectedFilterList = [];

   SearchFilterWidget({
    super.key,
    required this.searchFilterModel,
    this.itemSelection,
    this.selectedFilterClosure,
    this.borderWidth = Constants.kSize1_2,
    this.spaceBetweenItems = Constants.kSize10,
  });

  @override
  State<SearchFilterWidget> createState() => _SearchFilterWidgetState();
}

class _SearchFilterWidgetState extends State<SearchFilterWidget> {

  updateCounter(int count){
    setState(() {

      widget.searchFilterModel.filterItem.isSelected = count >0;
      widget.searchFilterModel.filterItem.count = count;
    });

  }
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
                  // Display bottom sheet for filters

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
                                    AllocatedAccountsFilterBloc filterBloc = AllocatedAccountsFilterBloc();
                                    filterBloc.selectedFilterList = widget.selectedFilterList;
                                        filterBloc.add(FetchAllocatedAccountsFilterDataEvent());
                                        return filterBloc;
                                  },
                                  child: FilterScreen(updateCounter )
                            )
                            );

                          });
                  // get response from filter bottom sheet
                  future.then((List<CategoryEntity>? list)
                  {
                    widget.selectedFilterList = list ?? [];
                    widget.selectedFilterClosure?.call(list ?? []);
                  }
                  );
                },
                child: SearchFilterItem(
                    filterCategory: widget.searchFilterModel.filterItem)
            ),
            SizedBox(width: widget.spaceBetweenItems),
            GestureDetector(
                onTap: () {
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
                                  AllocatedAccountsFilterBloc filterBloc = AllocatedAccountsFilterBloc();
                                  filterBloc.selectedFilterList = widget.selectedFilterList;
                                  filterBloc.add(FetchAllocatedAccountsFilterDataEvent());
                                  return filterBloc;
                                },
                                child: FilterScreen(updateCounter )
                            )
                        );

                      });
                  // get response from filter bottom sheet
                  future.then((List<CategoryEntity>? list)
                  {
                    widget.selectedFilterList = list!;
                    widget.selectedFilterClosure!(list!);
                  }
                  );
                },

                child: SearchFilterItem(
                    filterCategory: widget.searchFilterModel.sortItem)),
            SizedBox(width: widget.spaceBetweenItems),
            (widget.searchFilterModel.listFilterCategories != null &&
                    widget.searchFilterModel.listFilterCategories!.isNotEmpty)
                ? ListView.separated(
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: widget.spaceBetweenItems);
                    },
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                          onTap: () {

                          },
                          child: SearchFilterItem(
                              filterCategory: widget.searchFilterModel
                                  .listFilterCategories![index]));
                    },
                    shrinkWrap: true,
                    // physics: NeverScrollableScrollPhysics(),
                    itemCount: widget.searchFilterModel.listFilterCategories!.length,
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}

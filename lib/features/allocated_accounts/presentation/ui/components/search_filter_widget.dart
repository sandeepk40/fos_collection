import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../domain/entities/search_filter_entity.dart";
import "item_search_filter_widget.dart";

import "../../../../account_filter/domain/entities/category_entity.dart";
import "../../../../account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import "../../../../account_filter/presentation/ui/screens/filter_screen.dart";
import "../../../../account_filter/presentation/ui/widgets/filter_chip.dart";

class SearchFilterWidget extends StatefulWidget {
  final SearchFilterEntity searchFilterModel;
  final Function? itemSelection;
  final Function(List<CategoryEntity>)? selectedFilterClosure;
  final double borderWidth;
  final double spaceBetweenItems;
  List<CategoryEntity> selectedFilterList = [];
  List<CategoryEntity>? filterList;

   SearchFilterWidget({
    super.key,
    required this.searchFilterModel,
    this.itemSelection,
    this.selectedFilterClosure,
    this.filterList,
    this.borderWidth = Constants.kSize1_2,
    this.spaceBetweenItems = Constants.kSize10,
  });

  @override
  State<SearchFilterWidget> createState() => _SearchFilterWidgetState();
}

class _SearchFilterWidgetState extends State<SearchFilterWidget> {

  late Future<List<CategoryEntity>> futureListOfFilterData;
  late AllocatedAccountsFilterBloc filteBloc;
  @override
  void initState() {
    filteBloc = BlocProvider.of<AllocatedAccountsFilterBloc>(context);
    filteBloc.add(FetchAllocatedAccountsFilterDataEvent());
    super.initState();
  }

  void updateCounter(int count){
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
                                    return filterBloc;
                                  },
                                  child: FilterScreen(updateCounter, widget.filterList )
                            )
                            );

                          });
                  // get response from filter bottom sheet
                  future.then((List<CategoryEntity>? list)
                  {
                    //widget.filterList = widget.selectedFilterList;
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
                                  return filterBloc;
                                },
                                child: FilterScreen(updateCounter, widget.filterList)
                            )
                        );

                      });
                  // get response from filter bottom sheet
                  future.then((List<CategoryEntity>? list)
                  {
                    //widget.filterList = widget.selectedFilterList;
                    widget.selectedFilterList = list!;
                    widget.selectedFilterClosure!(list);
                  }
                  );
                },

                child: SearchFilterItem(
                    filterCategory: widget.searchFilterModel.sortItem)),
            SizedBox(width: widget.spaceBetweenItems),
            FilterChipWidget(widget.filterList,updateCounter,widget.selectedFilterClosure)
          ],
        ),
      ),
    );
  }
}

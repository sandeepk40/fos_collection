import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../bloc/allocated_accounts_filter_bloc.dart";
import "package:fos_collection/features/account_filter/presentation/bloc/allocated_accounts_filter_bloc.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import "../../../domain/entities/category_entity.dart";

class FilterChipWidget extends StatefulWidget {
  final Function(int count) updateCounter;
  final Function(List<CategoryEntity>)? selectedFilterClosure;
  final List<CategoryEntity>? filterCategory;

  FilterChipWidget(this.filterCategory,this.updateCounter, this.selectedFilterClosure, {Key? key}) : super(key: key);

  @override
  State<FilterChipWidget> createState() => FilterChipState();
}

class FilterChipState extends State<FilterChipWidget> {
  @override
  Widget build(BuildContext context) {
    List<CategoryEntity>? filterItems = widget.filterCategory;
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: filterItems?.firstWhere((element) => element.type == "CollectionStatus").subCategories?.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          var item = filterItems?.firstWhere((element) => element.type == "CollectionStatus").subCategories?[index];
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8.0, 0, 0, 0),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    var status = item.isApplied;
                    item.isApplied = !status;
                    int counter = 0;
                    for (var element in widget.filterCategory ?? []) {
                      element.filterSelectedCount = 0;
                      element.subCategories?.forEach((element2) {
                        if(element.type.toLowerCase() != kSortByKey) {
                          element2.isOptionSelected = element2.isApplied;
                          if (element2.isApplied) {
                            counter++;
                            element.filterSelectedCount =
                                element.filterSelectedCount + 1;
                          }
                        }
                      });
                    }
                    AllocatedAccountsFilterBloc bloc = AllocatedAccountsFilterBloc();
                    bloc.selectedFilterList = widget.filterCategory;
                    widget.updateCounter(counter);
                    widget.selectedFilterClosure?.call(widget.filterCategory ?? []);
                  });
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

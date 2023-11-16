import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_strings.dart";
import "../widgets/main_filter_view.dart";
import "../../../domain/entities/category_entity.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "../../bloc/allocated_accounts_filter_bloc.dart";
import "../widgets/filter_bottom_view.dart";

enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatefulWidget {
  List<CategoryEntity>? listOfFilterData;
  final Function(int count) updateCounter;

  FilterScreen(this.updateCounter, this.listOfFilterData, {Key? key})
      : super(key: key);

  @override
  _FilterScreenState createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  SubFilterTypeEnum viewTypeEnum = SubFilterTypeEnum.checkBoxMultiSelectView;
  late Future<List<CategoryEntity>> futureListOfFilterData;
  late AllocatedAccountsFilterBloc filterBloc;
  int selectedCategoryIndex = 0;

  @override
  void initState() {
    super.initState();
    filterBloc = BlocProvider.of<AllocatedAccountsFilterBloc>(context);
    filterBloc.add(FetchAllocatedAccountsFilterDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: Constants.kPadding26,
              child: Center(
                child: SizedBox(
                  height: Constants.kSize3,
                  width: Constants.kSize80,
                  child: DecoratedBox(
                    decoration:
                        BoxDecoration(color: AppColors.primaryBackgroundGrey),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: Constants.kPadding48,
              child: Row(
                children: [
                  const Expanded(
                      child: Center(
                          child: Text(
                            kFilterAndSort,
                    style: AppFonts.georamaSemiBold16,
                  ))),
                  IconButton(
                      onPressed: () {
                        dismissFilterDialog();
                      },
                      icon: const Icon(
                        Icons.close,
                        color: AppColors.primaryBlack,
                      ))
                ],
              ),
            ),
            const SizedBox(
              height: Constants.kSize1_2,
              width: double.infinity,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            ),
            widget.listOfFilterData!.isEmpty
                ? const Expanded(
                    child: Align(
                        alignment: FractionalOffset.center,
                        child: CircularProgressIndicator(
                          color: AppColors.secondaryBlue,
                        )))
                : _buildExpanded(),
            const Padding(
              padding: EdgeInsets.only(
                  left: Constants.kBorderRadius16,
                  right: Constants.kBorderRadius16),
              child: SizedBox(
                height: Constants.kSize1_2,
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.grey),
                ),
              ),
            ),
            FilterBottomView(
              applyFilters: _applyFilter,
              clearAll: _clearAll,
              disabled: checkClearAllEnabled(),
              strApply: kApply,
              strClearAll: kClearAll,
            )
          ],
        ),
      ),
    );
  }

  Expanded _buildExpanded() {
    return Expanded(
      flex: 1,
      child: MainFilterView(widget.listOfFilterData ?? [], (value, index) {
        selectedCategoryIndex = index;
        setState(() {
          widget.listOfFilterData = value;
        });
      }, selectedCategoryIndex),
    );
  }

  void _clearAll() {
    setState(() {
      for (var element in widget.listOfFilterData ?? []) {
        element.subCategories?.forEach((element2) {
          element2.isOptionSelected = false;
          element.filterSelectedCount = 0;
        });
      }
    });
  }

  void _applyFilter() {
    _onSubFilterUpdated();
    Future.delayed(Duration.zero, () {
      Navigator.pop(context, widget.listOfFilterData);
    });
  }

  void _onSubFilterUpdated() {
    setState(() {
      widget.updateCounter(getSelectedFilterCount());
    });
  }

  int getSelectedFilterCount(){
    int counter = 0;
    for (var element in widget.listOfFilterData ?? []) {
      element.filterSelectedCount = 0;
      element.subCategories?.forEach((element2) {
        if(element.type.toLowerCase() != kSortByKey) {
          if (element2.isOptionSelected) {
            counter++;
            element.filterSelectedCount = element.filterSelectedCount + 1;
          }
        }
      });
    }
    return counter;
  }

  bool checkClearAllEnabled() {
    bool isClearAllEnabled = false;
    widget.listOfFilterData?.forEach((element) {
      element.subCategories?.forEach((element) {
        if (element.isOptionSelected) {
          isClearAllEnabled = true;
        }}
        );
      });
    return !isClearAllEnabled;
  }

  void dismissFilterDialog(){
    Future.delayed(Duration.zero, () {
      widget.listOfFilterData?.forEach((element) {
        element.filterSelectedCount = 0;
        element.subCategories?.forEach((element1) {
        element1.isOptionSelected = element1.isApplied;
        if(element1.isApplied){
          element.filterSelectedCount++;
        }
      });});
      Navigator.pop(context, widget.listOfFilterData );
    });
  }
}

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:dls/assets/constants.dart";
import "widgets/main_filter_view.dart";
import "../../../../../core/constants/app_strings.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../domain/entities/category_entity.dart";
import "../bloc/allocated_accounts_filter_bloc.dart";
import "widgets/filter_bottom_view.dart";

enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatelessWidget {
  FilterScreen(this.filterData, this.updateSelectedFilters, {Key? key})
      : super(key: key);

  final List<CategoryEntity>? filterData;
  final Function(int count, List<CategoryEntity> selectedFilters)
      updateSelectedFilters;
  int currentSelectedMainIndex = 0 ;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AllocatedAccountsFilterBloc, FilterDataState>(
        listener: (context, state) {
      if (state.status == FilterDataStatus.failure) {
        context.showSnackBarView("Error");
      }
    }, builder: (context, state) {
    if (state.status == FilterDataStatus.loaded ||
    state.status == FilterDataStatus.valueUpdated) {
    currentSelectedMainIndex = state.currentSelectedFilterIndex;
    return Scaffold(
        body: SafeArea(
        child: Column(
        children: [
          Container(
            child: Text("First TIME"),
          ),
          const Expanded(
              child: Center(
                  child: Text(
                    kFilterAndSort,
                    style: AppFonts.georamaSemiBold16,
                  ))),
          IconButton(
              onPressed: () {
                context
                    .read<AllocatedAccountsFilterBloc>()
                    .add(UpdateFilterDateEvent(filterList:[]));
                dismissFilterDialog(context);
              },
              icon: const Icon(
                Icons.close,
                color: AppColors.primaryBlack,
              ))
        ],),),);
    }
    return IgnorePointer();
    });

  }
  @override
  Widget build1111(BuildContext context) {
   // AllocatedAccountsFilterBloc bloc = AllocatedAccountsFilterBloc();
    return BlocConsumer<AllocatedAccountsFilterBloc, FilterDataState>(
        listener: (context, state) {
      if (state.status == FilterDataStatus.failure) {
        context.showSnackBarView("Error");
      }
    }, builder: (context, state) {
      if (state.status == FilterDataStatus.loaded ||
          state.status == FilterDataStatus.valueUpdated) {
        currentSelectedMainIndex = state.currentSelectedFilterIndex;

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
                        decoration: BoxDecoration(
                            color: AppColors.primaryBackgroundGrey),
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
                            dismissFilterDialog(context);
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
                state.filterList!.isEmpty
                    ? const Expanded(
                        child: Align(
                            alignment: FractionalOffset.center,
                            child: CircularProgressIndicator(
                              color: AppColors.secondaryBlue,
                            )))
                    : Expanded(
                        flex: 1,
                        child: MainFilterView(filterDataList: state.filterList ?? [],
                            updateData:  (value, index) {
                              context
                                  .read<AllocatedAccountsFilterBloc>()
                                  .add(UpdateFilterDateEvent(filterList:value));

                        }, currentSelectedMainIndex:state.currentSelectedFilterIndex,), //TODO replace 0
                      ),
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
                  applyFilters: _clearAll,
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
      return IgnorePointer();
    });
    return IgnorePointer();
  }

  bool checkClearAllEnabled() {
    return false; //TODO
  }

  void dismissFilterDialog(BuildContext context) {
    Future.delayed(Duration.zero, () {
      Navigator.pop(context);
    });
  }

  void _applyFilter(BuildContext context) {
    //_onSubFilterUpdated();
    Future.delayed(Duration.zero, () {
      Navigator.pop(context);
    });
  }

  void _clearAll() {
    //TODO
  }
}

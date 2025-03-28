import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:dls/assets/constants.dart";

import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "widgets/check_box_widget.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "../bloc/allocated_accounts_filter_bloc.dart";
import "widgets/filter_bottom_view.dart";
import "widgets/filter_main_tile_item.dart";
import "widgets/radio_button_widget.dart";

enum SubFilterTypeEnum {
  checkBoxMultiSelectView,
  rangeView,
  radioSingleSelectView,
}

class FilterScreen extends StatelessWidget {
  FilterScreen(this.filterData, this.updateSelectedFilters, this.onCloseFilter,
      {Key? key})
      : super(key: key);

  final List<CategoryEntity> filterData;
  final Function(List<CategoryEntity> selectedFilters) updateSelectedFilters;
  final Function() onCloseFilter;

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
                      Expanded(
                          child: Center(
                              child: Text(
                        key: Key("filter_and_sort_key"),
                        //key: Key(kFilterAndSort),
                        context.allocatedAccountLocalization.filterAndSortText,
                        style: AppFonts.georamaSemiBold16,
                      ))),
                      IconButton(
                          key: AllocatedAccountsWidgetKeys.closeFilterKey,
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
                state.filterList.isEmpty
                    ? const Expanded(
                        child: Align(
                            alignment: FractionalOffset.center,
                            child: CircularProgressIndicator(
                              color: AppColors.secondaryBlue,
                            )))
                    : Expanded(
                        child: Row(
                        children: [
                          Container(
                            //left main filter container
                            color: AppColors.primaryBackgroundGrey,
                            width: Constants.kSize152,
                            child: ListView.builder(
                              itemCount: state.filterList.length,
                              itemBuilder: (context, index) {
                                return FilterMainTileItem(
                                  filterItem: state.filterList[index],
                                  isSelected:
                                      state.currentSelectedFilterIndex == index,
                                  onSelect: () {
                                    context
                                        .read<AllocatedAccountsFilterBloc>()
                                        .add(UpdateSelectedCategoryEvent(
                                            selectedFilter:
                                                state.filterList[index],
                                            selectedIndex: index));
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(
                            width: Constants.kSize1_2,
                            height: double.infinity,
                            child: DecoratedBox(
                              decoration: BoxDecoration(color: Colors.grey),
                            ),
                          ),
                          Expanded(
                              // Right sublist container
                              child: state
                                              .filterList[state
                                                  .currentSelectedFilterIndex]
                                              .viewType ==
                                          AllocatedAccountsConstants
                                              .kSortOptionViewTypeIndex ||
                                      state
                                              .filterList[state
                                                  .currentSelectedFilterIndex]
                                              .viewType ==
                                          AllocatedAccountsConstants
                                              .kFocusCustomerOptionViewTypeIndex
                                  ? RadioButtonView(
                                      state
                                          .filterList[
                                              state.currentSelectedFilterIndex]
                                          .subCategories, (values) {
                                      context
                                          .read<AllocatedAccountsFilterBloc>()
                                          .add(UpdateSelectedSubCategoryEvent(
                                            selectedFilter: values,
                                          ));
                                    })
                                  : CheckBoxItem(
                                      subFilterCategory: state
                                          .filterList[
                                              state.currentSelectedFilterIndex]
                                          .subCategories,
                                      onSubCategorySelected: (values) {
                                        context
                                            .read<AllocatedAccountsFilterBloc>()
                                            .add(UpdateSelectedSubCategoryEvent(
                                              selectedFilter: values,
                                            ));
                                      })),
                        ],
                      )),
                FilterBottomView(
                  applyFilters: () {
                    _applyFilter(context, state.filterList);
                  },
                  clearAll: () {
                    context
                        .read<AllocatedAccountsFilterBloc>()
                        .add(ResetFilterDataEvent());
                  },
                  disabled: checkClearAllEnabled(state),
                  strApply: context.allocatedAccountLocalization.applyText,
                  strClearAll:
                      context.allocatedAccountLocalization.clearAllText,
                ),
              ],
            ),
          ),
        );
      }
      return IgnorePointer();
    });
  }

  bool checkClearAllEnabled(FilterDataState filterDataState) {
    bool anySubCategorySelected = filterDataState.filterList
        .any((category) => category.filterSelectedCount > 0);
    return !anySubCategorySelected;
  }

  void dismissFilterDialog(BuildContext context) {
    Future.delayed(Duration.zero, () {
      Navigator.pop(context);
    });
    onCloseFilter();
  }

  void _applyFilter(BuildContext context, List<CategoryEntity> selectedList) {
    updateSelectedFilters(selectedList);
    Future.delayed(Duration.zero, () {
      Navigator.pop(context);
    });
  }
}

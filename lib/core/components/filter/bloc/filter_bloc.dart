import "dart:async";

import "package:bloc/bloc.dart";
import "package:meta/meta.dart";

import "../../../constants/app_strings.dart";
import "../domain/category_entity.dart";
import "../../../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";

part "filter_event.dart";
part "filter_state.dart";

class FilterBloc extends Bloc<FilterEvent, FilterDataState> {
  List<CategoryEntity>? filterDataList = [];
  int currentSelectedFilterIndex = 0;
  List<CategoryEntity>? selectedFilterCategories = [];

  FilterBloc() : super(FilterDataState(status: FilterDataStatus.initial)) {
    on<UpdateFilterDataEvent>(_onUpdateFilterDataEvent);
    on<UpdateSelectedCategoryEvent>(_onUpdateSelectedFilterCategoryDataEvent);
    on<UpdateSelectedSubCategoryEvent>(
        _onUpdateSelectedFilterSubCategoryDataEvent);
    on<ResetFilterDataEvent>(_onResetFilterDataDataEvent);
  }

  FutureOr<void> _onResetFilterDataDataEvent(
      ResetFilterDataEvent event, Emitter<FilterDataState> emit) async {
    List<CategoryEntity>? filterCategories = _resetFilterData();

    emit(FilterDataState(
        filterList: filterCategories, status: FilterDataStatus.valueUpdated));
  }

  FutureOr<void> _onUpdateSelectedFilterSubCategoryDataEvent(
      UpdateSelectedSubCategoryEvent event,
      Emitter<FilterDataState> emit) async {
    SubCategoryEntity? selectedSubCategory = event.selectedFilter;
    List<CategoryEntity>? filterCategories =
        _getUpdatedSubFilterData(selectedSubCategory);

    emit(FilterDataState(
        filterList: filterCategories,
        status: FilterDataStatus.valueUpdated,
        currentSelectedFilterIndex: currentSelectedFilterIndex));
  }

  List<CategoryEntity> _resetFilterData() {
    List<CategoryEntity>? filterCategories = [];
    if (filterDataList!.isNotEmpty) {
      for (int idx = 0; idx < filterDataList!.length; idx++) {
        //Sub cat
        CategoryEntity catFilter = filterDataList![idx];
        catFilter.filterSelectedCount = 0;
        for (var element in catFilter.subCategories!) {
          element.isOptionSelected = false;
          element.isApplied = false;
        }
        filterCategories.add(catFilter);
      }
    }
    return filterCategories;
  }

  List<CategoryEntity> _getUpdatedSubFilterData(
      SubCategoryEntity? selectedSubCategory) {
    List<CategoryEntity>? filterCategories = [];
    int selectedCount = 0;
    if (filterDataList!.isNotEmpty) {
      for (int idx = 0; idx < filterDataList!.length; idx++) {
        if (idx == currentSelectedFilterIndex) {
          //Sub cat
          CategoryEntity catFilter = filterDataList![idx];
          if (selectedSubCategory?.name == kSelectAll) {
            selectedSubCategory?.isOptionSelected =
                !selectedSubCategory.isOptionSelected;
            selectedSubCategory?.isApplied = !selectedSubCategory.isApplied;
            for (var element in catFilter.subCategories ?? []) {
              element.isOptionSelected =
                  selectedSubCategory?.isOptionSelected ?? false;
              element.isApplied =
                  selectedSubCategory?.isOptionSelected ?? false;
              selectedCount = element.isOptionSelected
                  ? selectedCount = selectedCount + 1
                  : selectedCount;
            }
          } else {
            for (var element in catFilter.subCategories ?? []) {
              if (element.name == selectedSubCategory?.name) {
                element.isOptionSelected =
                    !selectedSubCategory!.isOptionSelected;
                element.isApplied = !selectedSubCategory.isApplied;
                selectedCount = element.isOptionSelected
                    ? selectedCount = selectedCount + 1
                    : selectedCount;
              } else {
                if (catFilter.viewType ==
                    AllocatedAccountsConstants.kSortOptionViewTypeIndex) {
                  element.isOptionSelected = false;
                  element.isApplied = false;
                } else {
                  if (element.isOptionSelected) {
                    selectedCount = selectedCount + 1;
                  }
                }
              }
            }
          }
          catFilter.filterSelectedCount = selectedCount;
          filterCategories.add(catFilter);
        } else {
          filterCategories.add(filterDataList![idx]);
        }
      }
    }
    return filterCategories;
  }

  List<CategoryEntity> _getUpdatedFilterData(CategoryEntity? selectedCategory) {
    List<CategoryEntity>? filterCategories = [];
    if (filterDataList!.isNotEmpty) {
      for (var element in filterDataList!) {
        element.isSelected =
            (element.name == selectedCategory?.name) ? true : false;
        filterCategories.add(element);
      }
    }
    return filterCategories;
  }

  FutureOr<void> _onUpdateSelectedFilterCategoryDataEvent(
      UpdateSelectedCategoryEvent event, Emitter<FilterDataState> emit) async {
    CategoryEntity? selectedCategory = event.selectedFilter;
    currentSelectedFilterIndex = event.selectedIndex!;

    List<CategoryEntity>? filterCategories =
        _getUpdatedFilterData(selectedCategory);

    emit(FilterDataState(
        filterList: filterCategories,
        status: FilterDataStatus.valueUpdated,
        currentSelectedFilterIndex: currentSelectedFilterIndex));
  }

  FutureOr<void> _onUpdateFilterDataEvent(
      UpdateFilterDataEvent event, Emitter<FilterDataState> emit) async {
    List<CategoryEntity>? filterCategories = event.filterList;
    filterDataList = event.filterList;
    bool isSortOptionSelected = event.isSortOptionSelected;
    int sortByFilterIndex = 0;
    if (filterDataList!.isNotEmpty) {
      for (int idx = 0; idx < filterDataList!.length; idx++) {
        if (filterDataList![idx].viewType == 2) {
          sortByFilterIndex = idx;
          break;
        }
      }
    }
    int currentSelectedIndex =
        isSortOptionSelected ? sortByFilterIndex : currentSelectedFilterIndex;
    currentSelectedFilterIndex = currentSelectedIndex;
    emit(FilterDataState(
        filterList: filterCategories,
        status: FilterDataStatus.loaded,
        currentSelectedFilterIndex: currentSelectedIndex));
  }
}

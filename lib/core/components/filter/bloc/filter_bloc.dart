import "dart:async";

import "package:bloc/bloc.dart";
import "package:meta/meta.dart";
import "../domain/category_entity.dart";
import "../filter_constants.dart";

part "filter_event.dart";
part "filter_state.dart";

class FilterBloc extends Bloc<FilterEvent, FilterDataState> {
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

    emit(state.copyWith(
        filterList: filterCategories, status: FilterDataStatus.valueUpdated));
  }

  FutureOr<void> _onUpdateSelectedFilterSubCategoryDataEvent(
      UpdateSelectedSubCategoryEvent event,
      Emitter<FilterDataState> emit) async {
    SubCategoryEntity? selectedSubCategory = event.selectedFilter;
    List<CategoryEntity>? filterCategories =
        _getUpdatedSubFilterData(selectedSubCategory);

    emit(state.copyWith(
      filterList: filterCategories,
      status: FilterDataStatus.valueUpdated,
    ));
  }

  List<CategoryEntity> _resetFilterData() {
    List<CategoryEntity>? filterCategories = [];
    if (state.filterList.isNotEmpty) {
      for (int idx = 0; idx < state.filterList.length; idx++) {
        //Sub cat
        CategoryEntity catFilter = state.filterList[idx];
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
    if (state.filterList.isNotEmpty) {
      for (int idx = 0; idx < state.filterList.length; idx++) {
        if (idx == state.currentSelectedFilterIndex) {
          //Sub cat
          CategoryEntity catFilter = state.filterList[idx];
          if (selectedSubCategory?.name == FilterConstants.kSelectAll) {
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
            selectedCount = selectedCount -1;
          } else {
            for (var element in catFilter.subCategories ?? []) {
              if(element.name == FilterConstants.kSelectAll){
                element.isOptionSelected = false;
              }
              if (element.value != null && element.value.toString().isNotEmpty
                  ? element.value == selectedSubCategory?.value
                  : element.name == selectedSubCategory?.name) {
                element.isOptionSelected =
                    !selectedSubCategory!.isOptionSelected;
                element.isApplied = !selectedSubCategory.isApplied;
                selectedCount = element.isOptionSelected
                    ? selectedCount = selectedCount + 1
                    : selectedCount;
              } else {
                if (catFilter.viewType ==
                    FilterConstants.kSortOptionViewTypeIndex) {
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
          filterCategories.add(state.filterList[idx]);
        }
      }
    }
    return filterCategories;
  }

  List<CategoryEntity> _getUpdatedFilterData(CategoryEntity? selectedCategory) {
    List<CategoryEntity>? filterCategories = [];
    if (state.filterList.isNotEmpty) {
      for (var element in state.filterList) {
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

    List<CategoryEntity>? filterCategories =
        _getUpdatedFilterData(selectedCategory);

    emit(state.copyWith(
        filterList: filterCategories,
        status: FilterDataStatus.valueUpdated,
        currentSelectedFilterIndex: event.selectedIndex));
  }

  FutureOr<void> _onUpdateFilterDataEvent(
      UpdateFilterDataEvent event, Emitter<FilterDataState> emit) async {
    List<CategoryEntity>? filterCategories = event.filterList;
    bool isSortOptionSelected = event.isSortOptionSelected;
    int sortByFilterIndex = 0;
    if (filterCategories.isNotEmpty) {
      for (int idx = 0; idx < filterCategories.length; idx++) {
        if (filterCategories[idx].viewType == 2) {
          sortByFilterIndex = idx;
          break;
        }
      }
    }
    int currentSelectedIndex = isSortOptionSelected
        ? sortByFilterIndex
        : state.currentSelectedFilterIndex;
    emit(state.copyWith(
        filterList: filterCategories,
        status: FilterDataStatus.loaded,
        currentSelectedFilterIndex: currentSelectedIndex));
  }
}

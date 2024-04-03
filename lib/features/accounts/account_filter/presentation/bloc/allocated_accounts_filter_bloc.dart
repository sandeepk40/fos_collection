import "dart:async";

import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:dls/assets/string_constants.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../domain/entities/category_entity.dart";

part "allocated_accounts_filter_event.dart";

part "allocated_accounts_filter_state.dart";

class AllocatedAccountsFilterBloc
    extends Bloc<AllocatedAccountsFilterEvent, FilterDataState> {
  List<CategoryEntity>? filterDataList = [];
  int currentSelectedFilterIndex = 0;
  List<CategoryEntity>? selectedFilterCategories = [];
  late UserInfoRepository? userInfoRepository;
  List<Reportee> reporteeList = [];

  AllocatedAccountsFilterBloc({UserInfoRepository? userInfoRepository,})
      : super(FilterDataState(status: FilterDataStatus.initial))  {
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));

    on<UpdateFilterDateEvent>(_onUpdateFilterDataEvent);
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
          if(selectedSubCategory?.name == kSelectAll){
            selectedSubCategory?.isOptionSelected = !selectedSubCategory.isOptionSelected;
            selectedSubCategory?.isApplied = !selectedSubCategory.isApplied;
            for(var element in catFilter.subCategories ?? [] ){
              element.isOptionSelected = selectedSubCategory?.isOptionSelected ??  false;
              element.isApplied = selectedSubCategory?.isOptionSelected ?? false;
              selectedCount = element.isOptionSelected
                  ? selectedCount = selectedCount + 1
                  : selectedCount;
            }
          }
          else {
            for (var element in catFilter.subCategories!) {

              if (element.name == selectedSubCategory?.name) {
                element.isOptionSelected = !selectedSubCategory!.isOptionSelected;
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
      UpdateFilterDateEvent event, Emitter<FilterDataState> emit) async {
    List<CategoryEntity>? filterCategories = event.filterList;
    var userInfo = await userInfoRepository?.getUserInfo();
    reporteeList = userInfo?.reporteesList ?? [] ;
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

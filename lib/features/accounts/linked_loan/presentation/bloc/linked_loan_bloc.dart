import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/components/filter/domain/category_entity.dart";
import "../../../../../core/components/filter/domain/filter_category_entity.dart";
import "../../../../../core/components/filter/domain/search_filter_entity.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../data/datasource/remote/linked_loan_filter_api.dart";
import "../../data/model/linked_loan_response_model.dart";
import "../../data/repository_imp/linked_loan_filter_repository_impl.dart";
import "../../data/repository_imp/linked_loan_repository_impl.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "../../domain/repositories/linked_loan_filter_repository.dart";
import "../../domain/repositories/linked_loan_repository.dart";
import "../../linked_loan_constants.dart";

part "linked_loan_event.dart";
part "linked_loan_state.dart";

class LinkedLoanBloc extends Bloc<LinkedLoanEvent, LinkedLoanState> {
  late LinkedLoanRepository linkedLoanRepository;
  late LinkedLoanFilterRepository linkedLoanFilterRepository;
  List<CategoryEntity> filterMasterList = [];
  List<SubCategoryEntity> selectedCollectionStatusList = [];
  LinkedLoanBloc(
      {LinkedLoanRepository? linkedLoanRepository,
      LinkedLoanFilterRepository? linkedLoanFilterRepository})
      : super(LinkedLoanState(status: LinkedLoanStatus.initial)) {
    this.linkedLoanRepository = linkedLoanRepository ??
        LinkedLoanRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
        );
    this.linkedLoanFilterRepository = linkedLoanFilterRepository ??
        LinkedLoanFilterRepositoryImpl(
          networkInfo: NetworkConnectivityInfo(),
          linkedLoanFilterApi: LinkedLoanFilterApi(
            //CollectionNetworkClient().dio
            DioHelper.getDioClientMockoon(),
          ),
        );

    on<LinkedLoanInitialEvent>(_onFetchLinkedLoanAccountsOnInitial);
    on<UpdateSelectedChipEvent>(_onCollectionChipTapped);
    on<UpdateDataOnApplyFilterListEvent>(_onApplyFilterDataUpdateEvent);
    on<FilterRefreshEvent>(_onFilterRefreshEvent);
  }

  void _handleFailure(
      Emitter<LinkedLoanState> emit, Fail failure, LinkedLoanStatus status) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "", status: status));
  }

  //Filter Refresh
  FutureOr<void> _onFilterRefreshEvent(
      FilterRefreshEvent event, Emitter<LinkedLoanState> emit) async {
    _updateFilterAndAllocatedAccountsData(emit, LinkedLoanStatus.success);
  }

  FutureOr<void> _onFetchLinkedLoanAccountsOnInitial(
      LinkedLoanInitialEvent event, Emitter<LinkedLoanState> emit) async {
    emit(state.copyWith(status: LinkedLoanStatus.loading));
    final accountDetail = event.accountDetailsEntity;
    if (accountDetail.customerDetailsEntity?.clusterId != null &&
        accountDetail.hpaNumber != null) {
      final Result<LinkedLoanDataEntity> linkedLoanResult =
          await linkedLoanRepository.fetchLinkedLoans(
        accountDetail.customerDetailsEntity!.clusterId!,
        accountDetail.hpaNumber!,
      );

      if (linkedLoanResult is Success<LinkedLoanDataEntity>) {
        emit(state.copyWith(
            linkedLoanDataEntity: linkedLoanResult.data,
            status: LinkedLoanStatus.success));
      } else if (linkedLoanResult is Fail) {
        _handleFailure(
            emit, linkedLoanResult as Fail, LinkedLoanStatus.failure);
      }
    }

    final Result<List<CategoryEntity>> result =
        await linkedLoanFilterRepository.fetchLinkedLoansFilterData();
    if (result is Success<List<CategoryEntity>>) {
      filterMasterList = result.data;
      _updateFilterAndAllocatedAccountsData(emit, LinkedLoanStatus.success,
          isInitialLoad: true);
    } else if (result is Fail) {
      _handleFailure(emit, result as Fail, LinkedLoanStatus.failure);
    }
  }

  // on apply filters
  FutureOr<void> _onApplyFilterDataUpdateEvent(
      UpdateDataOnApplyFilterListEvent event,
      Emitter<LinkedLoanState> emit) async {
    emit(state.copyWith(status: LinkedLoanStatus.filterDataLoading));
    List<CategoryEntity> filterList = event.filterData;
    if (filterList.isNotEmpty) {
      filterMasterList = filterList;
    }
    selectedCollectionStatusList.clear();
    _updateSelectedCollectionStatusListFromMasterFilterList();
    _getSelectedFilterData(filterMasterList);
    //TODO Filter Data With API CALL
    _updateFilterAndAllocatedAccountsData(emit, LinkedLoanStatus.success);
  }

  void _updateSelectedCollectionStatusListFromMasterFilterList() {
    selectedCollectionStatusList.clear();
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == LinkedLoanConstants.kContractStatus) {
          for (var subFilter in catFilter.subCategories!) {
            if (subFilter.isOptionSelected) {
              selectedCollectionStatusList.add(SubCategoryEntity(
                  name: subFilter.name,
                  isOptionSelected: subFilter.isOptionSelected,
                  isApplied: subFilter.isApplied));
            }
          }
          break;
        }
      }
    }
  }

  FutureOr<void> _onCollectionChipTapped(
      UpdateSelectedChipEvent event, Emitter<LinkedLoanState> emit) async {
    emit(state.copyWith(status: LinkedLoanStatus.filterDataLoading));
    int selectedIndex = -1;
    SubCategoryEntity collectionChip = event.selectedChip;
    if (selectedCollectionStatusList.isNotEmpty) {
      for (var index = 0;
          index < selectedCollectionStatusList.length;
          ++index) {
        if (selectedCollectionStatusList[index].name == collectionChip.name) {
          selectedIndex = index;
          break;
        }
      }
    }
    if (selectedIndex != -1) {
      selectedCollectionStatusList.removeAt(selectedIndex);
    } else {
      collectionChip.isApplied = true;
      collectionChip.isOptionSelected = true;
      selectedCollectionStatusList.add(collectionChip);
    }
    _updateMasterFilterListFromCollectionChips(selectedCollectionStatusList);
    _getSelectedFilterData(filterMasterList);
    //TODO Filter Data With API CALL
    _updateFilterAndAllocatedAccountsData(
      emit,
      LinkedLoanStatus.success,
    );
  }

  void _updateMasterFilterListFromCollectionChips(
      List<SubCategoryEntity> colStatusList) {
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == LinkedLoanConstants.kContractStatus) {
          catFilter.filterSelectedCount = colStatusList.length;
          for (var subFilter in catFilter.subCategories!) {
            bool isRecordUpdated = false;
            if (colStatusList.isNotEmpty) {
              for (var element in colStatusList) {
                if (subFilter.name == element.name) {
                  subFilter.isOptionSelected = element.isOptionSelected;
                  subFilter.isApplied = element.isApplied;
                  isRecordUpdated = true;
                  break;
                }
              }
            }
            if (!isRecordUpdated) {
              subFilter.isOptionSelected = false;
              subFilter.isApplied = false;
            }
          }
          break;
        }
      }
    }
  }

  Map<String, String?> _getSelectedFilterData(
      List<CategoryEntity> selectedFilters) {
    var selectedFilterData = <String, String?>{};
    if (selectedFilters.isNotEmpty) {
      for (var category in selectedFilters) {
        category.subCategories?.forEach((element) {
          element.isApplied = element.isOptionSelected;
        });
        final List<String>? subCategory = category.subCategories
            ?.where((element) => element.isOptionSelected)
            .toList()
            .map((e) => e.name)
            .toList();
        if (subCategory?.isNotEmpty ?? false) {
          selectedFilterData[category.type.toLowerCase()] =
              subCategory?.join(", ");
        } else {
          selectedFilterData[category.type.toLowerCase()] = null;
        }
      }
    }
    return selectedFilterData;
  }

  List<SubCategoryEntity> _getCollectionStatusFromMasterFilterList(
      List<CategoryEntity> filterMasterData) {
    List<SubCategoryEntity> collectionStatusMasterData = [];
    try {
      collectionStatusMasterData = filterMasterList
              .firstWhere((element) =>
                  element.type == LinkedLoanConstants.kContractStatus)
              .subCategories ??
          [];
    } catch (_) {
      // No data found
    }

    List<SubCategoryEntity> collectionStatusData = [];
    if (collectionStatusMasterData.isNotEmpty) {
      for (var element in collectionStatusMasterData) {
        collectionStatusData.add(SubCategoryEntity(
            name: element.name,
            isOptionSelected: element.isOptionSelected,
            isApplied: element.isApplied));
      }
    }
    return collectionStatusData;
  }

  List<SubCategoryEntity> _getNewSubFilterCatData(
      List<SubCategoryEntity> sourceSubList, CategoryEntity categoryEntity,{required bool isInitialLoad}) {
    List<SubCategoryEntity> subFilterList = [];
    if (sourceSubList.isNotEmpty) {
      if (categoryEntity.type == LinkedLoanConstants.kExecutive && isInitialLoad) {
        subFilterList.add(SubCategoryEntity(name: kSelectAll));
        subFilterList.add(SubCategoryEntity(name: kMyContracts));
      }
      for (var element in sourceSubList) {
        subFilterList.add(SubCategoryEntity(
            name: element.name,
            isOptionSelected: element.isOptionSelected,
            isApplied: element.isApplied));
      }
    }
    return subFilterList;
  }

  List<CategoryEntity>? _getFilterDataDeepCopy(
      List<CategoryEntity> sourceFilterList,
      {bool? isInitialLoad}) {
    List<CategoryEntity>? deepCopyFilterData = [];
    if (sourceFilterList.isNotEmpty) {
      for (var filterCat in sourceFilterList) {
        List<SubCategoryEntity> newSubCatData =
            _getNewSubFilterCatData(filterCat.subCategories!, filterCat,isInitialLoad: isInitialLoad ?? false);

        CategoryEntity newCategoryData = CategoryEntity(
          name: filterCat.name,
          type: filterCat.type,
          order: filterCat.order,
          viewType: filterCat.viewType,
          subCategories: newSubCatData,
        );
        newCategoryData.filterSelectedCount = filterCat.filterSelectedCount;
        deepCopyFilterData.add(newCategoryData);
      }
    }
    return deepCopyFilterData;
  }

  int _getFilterCounts(List<CategoryEntity> filterList) {
    int count = 0;
    if (filterList.isNotEmpty) {
      for (var category in filterList) {
        if (category.viewType != 2) {
          count = count + category.filterSelectedCount;
        }
      }
    }

    return count;
  }

  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<LinkedLoanState> emit, LinkedLoanStatus status,
      {bool isInitialLoad = false}) async {
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: LinkedLoanConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );
    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter);

    List<CategoryEntity>? deepCopyData =
        _getFilterDataDeepCopy(filterMasterList, isInitialLoad: isInitialLoad);
    List<SubCategoryEntity> collectionStatusDataList =
        _getCollectionStatusFromMasterFilterList(filterMasterList);
    int selectedFilterCount = _getFilterCounts(filterMasterList);

    emit(state.copyWith(
        filterListWithSelectedItems: deepCopyData,
        collectionStatusList: collectionStatusDataList,
        selectedFilterCount: selectedFilterCount,
        searchFilterModel: filterModel,
        status: status));
  }
}

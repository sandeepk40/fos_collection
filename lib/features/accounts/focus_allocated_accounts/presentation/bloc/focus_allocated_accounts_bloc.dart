import "dart:async";
import "package:collection/collection.dart";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter/domain/filter_category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/repositories/call_status_repository.dart";
import "../../../../common/account/domain/repositories/online_call_repository.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../account_details/data/model/account_details_request_model.dart";
import "../../../account_details/data/repository_imp/account_details_repository_impl.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/domain/repositories/account_details_repository.dart";
import "../../../account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "../../../account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "../../../account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../allocated_accounts/filter_enum.dart";
import "../../../allocated_accounts/filter_type.dart";
import "../../data/datasource/remote/focus_allocated_account_api.dart";
import "../../data/repository_imp/focus_allocated_accounts_repository_impl.dart";
import "../../domain/repositories/focus_allocated_accounts_repository.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

part "focus_allocated_accounts_event.dart";
part "focus_allocated_accounts_state.dart";

class FocusAllocatedAccountsBloc extends Bloc<FocusAllocatedAccountsEvent,
    AllocatedAccountsWithFilterDataState> {
  late FocusAllocatedAccountsRepository accountListingRepository;
  late AllocatedAccountsFiltersRepository filterRepository;
  late NetworkConnectivityInfo connectivityInfo;
  late AccountDetailsRepository accountDetailsRepository;

  int currentPage = 1;
  int counter = 0;
  int totalAllocatedAccounts = 0;
  List<String> focusCustomerFiilterList = [];
  List<SubCategoryEntity> collectionStatusMasterData = [];
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity;
  SearchFilterEntity? filterModel;
  bool isSearchEnabled = false;
  bool isSupervisor = false;
  String? searchText;
  List<CategoryEntity> filterMasterList = [];
  List<SubCategoryEntity> selectedCollectionStatusList = [];
  List<ContactNumberEntity> contactNumberListEntity = [];
  Map<String, bool> additionalAppliedFilter = {};
  String? repoStock;

  FocusAllocatedAccountsBloc({
    FocusAllocatedAccountsRepository? accountListingRepo,
    AllocatedAccountsFiltersRepository? filterRepositoryRepo,
    AccountDetailsRepository? accountDetailsRepository,
    OnlineCallRepository? onlineCallRepo,
    CallStatusRepository? callStatusRepository,
    NetworkConnectivityInfo? connectivityInfo,
  }) : super(AllocatedAccountsWithFilterDataState(
            status: AllocatedAccountsStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.accountDetailsRepository = accountDetailsRepository ??
        AccountDetailsRepositoryImpl(
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            networkInfo: NetworkConnectivityInfo(),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    accountListingRepository = accountListingRepo ??
        FocusAllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            allocatedAccountApi:
                FocusAllocatedAccountApi(CollectionNetworkClient().dio));
    filterRepository = filterRepositoryRepo ??
        AllocatedAccountsFiltersRepositoryImpl(
            AllocatedAccountsFiltersDataSourceImpl(),
            AllocatedAccountsFiltersDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));

    on<GetAllocatedAccountsEvent>(_onFetchAllocatedAccountsWithFilter);
    on<LoadMoreAllocatedAccountsEvent>(_onFetchLoadMoreAllocatedAccounts);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<OnSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
    on<UpdateSelectedCollectionChipEvent>(_onCollectionChipTapped);
    on<UpdateDataOnApplyFilterEvent>(_onApplyFilterDataUpdateEvent);
    on<FilterRefreshEvent>(_onFilterRefreshEvent);
    on<OnLinkedLoanTapEvent>(_onLinkedLoanTapEvent);
  }

  FutureOr<void> _onLinkedLoanTapEvent(OnLinkedLoanTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.linkedloanLoading));
    final Result<AccountDetailsEntity> result =
        await accountDetailsRepository.fetchAccountDetails(
            accountDetailsRequestModel:
                AccountDetailsRequestModel(hpaNumber: event.hpa));
    if (result is Success<AccountDetailsEntity>) {
      emit(state.copyWith(
          status: AllocatedAccountsStatus.linkedLoan,
          accountDetailsEntity: result.data));
    } else if (result is Fail) {
      emit(state.copyWith(
          status: AllocatedAccountsStatus.linkedloanCloseLoading));
    }
  }

  //Page Load first event
  FutureOr<void> _onFetchAllocatedAccountsWithFilter(
      GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    currentPage = 1;
    listAccounts.clear();

    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    if (event.hpaNumbers.isNotEmpty) {
      reqEntity.searchText = event.hpaNumbers.toUpperCase();
    }
    if (event.selectedFilter != null) {
      if (event.selectedFilter?.isFilter == true) {
        if (filterMasterList.isNotEmpty) {
          for (var fItem in filterMasterList) {
            for (var subItem in fItem.subCategories ?? []) {
              if (event.selectedFilter?.filterEnum?.name ==
                  FilterEnum.unpaidCCcases.name) {
                if (subItem.name == kPartiallyPaid ||
                    subItem.name.toString().toLowerCase() ==
                        kUnPaidForThisMonth.toLowerCase() ||
                    subItem.name.toString().toLowerCase() ==
                        kCcReferred.toLowerCase()) {
                  subItem.isApplied = true;
                  subItem.isOptionSelected = true;
                  fItem.filterSelectedCount++;
                  if (fItem.type == kMapKeyCollectionStatus) {
                    selectedCollectionStatusList.add(subItem);
                  }
                }
              } else if (subItem.name ==
                  event.selectedFilter?.filterEnum?.name) {
                subItem.isApplied = true;
                subItem.isOptionSelected = true;
                fItem.filterSelectedCount++;
                if (fItem.type == kMapKeyCollectionStatus) {
                  selectedCollectionStatusList.add(subItem);
                }
              }
            }
          }
          reqEntity.filterSortAttributes =
              await _getSelectedFilterData(filterMasterList);
        }
      } else {
        if (event.selectedFilter?.filterEnum?.name ==
            FilterEnum.repoStock.name) {
          repoStock = "R";
          reqEntity.repoStock = repoStock;
        } else {
          additionalAppliedFilter[
              event.selectedFilter?.filterEnum?.name ?? "".toString()] = true;
          reqEntity.additionalFilterAttributes = additionalAppliedFilter;
        }
      }
    }
    await _fetchAllocatedAccounts(emit, reqEntity);
    _getCollectionStatusFromMasterFilterList();

//this filter api
    if (filterMasterList.isEmpty) {
      List<CategoryEntity> filterList =
          await filterRepository.fetchFilterData();

      filterList.add(CategoryEntity(
          name: kFocucCustomerWithSpace,
          type: kFocusCustomer,
          subCategories: collectionStatusMasterData,
          viewType: 3,
          order: 9));
      final filtersBasedOnUsertype =
          await _filterOptionsBasedOnUserType(filterList);

      if (filterList.isNotEmpty) filterMasterList = filtersBasedOnUsertype;
    }

    _updateFilterAndAllocatedAccountsData(
        emit, AllocatedAccountsStatus.success);
  }

  Future<List<CategoryEntity>> _filterOptionsBasedOnUserType(
      List<CategoryEntity> filterList) async {
    final userInfoEntity = UserSessionInfo().userInfoEntity;
    isSupervisor = userInfoEntity.isSupervisor();
    if (isSupervisor) {
      filterList
          .removeWhere((element) => element.type == kMapKeySupervisorReferred);
    }
    //remove sortby for focus customer
    filterList.removeWhere((element) => element.type == kMapKeySortBy);
    List<Reportee> reporteeList = userInfoEntity.reporteesList ?? [];
    var filterByFE = filterList
        .firstWhereOrNull((element) => element.name == kMapKeyFilterByFE);
    filterByFE?.subCategories?.clear();

    if (filterByFE != null) {
      if (isSupervisor) {
        var selectAll = SubCategoryEntity(name: kSelectAll);
        var myContracts = SubCategoryEntity(
            name: kMyContracts,
            value: userInfoEntity.empCode?.toString() ?? "");
        filterByFE.subCategories?.add(selectAll);
        filterByFE.subCategories?.add(myContracts);
        final reporteeSubcategory = reporteeList.map((e) => SubCategoryEntity(
            name: e.userName ?? "-", value: e.sapCode ?? "-"));
        filterByFE.subCategories?.addAll(reporteeSubcategory);
      } else {
        filterList.removeWhere((element) => element.name == kMapKeyFilterByFE);
      }
    }
    return filterList;
  }

  //Load More records
  FutureOr<void> _onFetchLoadMoreAllocatedAccounts(
      LoadMoreAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    if (totalAllocatedAccounts != listAccounts.length) {
      emit(state.copyWith(
        loadMore: !state.loadMore,
      ));
      currentPage = currentPage + 1;
      AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
      reqEntity.filterSortAttributes =
          await _getSelectedFilterData(filterMasterList);
      await _fetchAllocatedAccounts(emit, reqEntity);

      _updateFilterAndAllocatedAccountsData(
          emit, AllocatedAccountsStatus.success);
    }
  }

  //Search Started
  FutureOr<void> _onTapSearchIcon(OnSearchWidgetTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    isSearchEnabled = event.isSearchWidgetEnabled!;
    listAccounts.clear();
    _resetFilterMasterDataOnSearch();
    emit(state.copyWith(
        isSearched: !state.isSearched,
        listAccounts: [],
        status: AllocatedAccountsStatus.searchStarted));
  }

  //ON Search
  FutureOr<void> _onFetchAllocatedAccountsOnSearch(OnSearchIconTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    searchText = event.searchText?.toUpperCase();
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.searchText = event.searchText?.toUpperCase();
    currentPage = 1;
    listAccounts.clear();
    await _fetchAllocatedAccounts(emit, reqEntity, isSearch: true);
    _updateFilterAndAllocatedAccountsData(emit, AllocatedAccountsStatus.success,
        searchText: searchText!, isSearchEnabled: true);
  }

  FutureOr<void> _onCollectionChipTapped(
      UpdateSelectedCollectionChipEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    resetChipOptions();
    int selectedIndex = -1;
    SubCategoryEntity collectionChip = event.selectedCollectionChip;
    selectedCollectionStatusList.clear();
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

    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.filterSortAttributes =
        await _getSelectedFilterData(filterMasterList);

    listAccounts.clear();
    currentPage = 1;
    await _fetchAllocatedAccounts(emit, reqEntity);
    //Emit state
    _updateFilterAndAllocatedAccountsData(
      emit,
      AllocatedAccountsStatus.success,
    );
  }

  void resetChipWithSelectedOption({required List<CategoryEntity> filterList}) {
    for (CategoryEntity value in filterList) {
      if (value.type == kFocusCustomer) {
        collectionStatusMasterData =
            value.subCategories ?? collectionStatusMasterData;
      }
    }
  }

  // on apply filters
  FutureOr<void> _onApplyFilterDataUpdateEvent(
      UpdateDataOnApplyFilterEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    currentPage = 1;
    listAccounts.clear();
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    List<CategoryEntity> filterList = event.filterData;
    resetChipWithSelectedOption(filterList: filterList);
    if (filterList.isNotEmpty) {
      filterMasterList = filterList;
    }
    selectedCollectionStatusList.clear();
    _updateSelectedCollectionStatusListFromMasterFilterList();
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.filterSortAttributes = await _getSelectedFilterData(filterList);
    await _fetchAllocatedAccounts(emit, reqEntity);
    _updateFilterAndAllocatedAccountsData(
        emit, AllocatedAccountsStatus.success);
  }

  //Filter Refresh
  FutureOr<void> _onFilterRefreshEvent(FilterRefreshEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    _updateFilterAndAllocatedAccountsData(
        emit, AllocatedAccountsStatus.success);
  }

  void resetChipOptions() {
    if (collectionStatusMasterData.isNotEmpty) {
      for (SubCategoryEntity value in collectionStatusMasterData) {
        value.isApplied = false;
        value.isOptionSelected = false;
      }
    }
  }

  //Private function
  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      AllocatedAccountsStatus status,
      {bool isSearchEnabled = false,
      String searchText = "",
      String contactNumber = "",
      String message = ""}) async {
    List<CategoryEntity>? deepCopyData =
        _getFilterDataDeepCopy(filterMasterList);

    SubCategoryEntity? isSelectedAllCategory = deepCopyData
        ?.firstWhereOrNull((element) => element.name == kMapKeyFilterByFE)
        ?.subCategories
        ?.firstWhereOrNull((subCategory) =>
            subCategory.name == kSelectAll && subCategory.isOptionSelected);

    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilterByFE = FilterCategoryEntity(
        categoryName: isSelectedAllCategory != null
            ? kAll
            : AllocatedAccountsConstants.kFilterByFE,
        filterCategoryType: isSelectedAllCategory != null
            ? FilterCategoryType.none
            : FilterCategoryType.filterByFE);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: AllocatedAccountsConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );

    var filterByFE = filterMasterList
        .firstWhereOrNull((element) => element.name == kMapKeyFilterByFE);
    if (filterByFE != null) {
      if (isSupervisor) {
        filterModel = SearchFilterEntity(
            filterItem: listItemFilter,
            sortItem: listItemSort,
            filterByFeItem: listItemFilterByFE);
      }
    } else {
      filterModel = SearchFilterEntity(
          filterItem: listItemFilter, sortItem: listItemSort);
    }

    int selectedFilterCount = _getFilterCounts(filterMasterList);

    emit(state.copyWith(
        listAccounts: listAccounts,
        filterListWithSelectedItems: deepCopyData,
        collectionStatusList: collectionStatusMasterData,
        selectedFilterCount: selectedFilterCount,
        searchFilterModel: filterModel,
        totalAllocatedAccounts: totalAllocatedAccounts,
        isSearched: isSearchEnabled,
        status: status,
        loadMore: false,
        searchText: searchText,
        contactNumber: contactNumber,
        contactNumberListEntity: contactNumberListEntity,
        message: message));
  }

  void _updateMasterFilterListFromCollectionChips(
      List<SubCategoryEntity> colStatusList) {
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == kFocusCustomer) {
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

  Future<Map<String, String?>> _getSelectedFilterData(
      List<CategoryEntity> selectedFilters) async {
    var selectedFilterData = <String, String?>{};
    if (selectedFilters.isNotEmpty) {
      for (var category in selectedFilters) {
        category.subCategories?.forEach((element) {
          element.isApplied = element.isOptionSelected;
        });
        final List<String>? subCategory = category.subCategories
            ?.where((element) => element.isOptionSelected)
            .toList()
            .map((e) => _transformMap(category, e))
            .toList();
        if (subCategory?.isNotEmpty ?? false) {
          // (UDBTEY-7542) NPA by Definition (NBD) collection status it is not working so
          // comment out below line if any issue comes for filter and sort please
          // check for mentioned collection status
          // var options = Uri.encodeComponent(subCategory!.join(", "));
          if (category.name.toLowerCase() == kMapKeyFilterByFE.toLowerCase()) {
            final userInfoEntity = UserSessionInfo().userInfoEntity;
            var reporteeList = userInfoEntity.reporteesList ?? [];
            List<String> sapCode = subCategory
                    ?.map((value) =>
                        reporteeList
                            .firstWhereOrNull(
                                (element) => element.userName == value)
                            ?.sapCode ??
                        "")
                    .where((code) => code.isNotEmpty)
                    .toList() ??
                [];
            if (subCategory?.contains(kMyContracts) ?? false) {
              sapCode.add(userInfoEntity.empCode ?? "");
            }
            sapCode.remove("");
            selectedFilterData[category.type.toLowerCase()] =
                sapCode.join(", ");
          } else {
            selectedFilterData[category.type.toLowerCase()] =
                subCategory?.join(", ");
          }
        } else {
          selectedFilterData[category.type.toLowerCase()] = null;
        }
      }
    }

    return selectedFilterData;
  }

  String _transformMap(
      CategoryEntity category, SubCategoryEntity subCategoryEntity) {
    if (category.type.toLowerCase() == kSortByKey.toLowerCase()) {
      return AllocatedAccountsConstants.sortQueryMap[subCategoryEntity.name] ??
          "";
    } else if (category.type.toLowerCase() == kMapKeyActions.toLowerCase() &&
        subCategoryEntity.name.toLowerCase() ==
            monthOnBook36Text.toLowerCase()) {
      return kNewMonthOnBook36Text;
    } else {
      return subCategoryEntity.name;
    }
  }

  Future<String> _defaultApplySelectAllFilterByFE() async {
    final userInfoEntity = UserSessionInfo().userInfoEntity;
    if (userInfoEntity.isSupervisor()) {
      var reporteeList = userInfoEntity.reporteesList ?? [];
      List<String> sapCodes = reporteeList
          .map((element) => element.sapCode ?? "")
          .where((code) => code.isNotEmpty)
          .toList();
      sapCodes.add(userInfoEntity.empCode ?? "");
      return sapCodes.join(", ");
    }
    return "";
  }

  //Allocated Accounts API Calls
  FutureOr<void> _fetchAllocatedAccounts(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      AllocatedAccountsReqEntity reqEntity,
      {bool isSearch = false}) async {
    reqEntity.pageNumber = currentPage;
    reqEntity.pageSize = AllocatedAccountsConstants.kPageSize;

    if ((reqEntity.filterSortAttributes?[kMapKeyFilterByFEAPI.toLowerCase()] ==
            null) ||
        ((reqEntity.filterSortAttributes?[kMapKeyFilterByFEAPI.toLowerCase()])
                ?.isEmpty ??
            false)) {
      String filterByFEValues = await _defaultApplySelectAllFilterByFE();
      if (filterByFEValues.isNotEmpty) {
        if (reqEntity.filterSortAttributes == null) {
          Map<String, String> filterSortAttributes = {};
          filterSortAttributes[kMapKeyFilterByFEAPI.toLowerCase()] =
              filterByFEValues;
          reqEntity.filterSortAttributes = filterSortAttributes;
        } else {
          reqEntity.filterSortAttributes?[kMapKeyFilterByFEAPI.toLowerCase()] =
              filterByFEValues;
        }
      }
    }

    if (!isSearch) {
      reqEntity.additionalFilterAttributes = additionalAppliedFilter;
      reqEntity.repoStock = repoStock;
    }

    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository.fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      totalAllocatedAccounts = result.data.totalCount ?? 0;
      focusCustomerFiilterList = result.data.focusCustomerFilterList ?? [];
      if (currentPage == 1) listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      //TODO Handle exceptions
      //  handleAllocatedAccountsFailure(emit, result as Fail);
    }
    // }
  }

  List<SubCategoryEntity> _getCollectionStatusFromMasterFilterList() {
    try {
      List<String> focusCustomer = focusCustomerFiilterList;
      collectionStatusMasterData.clear();
      if (focusCustomer.isNotEmpty) {
        for (var value in focusCustomer) {
          collectionStatusMasterData.add(SubCategoryEntity(name: value));
        }
      }
      return collectionStatusMasterData;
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

  List<SubCategoryEntity> _getNewSubFilterCatData(
      List<SubCategoryEntity> sourceSubList) {
    List<SubCategoryEntity> subFilterList = [];
    if (sourceSubList.isNotEmpty) {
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
      List<CategoryEntity> sourceFilterList) {
    List<CategoryEntity>? deepCopyFilterData = [];
    if (sourceFilterList.isNotEmpty) {
      for (var filterCat in sourceFilterList) {
        List<SubCategoryEntity> newSubCatData =
            _getNewSubFilterCatData(filterCat.subCategories!);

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

  List<SubCategoryEntity> _getResetSubFilterData(
      List<SubCategoryEntity> sourceSubList) {
    List<SubCategoryEntity> subFilterList = [];
    if (sourceSubList.isNotEmpty) {
      for (var element in sourceSubList) {
        subFilterList.add(SubCategoryEntity(name: element.name));
      }
    }
    return subFilterList;
  }

  void _resetFilterMasterDataOnSearch() {
    //Reset Filter Data
    if (filterMasterList.isNotEmpty) {
      for (var filterCat in filterMasterList) {
        filterCat.filterSelectedCount = 0;
        filterCat.subCategories =
            _getResetSubFilterData(filterCat.subCategories!);
      }
    }
    //Reset Selected Collection List
    selectedCollectionStatusList.clear();
    isSearchEnabled = false;
  }

  void _updateSelectedCollectionStatusListFromMasterFilterList() {
    selectedCollectionStatusList.clear();
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type ==
            AllocatedAccountsConstants.kCollectionStatusText) {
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

  Future<bool> getNetworkStatus() async {
    return connectivityInfo.isInternetAvailable();
  }
}

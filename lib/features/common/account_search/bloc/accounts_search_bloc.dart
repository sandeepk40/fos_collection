import "dart:async";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "package:flutter/cupertino.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../network/network_service.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/components/filter/domain/category_entity.dart";
import "../../../../core/components/filter/domain/filter_category_entity.dart";
import "../../../../core/components/filter/domain/search_filter_entity.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../account/data/datasource/remote/allocated_account_api.dart";
import "../../account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../account/domain/entities/allocated_account_entity.dart";
import "../../account/domain/entities/allocated_account_request_entity.dart";
import "../../account/domain/repositories/allocated_accounts_repository.dart";

part "accounts_search_event.dart";
part "accounts_search_state.dart";

class AccountsSearchBloc
    extends Bloc<AccountsSearchEvent, AccountsSearchDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late NetworkConnectivityInfo connectivityInfo;

  int currentPage = 1;
  int counter = 0;
  int totalAllocatedAccounts = 0;
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity;
  bool isSearchEnabled = false;
  String? searchText;
  List<CategoryEntity> filterMasterList = [];
  List<SubCategoryEntity> selectedCollectionStatusList = [];
  List<ContactNumberEntity> contactNumberListEntity = [];

  AccountsSearchBloc(
      {AllocatedAccountsRepository? accountListingRepo,
      NetworkConnectivityInfo? connectivityInfo})
      : super(AccountsSearchDataState(status: AccountsSearchStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    on<OnSearchTypeEvent>(_onFetchAllocatedAccountsOnSearch);
  }

  //ON Search
  FutureOr<void> _onFetchAllocatedAccountsOnSearch(
      OnSearchTypeEvent event, Emitter<AccountsSearchDataState> emit) async {
    searchText = event.searchText?.toUpperCase();
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.searchText = event.searchText?.toUpperCase();
    currentPage = 1;
    listAccounts.clear();
    await _fetchAllocatedAccounts(emit, reqEntity);
    await _updateFilterAndAllocatedAccountsData(
        emit, AccountsSearchStatus.onSearchsuccess,
        searchText: searchText!, isSearchEnabled: true);
  }

  //Private function
  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<AccountsSearchDataState> emit, AccountsSearchStatus status,
      {bool isSearchEnabled = false,
      String searchText = "",
      String contactNumber = "",
      String message = ""}) async {
    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: AllocatedAccountsConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );

    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);

    List<CategoryEntity>? deepCopyData =
        _getFilterDataDeepCopy(filterMasterList);
    List<SubCategoryEntity> collectionStatusDataList =
        _getCollectionStatusFromMasterFilterList(filterMasterList);
    int selectedFilterCount = _getFilterCounts(filterMasterList);

    emit(state.copyWith(
        listAccounts: listAccounts,
        filterListWithSelectedItems: deepCopyData,
        collectionStatusList: collectionStatusDataList,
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

  //Allocated Accounts API Calls
  FutureOr<void> _fetchAllocatedAccounts(Emitter<AccountsSearchDataState> emit,
      AllocatedAccountsReqEntity reqEntity) async {
    reqEntity.pageNumber = currentPage;
    reqEntity.pageSize = AllocatedAccountsConstants.kPageSize;
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository.fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      totalAllocatedAccounts = result.data.totalCount ?? 0;
      if (currentPage == 1) listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      emit(state.copyWith(status: AccountsSearchStatus.failure));
    }
  }

  List<SubCategoryEntity> _getCollectionStatusFromMasterFilterList(
      List<CategoryEntity> filterMasterData) {
    List<SubCategoryEntity> collectionStatusMasterData = [];
    try {
      collectionStatusMasterData = filterMasterList
              .firstWhere((element) =>
                  element.type ==
                  AllocatedAccountsConstants.kCollectionStatusText)
              .subCategories ??
          [];
    } catch (_) {
      emit(state.copyWith(status: AccountsSearchStatus.noDataFound));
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

  Future<bool> getNetworkStatus() async {
    return connectivityInfo.isInternetAvailable();
  }
}

import "dart:async";
import "package:dartz/dartz_unsafe.dart";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "../../../account_filter/data/datasource/local/allocated_accounts_filters_db_datasource.dart";
import "../../../account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "../../../account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../../account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "../../allocated_accounts_constants.dart";
import "../../data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../data/datasource/remote/allocated_account_api.dart";
import "../../data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../../domain/entities/allocated_account_request_entity.dart";
import "../../domain/entities/filter_category_entity.dart";
import "../../domain/entities/search_filter_entity.dart";
import "../../domain/repositories/allocated_accounts_repository.dart";
import "../../../../network/network_service.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

part "allocated_accounts_event.dart";
part "allocated_accounts_state.dart";

class AllocatedAccountsBloc
    extends Bloc<AllocatedAccountsEvent, AllocatedAccountsWithFilterDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late AllocatedAccountsFiltersRepository filterRepository;

  int currentPage = 1;
  int totalAllocatedAccounts = 0;
  bool isApiCall = false;
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity;
  bool isSearchEnabled = false;
  String? searchText;
  List<CategoryEntity> filterMasterList = [];
  List<SubCategoryEntity> collectionStatusList = [];
  List<SubCategoryEntity> selectedCollectionStatusList = [];

  AllocatedAccountsBloc(
      [AllocatedAccountsRepository? accountListingRepo,
      AllocatedAccountsFiltersRepository? filterRepositoryRepo])
      : super(AllocatedAccountsWithFilterDataState(
            status: AllocatedAccountsStatus.initial)) {
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    filterRepository = filterRepositoryRepo ??
        AllocatedAccountsFiltersRepositoryImpl(
            AllocatedAccountsFiltersDataSourceImpl(),
            AllocatedAccountsFiltersDbDataSourceImpl());
    on<GetAllocatedAccountsEvent>(_fetchAllocatedAccountsWithFilter);
    on<LoadMoreAllocatedAccountsEvent>(_fetchLoadMoreAllocatedAccounts);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<OnSearchIconTapEvent>(_fetchAllocatedAccountsOnSearch);
    on<UpdateSelectedCollectionChipEvent>(_onCollectionChipTapped);
    on<UpdateFilterDataEvent>(_onUpdateFilterDataEvent);
    on<FilterRefreshEvent>(_onFilterRefresh);

  }
  FutureOr<void> _onFilterRefresh(FilterRefreshEvent event,Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    List<SubCategoryEntity> collectionStatusMasterList = getCollectionStatus();
    _updateFilterAndAllocatedAccountsData(emit, false, "",
        collectionStatusMasterList, AllocatedAccountsStatus.success, false);
  }

  FutureOr<void> _fetchLoadMoreAllocatedAccounts(
      LoadMoreAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    currentPage = currentPage + 1;
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    await _fetchAllocatedAccounts(emit, reqEntity);

    List<SubCategoryEntity> collectionStatusMasterList = getCollectionStatus();
    _updateFilterAndAllocatedAccountsData(emit, false, "",
        collectionStatusMasterList, AllocatedAccountsStatus.success, false);
  }

  FutureOr<void> _fetchAllocatedAccountsWithFilter(
      GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    if (filterMasterList.isEmpty) {
      currentPage = 1;
      listAccounts.clear();
      List<CategoryEntity> filterList =
          await filterRepository.fetchFilterData();
      //TODO Check Success/Failure
      if (filterList.isNotEmpty) {
        filterMasterList = filterList;
      }
    }
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    await _fetchAllocatedAccounts(emit, reqEntity);

    List<SubCategoryEntity> collectionStatusMasterList = getCollectionStatus();
    _updateFilterAndAllocatedAccountsData(emit, false, "",
        collectionStatusMasterList, AllocatedAccountsStatus.success, false);
  }

  FutureOr<void> _onCollectionChipTapped(
      UpdateSelectedCollectionChipEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    int selectedIndex = -1;
    SubCategoryEntity collectionChip = event.selectedCollectionChip;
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
    List<SubCategoryEntity> collectionStatusList =
        getUpdatedCollectionStatus(collectionChip);
    var selectedChips = getSelectedChips();
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    if (selectedChips.isNotEmpty) {
      reqEntity.filterSortAttributes = selectedChips;
    }
    listAccounts.clear();
    currentPage = 1;
    await _fetchAllocatedAccounts(emit, reqEntity);
    int selectedFilterCount = selectedCollectionStatusList.length;
    _updateFilterAndAllocatedAccountsData(emit, false, "", collectionStatusList,
        AllocatedAccountsStatus.success, false,
        selectedFilterCount: selectedFilterCount);
  }

  // on apply filters
  FutureOr<void> _onUpdateFilterDataEvent(
      UpdateFilterDataEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    if (filterMasterList.isEmpty) {
      currentPage = 1;
      listAccounts.clear();
    }
      List<CategoryEntity> filterList = event.filterData;
      //TODO Check Success/Failure
      if (filterList.isNotEmpty) {
        filterMasterList = filterList;
      }
    // selectedCollectionStatusList.clear();
    int selectedFilterCount = 0;

    List<SubCategoryEntity> collectionStatusMasterList = [];
    filterMasterList.forEach((element) {
       element.subCategories?.forEach((element1) {
         if(element1.isOptionSelected){
           selectedCollectionStatusList.add(element1);
           collectionStatusMasterList.add(SubCategoryEntity(name: element1.name, isOptionSelected: true, isApplied: true));
           selectedFilterCount++;
         }
       });
     });
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    currentPage = 1;
    reqEntity.filterSortAttributes = getSelectedChips();
    await _fetchAllocatedAccounts(emit, reqEntity);

    _updateFilterAndAllocatedAccountsData(emit, false, "",
        collectionStatusMasterList, AllocatedAccountsStatus.success, false,selectedFilterCount:selectedFilterCount);
  }

  Map<String, String?> getSelectedChips() {
    var selectedChips = <String, String?>{};
    final List<String> selectedChipList = [];
    if (selectedCollectionStatusList.isNotEmpty) {
      for (var element in selectedCollectionStatusList) {
        selectedChipList.add(element.name);
      }
    }
    if (selectedChipList.isNotEmpty) {
      var encodedChipParams = Uri.encodeComponent(selectedChipList.join(", "));
      selectedChips[AllocatedAccountsConstants.CollectionStatusText] =
          encodedChipParams;
    }
    return selectedChips;
  }

  List<CategoryEntity> getUpdatedFilterList(){
    return filterMasterList;
  }

  List<SubCategoryEntity> getUpdatedCollectionStatus(
      SubCategoryEntity collectionChip) {
    List<SubCategoryEntity> collectionStatusMasterList = getCollectionStatus();
    if (selectedCollectionStatusList.isNotEmpty) {
      for (var collectionMasterData in collectionStatusMasterList) {
        for (var element in selectedCollectionStatusList) {
          if (collectionMasterData.name == element.name) {
            collectionMasterData.isApplied = true;
            collectionMasterData.isOptionSelected = true;
            break;
          }
        }
      }
    }
    return collectionStatusMasterList;
  }

  //Allocated Accounts API Calls
  FutureOr<void> _fetchAllocatedAccounts(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      AllocatedAccountsReqEntity reqEntity) async {
    reqEntity.pageNumber = currentPage;
    reqEntity.pageSize = AllocatedAccountsConstants.kPageSize;
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository.fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      totalAllocatedAccounts = result.data.totalCount ?? 0;
      if(currentPage==1)listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      //TODO Handle exceptions
      //  handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }

  //Search Started
  FutureOr<void> _onTapSearchIcon(OnSearchWidgetTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    isSearchEnabled = event.isSearchWidgetEnabled!;
    listAccounts.clear();
    emit(state.copyWith(
        isSearched: !state.isSearched,
        listAccounts: [],
        status: AllocatedAccountsStatus.searchStarted));
  }

  //ON Search
  FutureOr<void> _fetchAllocatedAccountsOnSearch(OnSearchIconTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    searchText = event.searchText?.toUpperCase();
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.searchText = event.searchText?.toUpperCase();
    currentPage = 1;
    listAccounts.clear();
    await _fetchAllocatedAccounts(emit, reqEntity);
    _updateFilterAndAllocatedAccountsData(emit, false, searchText!,
        collectionStatusList, AllocatedAccountsStatus.success, true);
  }

  List<SubCategoryEntity> getCollectionStatus() {
    List<SubCategoryEntity> collectionStatusMasterList = [];
    List<SubCategoryEntity> collectionStatusMasterData = filterMasterList
        .firstWhere((element) => element.type == "CollectionStatus")
        .subCategories!;

    for (var element in collectionStatusMasterData) {
      element.isApplied = false;
      element.isOptionSelected = false;
      collectionStatusMasterList.add(element);
    }
    return collectionStatusMasterList;
  }

  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      bool loadMore,
      String searchText,
      List<SubCategoryEntity> collectionStatusMasterList,
      AllocatedAccountsStatus status,
      bool isSearchEnabled,
      {int selectedFilterCount = 0}) async {
    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: AllocatedAccountsConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );

    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);
    //load more check
    bool loadMoreStatus = (listAccounts.length < totalAllocatedAccounts);
    List<CategoryEntity>? deepCopyData = deepCopy(filterMasterList);

    emit(state.copyWith(
        listAccounts: listAccounts,
        filterListWithSelectedItems: deepCopyData,
        collectionStatusList: collectionStatusMasterList,
        selectedFilterCount: selectedCollectionStatusList.length,
        searchFilterModel: filterModel,
        totalAllocatedAccounts: totalAllocatedAccounts,
        isSearched: isSearchEnabled,
        status: status,
        loadMore: loadMoreStatus,
        searchText: searchText));
  }

  List<CategoryEntity>? deepCopy(List<CategoryEntity> source) {
    List<CategoryEntity>? deepCopyFilterData = source.toList();
    return deepCopyFilterData;
  }

}

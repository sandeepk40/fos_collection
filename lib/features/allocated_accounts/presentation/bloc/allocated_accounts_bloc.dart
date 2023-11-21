import "dart:async";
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
  int pageSize = 25; //Move this to Const/Config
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
    on<GetAllocatedAccountsEvent>(_fetchAccountListing);
    on<ResetAllocatedAccountListEvent>(_resetAccountListing);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
     on<OnSearchIconTapEvent>(_fetchAccountListingOnSearch);
    on<UpdateSelectedCollectionChipEvent>(_onCollectionChipTapped);
  }
  //NEW
  FutureOr<void> _onCollectionChipTapped(
      UpdateSelectedCollectionChipEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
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
     List<SubCategoryEntity> collectionStatusList = getUpdatedCollectionStatus(collectionChip);
    var selectedChips = getSelectedChips();
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    if (selectedChips.isNotEmpty){
      reqEntity.filterSortAttributes = selectedChips;
    }
    listAccounts.clear();
    currentPage=1;
    await _fetchAllocatedAccounts(emit,reqEntity);
    _updateFilterAndAllocatedAccountsData(
        emit, false, "", collectionStatusList,AllocatedAccountsStatus.success, false);
  }
  //NEW
  Map<String, String?> getSelectedChips(){
    var selectedChips = <String, String?>{};
    final List<String> selectedChipList = [];
    if (selectedCollectionStatusList.isNotEmpty) {
      selectedCollectionStatusList.forEach((element) {
        selectedChipList.add(element.name);
      });
    }
    if (selectedChipList.isNotEmpty){
      var encodedChipParams = Uri.encodeComponent(selectedChipList.join(", "));
      //TODO CollectionStatus move to const
      selectedChips["CollectionStatus"] = encodedChipParams;
    }
    return selectedChips;
  }
  //NEW
  List<SubCategoryEntity> getUpdatedCollectionStatus(SubCategoryEntity collectionChip){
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
  //NEW API Calls
  FutureOr<void> _fetchAllocatedAccounts(Emitter<AllocatedAccountsWithFilterDataState> emit,AllocatedAccountsReqEntity reqEntity) async{
    reqEntity.pageNumber = currentPage;
    reqEntity.pageSize = pageSize;
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
        .fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      //TODO listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);

    } else if (result is Fail) {
      //TODO Handle exceptions
      //  handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _resetAccountListing(ResetAllocatedAccountListEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    resetAllocatedAccountList();
  }

  FutureOr<void> _onTapSearchIcon(OnSearchWidgetTapEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    isSearchEnabled = event.isSearchWidgetEnabled!;
    if (event.isSearchWidgetEnabled!) {
      emit(state.copyWith(isSearched: !state.isSearched,listAccounts: []));
    } else {
      final Result<AllocatedAccountDataEntity> result =
          await accountListingRepository
              .fetchAllocatedAccounts(accountsReqEntity);
      if (result is Success<AllocatedAccountDataEntity>) {
        listAccounts.clear();
        handleAllocatedAccountsSuccess(emit, result.data,isSearchEnabled: false);
      } else if (result is Fail) {
        //  handleAllocatedAccountsFailure(emit, result as Fail);
      }
    }
  }

  bool shouldMakeAPICall() {
    return currentPage == 1 || listAccounts.length < totalAllocatedAccounts;
  }

  FutureOr<void> _fetchAccountListingOnSearch(
      OnSearchIconTapEvent event, Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    searchText = event.searchText?.toUpperCase();

    AllocatedAccountsReqEntity accountsReqEntity = AllocatedAccountsReqEntity(
        pageNumber: 1, pageSize: 10, searchText: searchText);
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
            .fetchAllocatedAccounts(accountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      listAccounts.clear();
     //TODO emit(const AllocatedAccountsInitialState());
      handleAllocatedAccountsSuccess(emit, result.data,
          searchText: searchText!, isSearchEnabled: true);
    } else if (result is Fail) {
     // handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }

  //RAMPAL
  FutureOr<void> _fetchAccountListing(GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    int currPage = currentPage;

    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    accountsReqEntity = accountsReqEntity ??
        (event.accountListingReqModel ?? AllocatedAccountsReqEntity());
    accountsReqEntity?.pageNumber =
        currPage; //TODO FIX to currentPage ONCE API Team fix
    accountsReqEntity?.pageSize = AllocatedAccountsConstants.kPageSize;
    accountsReqEntity?.searchText = searchText;

    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
            .fetchAllocatedAccounts(accountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      totalAllocatedAccounts = result.data.totalCount ?? 0;
      listAccounts.addAll(result.data.allocatedAccounts);
      List<CategoryEntity> filterList =
          await filterRepository.fetchFilterData();
      //TODO Check Success/Failure
      if (filterList.isNotEmpty) {
        filterMasterList = filterList;
        List<SubCategoryEntity> collectionStatusMasterList =
            getCollectionStatus();
        _updateFilterAndAllocatedAccountsData(
            emit, false, "", collectionStatusMasterList,AllocatedAccountsStatus.success, false);
      }
      handleAllocatedAccountsSuccess(emit, result.data);
    } else if (result is Fail) {
     // handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }
//NEW
  List<SubCategoryEntity> getCollectionStatus() {
    List<SubCategoryEntity> collectionStatusMasterList = [];
    List<SubCategoryEntity> collectionStatusMasterData = filterMasterList
        .firstWhere((element) => element.type == "CollectionStatus")
        .subCategories!;

    collectionStatusMasterData.forEach((element) {
      element.isApplied = false;
      element.isOptionSelected= false;
      collectionStatusMasterList.add(element);
    });
    return collectionStatusMasterList;
  }
  // FutureOr<void> _fetchAccountListing1(GetAllocatedAccountsEvent event,
  //     Emitter<AllocatedAccountsWithFilterDataState> emit) async {
  //   bool isInitial = currentPage == 1;
  //   int currPage = currentPage;
  //   //TODO: Not call the api again if it is already calling
  //   if (isApiCall) {
  //     return;
  //   }
  //
  //   if (shouldMakeAPICall()) {
  //     isApiCall = true;
  //     isInitial
  //         ? emit(AllocatedAccountsInitialState(isSearched: isSearchEnabled))
  //         : emit(AllocatedAccountsLoadedState(
  //             isSearched: isSearchEnabled,
  //             listAccounts: listAccounts,
  //             loadMore: true,
  //             totalAllocatedAccounts: totalAllocatedAccounts));
  //     accountsReqEntity = accountsReqEntity ??
  //         (event.accountListingReqModel ?? AllocatedAccountsReqEntity());
  //     accountsReqEntity?.pageNumber =
  //         currPage; //TODO FIX to currentPage ONCE API Team fix
  //     accountsReqEntity?.pageSize = AllocatedAccountsConstants.kPageSize;
  //     accountsReqEntity?.searchText = searchText;
  //
  //     final Result<AllocatedAccountDataEntity> result =
  //         await accountListingRepository
  //             .fetchAllocatedAccounts(accountsReqEntity);
  //     if (result is Success<AllocatedAccountDataEntity>) {
  //       handleAllocatedAccountsSuccess(emit, result.data);
  //     } else if (result is Fail) {
  //       handleAllocatedAccountsFailure(emit, result as Fail);
  //     }
  //   }
  // }

  void handleAllocatedAccountsSuccess(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      AllocatedAccountDataEntity accounts,
  {bool isSearchEnabled =false,
      String searchText = ""}) {
    isApiCall = false;
    totalAllocatedAccounts = accounts.totalCount ?? 0;
    List<SubCategoryEntity> collectionStatusMasterList = getCollectionStatus();
    if (accounts.allocatedAccounts.isEmpty) {
      _updateFilterAndAllocatedAccountsData(
          emit, false, searchText, collectionStatusMasterList,AllocatedAccountsStatus.success,isSearchEnabled);
    } else {
      currentPage++;
      listAccounts.addAll(accounts.allocatedAccounts);
      _updateFilterAndAllocatedAccountsData(
          emit, false, searchText, collectionStatusMasterList,AllocatedAccountsStatus.success, isSearchEnabled);
      // emit(AllocatedAccountsLoadedState(
      //     isSearched: isSearchEnabled,
      //     listAccounts: listAccounts,
      //     loadMore: false,
      //     totalAllocatedAccounts: totalAllocatedAccounts,searchText:searchText));
    }
  }

  // void handleAllocatedAccountsFailure(
  //     Emitter<AllocatedAccountsWithFilterDataState> emit, Fail failure) {
  //   isApiCall = false;
  //   emit(AllocatedAccountsErrorState(
  //     failure.errorMessage ?? "",
  //     isSearched: isSearchEnabled,
  //   ));
  // }



  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      bool loadMore,
      String searchText,
      List<SubCategoryEntity> collectionStatusMasterList, AllocatedAccountsStatus status, bool isSearchEnabled) async {
    FilterCategoryEntity listItemSort = FilterCategoryEntity(
        categoryName: AllocatedAccountsConstants.kSortBy,
        filterCategoryType: FilterCategoryType.sort);
    FilterCategoryEntity listItemFilter = FilterCategoryEntity(
      categoryName: AllocatedAccountsConstants.kFilter,
      filterCategoryType: FilterCategoryType.filter,
    );

    SearchFilterEntity filterModel =
        SearchFilterEntity(filterItem: listItemFilter, sortItem: listItemSort);

    emit(state.copyWith(
        listAccounts: listAccounts,
        filterListWithSelectedItems: filterMasterList,
        collectionStatusList: collectionStatusMasterList,
        selectedFilterCount: 0,
        searchFilterModel: filterModel,
        totalAllocatedAccounts: totalAllocatedAccounts,
    isSearched: isSearchEnabled,
    status: status));
  }

  void resetAllocatedAccountList() {
    listAccounts = [];
    currentPage = 1;
    totalAllocatedAccounts = 0;
    isApiCall = false;
    accountsReqEntity = null;
  }
}

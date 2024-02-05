import "dart:async";
import "dart:io";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "package:flutter/cupertino.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/datasource/remote/call_status_api.dart";
import "../../../../common/account/data/datasource/remote/online_call_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/data/repository_imp/call_status_repository_impl.dart";
import "../../../../common/account/data/repository_imp/online_call_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/entities/call_status_entity.dart";
import "../../../../common/account/domain/entities/filter_category_entity.dart";
import "../../../../common/account/domain/entities/search_filter_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/account/domain/repositories/call_status_repository.dart";
import "../../../../common/account/domain/repositories/online_call_repository.dart";
import "package:url_launcher/url_launcher.dart";
import "package:database/collection/data_sync/allocated_accounts_filters_db_datasource.dart";
import "../../../account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "../../../account_filter/data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "../../../account_filter/domain/entities/category_entity.dart";
import "../../../account_filter/domain/repositories/allocated_accounts_filters_repository.dart";
import "../../allocated_accounts_constants.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../filter_type.dart";

part "allocated_accounts_event.dart";

part "allocated_accounts_state.dart";

class AllocatedAccountsBloc
    extends Bloc<AllocatedAccountsEvent, AllocatedAccountsWithFilterDataState> {
  late AllocatedAccountsRepository accountListingRepository;
  late AllocatedAccountsFiltersRepository filterRepository;
  late OnlineCallRepository onlineCallRepository;
  late NetworkConnectivityInfo connectivityInfo;
  late CallStatusRepository callStatusRepository;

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

  AllocatedAccountsBloc(
      {AllocatedAccountsRepository? accountListingRepo,
      AllocatedAccountsFiltersRepository? filterRepositoryRepo,
      OnlineCallRepository? onlineCallRepo,
      CallStatusRepository? callStatusRepository,
      NetworkConnectivityInfo? connectivityInfo})
      : super(AllocatedAccountsWithFilterDataState(
            status: AllocatedAccountsStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    onlineCallRepository = onlineCallRepo ??
        OnlineCallRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            onlineCallApi: OnlineCallApi(CollectionNetworkClient().dio));
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    filterRepository = filterRepositoryRepo ??
        AllocatedAccountsFiltersRepositoryImpl(
            AllocatedAccountsFiltersDataSourceImpl(),
            AllocatedAccountsFiltersDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.callStatusRepository = callStatusRepository ??
        CallStatusRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            callStatusInfoApi: CallStatusApi(CollectionNetworkClient().dio));

    on<GetAllocatedAccountsEvent>(_onFetchAllocatedAccountsWithFilter);
    on<LoadMoreAllocatedAccountsEvent>(_onFetchLoadMoreAllocatedAccounts);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<OnSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
    on<UpdateSelectedCollectionChipEvent>(_onCollectionChipTapped);
    on<UpdateDataOnApplyFilterEvent>(_onApplyFilterDataUpdateEvent);
    on<FilterRefreshEvent>(_onFilterRefreshEvent);
    on<DecideOnlineCallEvent>(_selectContactsForCall);
    on<OnlineOfflineContactsCallEvent>(_selectOnlineOfflineCall);
    on<OnlineCallStatusEvent>(_onCallStatusMethod);
  }

  FutureOr<void> _selectOnlineOfflineCall(OnlineOfflineContactsCallEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    await _selectOnlineOfflineCallType(event.selectedContactNumber, emit);
  }

  FutureOr<void> _selectContactsForCall(DecideOnlineCallEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    bool hasMultipleContactNumbers =
        checkForNumberOfContacts(event.contactNumberEntity) > 1 ? true : false;
    if (checkForNumberOfContacts(event.contactNumberEntity) == 1) {
      var selectedValue;
      selectedValue = event.contactNumberEntity
          .firstWhere((element) => element.phoneNumber?.isNotEmpty == true)
          .phoneNumber;
      if (event.contactNumberEntity
          .any((element) => element.isContactNumberValid ?? false)) {
        contactNumberListEntity.clear();
        List<ContactNumberEntity> tempContactList = [];
        tempContactList.addAll(event.contactNumberEntity);
        tempContactList
            .retainWhere((element) => element.phoneNumber?.isNotEmpty ?? false);
        contactNumberListEntity.addAll(tempContactList);
        emit(state.copyWith(
            key: ValueKey(counter++),
            hpaNumber: event.hpaNumber,
            hasMultipleContactNumbers: hasMultipleContactNumbers,
            status: AllocatedAccountsStatus.contactListBottomSheet));
        return;
      }
      await _selectOnlineOfflineCallType(selectedValue, emit);
    } else if (checkForNumberOfContacts(event.contactNumberEntity) > 1) {
      contactNumberListEntity.clear();
      List<ContactNumberEntity> tempContactList = [];
      tempContactList.addAll(event.contactNumberEntity);
      tempContactList
          .retainWhere((element) => element.phoneNumber?.isNotEmpty ?? false);
      contactNumberListEntity.addAll(tempContactList);
      emit(state.copyWith(
          key: ValueKey(counter++),
          hpaNumber: event.hpaNumber,
          hasMultipleContactNumbers: hasMultipleContactNumbers,
          status: AllocatedAccountsStatus.contactListBottomSheet));
    } else {
      emit(state.copyWith(
          key: ValueKey(counter++),
          message: noContactDetailFound,
          hpaNumber: event.hpaNumber,
          status: AllocatedAccountsStatus.noDataFound));
    }
  }

  int checkForNumberOfContacts(List<ContactNumberEntity> contactNumberEntity) {
    int contactCount = 0;
    for (var list in contactNumberEntity) {
      if (list.phoneNumber?.isNotEmpty == true) {
        contactCount++;
      }
    }
    return contactCount;
  }

  FutureOr<void> _selectOnlineOfflineCallType(String contactNumber,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    var networkInfo = await getNetworkStatus();
    if (networkInfo == false) {
      var parsedUrl = Uri.parse(kPhoneCallAction + contactNumber);
      await launchUrl(parsedUrl);
    } else {
      if ((loggedInUserMobileNumber ?? "").isNotEmpty) {
        await _onlineCallClick(contactNumber, loggedInUserMobileNumber!, emit);
      } else {
        emit(state.copyWith(
            message: noAgentDetailFound,
            status: AllocatedAccountsStatus.noDataFound));
      }
    }
  }

  FutureOr<void> _onlineCallClick(String customerNumber, String agentNumber,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.callFunctionLoading));
    final result = await onlineCallRepository.requestOnlineCall(
        customerNumber: customerNumber, agentNumber: agentNumber);
    if (result is Success<CallStatusEntity>) {
      emit(state.copyWith(
          callId: result.data.callId,
          message: result.data.message ?? kCallPlaced,
          status: AllocatedAccountsStatus.callStarted));
      await getCallStatusApi(result.data.callId, emit);
    } else if (result is Fail) {
      emit(state.copyWith(
          message: kFailedText, status: AllocatedAccountsStatus.callFailure));
    }
  }

  FutureOr<void> _onCallStatusMethod(OnlineCallStatusEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    await getCallStatusApi(event.callerId, emit);
  }

  Future<void> getCallStatusApi(String? callerId,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    final Result<CallStatusEntity> result =
        await callStatusRepository.getCallStatus(callerId: callerId);
    if (result is Success<CallStatusEntity>) {
      if (result.data.status == AllocatedAccountsConstants.kCallStarted) {
        emit(state.copyWith(
            message: result.data.message,
            status: AllocatedAccountsStatus.callInProgress));
      } else if (result.data.status ==
          AllocatedAccountsConstants.kCallCompleted) {
        emit(state.copyWith(
            message: result.data.message,
            status: AllocatedAccountsStatus.callCompleted));
      }
    } else if (result is Fail) {
      emit(state.copyWith(
          message: kFailedText,
          status: AllocatedAccountsStatus.callStatusFailure));
    }
  }

  //Page Load first event
  FutureOr<void> _onFetchAllocatedAccountsWithFilter(
      GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    currentPage = 1;
    listAccounts.clear();

    if (filterMasterList.isEmpty) {
      List<CategoryEntity> filterList =
          await filterRepository.fetchFilterData();
      //TODO Check Success/Failure
      if (filterList.isNotEmpty) filterMasterList = filterList;
    }
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    if (event.hpaNumbers.isNotEmpty) {
      reqEntity.searchText = event.hpaNumbers.toUpperCase();
    }
    if (event.selectedFilter != null) {
      if (filterMasterList.isNotEmpty) {
        for (var fItem in filterMasterList) {
          for (var subItem in fItem.subCategories ?? []) {
            if (subItem.name == event.selectedFilter?.filterEnum?.name) {
              subItem.isApplied = true;
              subItem.isOptionSelected = true;
              fItem.filterSelectedCount++;
              if (fItem.type == kMapKeyCollectionStatus) {
                selectedCollectionStatusList.add(subItem);
              }
            }
          }
        }
      }
      reqEntity.filterSortAttributes = _getSelectedFilterData(filterMasterList);
    }
    await _fetchAllocatedAccounts(emit, reqEntity);

    if (event.selectedFilter != null) {
      if (event.selectedFilter?.show_in_filter_ui ?? false == false) {
        for (var fItem in filterMasterList) {
          for (var subItem in fItem.subCategories ?? []) {
            subItem.isApplied = false;
            subItem.isOptionSelected = false;
            fItem.filterSelectedCount = 0;
          }
        }
      }
    }

    _updateFilterAndAllocatedAccountsData(
        emit, AllocatedAccountsStatus.success);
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
      reqEntity.filterSortAttributes = _getSelectedFilterData(filterMasterList);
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
    await _fetchAllocatedAccounts(emit, reqEntity);
    _updateFilterAndAllocatedAccountsData(emit, AllocatedAccountsStatus.success,
        searchText: searchText!, isSearchEnabled: true);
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
    _updateMasterFilterListFromCollectionChips(selectedCollectionStatusList);

    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.filterSortAttributes = _getSelectedFilterData(filterMasterList);

    listAccounts.clear();
    currentPage = 1;
    await _fetchAllocatedAccounts(emit, reqEntity);
    //Emit state
    _updateFilterAndAllocatedAccountsData(
      emit,
      AllocatedAccountsStatus.success,
    );
  }

  // on apply filters
  FutureOr<void> _onApplyFilterDataUpdateEvent(
      UpdateDataOnApplyFilterEvent event,
      Emitter<AllocatedAccountsWithFilterDataState> emit) async {
    currentPage = 1;
    listAccounts.clear();
    emit(state.copyWith(status: AllocatedAccountsStatus.filterSearchLoading));
    List<CategoryEntity> filterList = event.filterData;
    if (filterList.isNotEmpty) {
      filterMasterList = filterList;
    }
    selectedCollectionStatusList.clear();
    _updateSelectedCollectionStatusListFromMasterFilterList();
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.filterSortAttributes = _getSelectedFilterData(filterList);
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

  //Private function
  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<AllocatedAccountsWithFilterDataState> emit,
      AllocatedAccountsStatus status,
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

  void _updateMasterFilterListFromCollectionChips(
      List<SubCategoryEntity> colStatusList) {
    if (filterMasterList.isNotEmpty) {
      for (var catFilter in filterMasterList) {
        if (catFilter.type == AllocatedAccountsConstants.CollectionStatusText) {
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
            .map((e) => _transformMap(category, e))
            .toList();
        if (subCategory?.isNotEmpty ?? false) {
          // (UDBTEY-7542) NPA by Definition (NBD) collection status it is not working so
          // comment out below line if any issue comes for filter and sort please
          // check for mentioned collection status
          // var options = Uri.encodeComponent(subCategory!.join(", "));
          selectedFilterData[category.type.toLowerCase()] =
              subCategory?.join(", ");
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
      if (currentPage == 1) listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      //TODO Handle exceptions
      //  handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }

  List<SubCategoryEntity> _getCollectionStatusFromMasterFilterList(
      List<CategoryEntity> filterMasterData) {
    List<SubCategoryEntity> collectionStatusMasterData = [];
    try {
      collectionStatusMasterData = filterMasterList
              .firstWhere((element) =>
                  element.type ==
                  AllocatedAccountsConstants.CollectionStatusText)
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
        subFilterList.add(SubCategoryEntity(
            name: element.name, isOptionSelected: false, isApplied: false));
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
        if (catFilter.type == AllocatedAccountsConstants.CollectionStatusText) {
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
    return connectivityInfo.isConnected();
  }
}

import "dart:async";
import "package:dls/widgets/filter/domain/category_entity.dart";
import "package:dls/widgets/filter/domain/search_filter_entity.dart";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "package:flutter/foundation.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../core/utils/user_session_info.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/data/datasource/remote/sme_allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/repositories/sme_allocated_accounts_repository.dart";

part "sme_allocated_accounts_event.dart";

part "sme_allocated_accounts_state.dart";

class SmeAllocatedAccountsBloc extends Bloc<SmeAllocatedAccountsEvent,
    SmeAllocatedAccountsWithSearchState> {
  late SmeAllocatedAccountsRepository smeAccountListingRepository;
  late NetworkConnectivityInfo connectivityInfo;

  int currentPage = 1;
  int counter = 0;
  int totalAllocatedAccounts = 0;
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity;
  bool isSearchEnabled = false;
  bool isSupervisor = false;
  String? searchText;
  List<ContactNumberEntity> contactNumberListEntity = [];
  String? repoStock;

  SmeAllocatedAccountsBloc({
    SmeAllocatedAccountsRepository? smeAccountListingRepo,
    // AccountDetailsRepository? accountDetailsRepository,
    NetworkConnectivityInfo? connectivityInfo,
  }) : super(SmeAllocatedAccountsWithSearchState(
            status: AllocatedAccountsStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    smeAccountListingRepository = smeAccountListingRepo ??
        SmeAllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            smeAllocatedAccountApi:
                SmeAllocatedAccountApi(CollectionNetworkClient().dio));
    on<GetAllocatedAccountsEvent>(_onFetchAllocatedAccountsWithFilter);
    on<LoadMoreAllocatedAccountsEvent>(_onFetchLoadMoreAllocatedAccounts);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<OnSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
  }

  //Page Load first event
  FutureOr<void> _onFetchAllocatedAccountsWithFilter(
      GetAllocatedAccountsEvent event,
      Emitter<SmeAllocatedAccountsWithSearchState> emit) async {
    emit(state.copyWith(status: AllocatedAccountsStatus.loading));
    currentPage = 1;
    listAccounts.clear();

    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    if (event.hpaNumbers.isNotEmpty) {
      reqEntity.searchText = event.hpaNumbers.toUpperCase();
    }

    await _fetchAllocatedAccounts(emit, reqEntity);

    _updateFilterAndAllocatedAccountsData(
        emit, AllocatedAccountsStatus.success);
  }

  //Load More records
  FutureOr<void> _onFetchLoadMoreAllocatedAccounts(
      LoadMoreAllocatedAccountsEvent event,
      Emitter<SmeAllocatedAccountsWithSearchState> emit) async {
    if (totalAllocatedAccounts != listAccounts.length) {
      emit(state.copyWith(
        loadMore: !state.loadMore,
      ));
      currentPage = currentPage + 1;
      AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
      await _fetchAllocatedAccounts(emit, reqEntity);

      _updateFilterAndAllocatedAccountsData(
          emit, AllocatedAccountsStatus.success);
    }
  }

  //Search Started
  FutureOr<void> _onTapSearchIcon(OnSearchWidgetTapEvent event,
      Emitter<SmeAllocatedAccountsWithSearchState> emit) async {
    isSearchEnabled = event.isSearchWidgetEnabled!;
    listAccounts.clear();
    emit(state.copyWith(
        isSearched: !state.isSearched,
        listAccounts: [],
        status: AllocatedAccountsStatus.searchStarted));
  }

  //ON Search
  FutureOr<void> _onFetchAllocatedAccountsOnSearch(OnSearchIconTapEvent event,
      Emitter<SmeAllocatedAccountsWithSearchState> emit) async {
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

  //Private function
  FutureOr<void> _updateFilterAndAllocatedAccountsData(
      Emitter<SmeAllocatedAccountsWithSearchState> emit,
      AllocatedAccountsStatus status,
      {bool isSearchEnabled = false,
      String searchText = "",
      String contactNumber = "",
      String message = ""}) async {
    emit(state.copyWith(
        listAccounts: listAccounts,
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
  FutureOr<void> _fetchAllocatedAccounts(
      Emitter<SmeAllocatedAccountsWithSearchState> emit,
      AllocatedAccountsReqEntity reqEntity,
      {bool isSearch = false}) async {
    reqEntity.pageNumber = currentPage;
    reqEntity.pageSize = AllocatedAccountsConstants.kPageSize;
    reqEntity.sapCode = UserSessionInfo().userInfoEntity.empCode;
    final Result<AllocatedAccountDataEntity> result =
        await smeAccountListingRepository.fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      totalAllocatedAccounts = result.data.totalCount ?? 0;
      if (currentPage == 1) listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      //TODO Handle exceptions
      //  handleAllocatedAccountsFailure(emit, result as Fail);
    }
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

  Future<bool> getNetworkStatus() async {
    return connectivityInfo.isInternetAvailable();
  }
}

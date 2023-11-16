import "dart:async";
import "package:equatable/equatable.dart";
import "package:bloc/bloc.dart";
import "../../allocated_accounts_constants.dart";
import "../../data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../data/datasource/remote/allocated_account_api.dart";
import "../../data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../domain/entities/allocated_account_entity.dart";
import "../../domain/entities/allocated_account_request_entity.dart";
import "../../domain/repositories/allocated_accounts_repository.dart";
import "../../../../network/network_client.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

part "allocated_accounts_event.dart";
part "allocated_accounts_state.dart";

class AllocatedAccountsBloc
    extends Bloc<AllocatedAccountsEvent, AllocatedAccountsState> {
  late AllocatedAccountsRepository accountListingRepository;

  int currentPage = 1;
  int totalAllocatedAccounts = 0;
  bool isApiCall = false;
  List<AllocatedAccountEntity> listAccounts = [];
  AllocatedAccountsReqEntity? accountsReqEntity ;
  bool isSearchEnabled = false;
  String? searchText;

  AllocatedAccountsBloc([AllocatedAccountsRepository? accountListingRepo])
      : super(AllocatedAccountsInitialState()) {
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi: AllocatedAccountApi(CollectionNetworkClient().dio));
    on<GetAllocatedAccountsEvent>(_fetchAccountListing);
    on<ResetAllocatedAccountListEvent>(_resetAccountListing);
    on<OnSearchWidgetTapEvent>(_onTapSearchIcon);
    on<OnSearchIconTapEvent>(_fetchAccountListingOnSearch);
  }

  FutureOr<void> _resetAccountListing(ResetAllocatedAccountListEvent event,
      Emitter<AllocatedAccountsState> emit) async {
    resetAllocatedAccountList();
  }

  FutureOr<void> _onTapSearchIcon(OnSearchWidgetTapEvent event,
      Emitter<AllocatedAccountsState> emit) async {
    isSearchEnabled = event.isSearchWidgetEnabled!;
    if (event.isSearchWidgetEnabled!) {
      emit(SearchTapState());
    } else {
      final Result<AllocatedAccountDataEntity> result =
          await accountListingRepository
              .fetchAllocatedAccounts(accountsReqEntity);
      if (result is Success<AllocatedAccountDataEntity>) {
        listAccounts.clear();
        handleAllocatedAccountsSuccess(emit, result.data);
      } else if (result is Fail) {
        handleAllocatedAccountsFailure(emit, result as Fail);
      }
    }
  }

  bool shouldMakeAPICall() {
    return currentPage == 1 || listAccounts.length < totalAllocatedAccounts;
  }

  FutureOr<void> _fetchAccountListingOnSearch(
      OnSearchIconTapEvent event, Emitter<AllocatedAccountsState> emit) async {
    searchText = event.searchText?.toUpperCase();
    AllocatedAccountsReqEntity accountsReqEntity = AllocatedAccountsReqEntity(
        pageNumber: currentPage, pageSize: 10, searchText: searchText);
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository
            .fetchAllocatedAccounts(accountsReqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      listAccounts.clear();
      emit(const AllocatedAccountsInitialState());
      handleAllocatedAccountsSuccess(emit, result.data);
    } else if (result is Fail) {
      handleAllocatedAccountsFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _fetchAccountListing(GetAllocatedAccountsEvent event,
      Emitter<AllocatedAccountsState> emit) async {
    bool isInitial = currentPage == 1;
    int currPage = currentPage == 1? 0:currentPage;
    //TODO: Not call the api again if it is already calling
    if (isApiCall) {
      return;
    }

    if (shouldMakeAPICall()) {
      isApiCall = true;
      isInitial
          ? emit(AllocatedAccountsInitialState(isSearched: isSearchEnabled))
          : emit(AllocatedAccountsLoadedState(
              isSearched: isSearchEnabled,
              listAccounts: listAccounts,
              loadMore: true,
              totalAllocatedAccounts: totalAllocatedAccounts));
      accountsReqEntity = accountsReqEntity ??
          (event.accountListingReqModel ?? AllocatedAccountsReqEntity());
      accountsReqEntity?.pageNumber = currPage;//TODO FIX to currentPage ONCE API Team fix
      accountsReqEntity?.pageSize = AllocatedAccountsConstants.kPageSize;
      accountsReqEntity?.searchText = searchText;

      final Result<AllocatedAccountDataEntity> result =
          await accountListingRepository
              .fetchAllocatedAccounts(accountsReqEntity);
      if (result is Success<AllocatedAccountDataEntity>) {
        handleAllocatedAccountsSuccess(emit, result.data);
      } else if (result is Fail) {
        handleAllocatedAccountsFailure(emit, result as Fail);
      }
    }
  }

  void handleAllocatedAccountsSuccess(Emitter<AllocatedAccountsState> emit,
      AllocatedAccountDataEntity accounts) {
    isApiCall = false;
    totalAllocatedAccounts = accounts.totalCount ?? 0;
    if (accounts.allocatedAccounts.isEmpty) {
      emit(AllocatedAccountsLoadedState(
          isSearched: isSearchEnabled,
          listAccounts: listAccounts,
          loadMore: false,
          totalAllocatedAccounts: totalAllocatedAccounts));
    } else {
      currentPage++;
      listAccounts.addAll(accounts.allocatedAccounts);
      emit(AllocatedAccountsLoadedState(
          isSearched: isSearchEnabled,
          listAccounts: listAccounts,
          loadMore: false,
          totalAllocatedAccounts: totalAllocatedAccounts));
    }
  }

  void handleAllocatedAccountsFailure(
      Emitter<AllocatedAccountsState> emit, Fail failure) {
    isApiCall = false;
    emit(AllocatedAccountsErrorState(
      failure.errorMessage ?? "",
      isSearched: isSearchEnabled,
    ));
  }

  void resetAllocatedAccountList() {
    listAccounts = [];
    currentPage = 1;
    totalAllocatedAccounts = 0;
    isApiCall = false;
    accountsReqEntity = null;
  }
}

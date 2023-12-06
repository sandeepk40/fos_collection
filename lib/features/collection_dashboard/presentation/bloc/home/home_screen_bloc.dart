import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../../allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "../../../../allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../allocated_accounts/domain/entities/allocated_account_entity.dart";
import "../../../../allocated_accounts/domain/entities/allocated_account_request_entity.dart";
import "../../../../allocated_accounts/domain/repositories/allocated_accounts_repository.dart";
import "../../../../record_ptp/domain/repositories/record_ptp_repository.dart";
import "../../../data/datasource/remote/landing_collections_api.dart";
import "../../../data/repository_impl/landing_collections_repository_impl.dart";
import "../../../domain/entities/home_screen_entity.dart";
import "../../../domain/entities/landing_collections_entity.dart";
import "../../../domain/repository/landing_collections_repository.dart";

part "home_screen_event.dart";
part "home_screen_state.dart";

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenCompletedState> {
  late LandingCollectionRepository landingCollectionRepository;
  late AllocatedAccountsRepository accountListingRepository;
  HomeScreenEntity? homeScreenEntity = HomeScreenEntity();
  NetworkConnectivityInfo networkConnectivityInfo = NetworkConnectivityInfo();
  LandingCollectionsEntity? landingCollectionsEntity =
      LandingCollectionsEntity();
  List<AllocatedAccountEntity> listAccounts = [];

  HomeScreenBloc(
      {LandingCollectionRepository? landingCollectionRepository,
      AllocatedAccountsRepository? accountListingRepo})
      : super(HomeScreenCompletedState(status: HomeScreenStatus.initial)) {
    this.landingCollectionRepository = landingCollectionRepository ??
        LandingCollectionsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            landingCollectionsApi:
                LandingCollectionsApi(CollectionNetworkClient().dio),
            accountDetailsApi:
                AccountDetailsApi(CollectionNetworkClient().dio));
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));

    on<GetLandingCollectionsEvent>(_getLandingCollectionsData);
    on<HomeSearchIconTapEvent>(_homeScreenSearchIconTap);
    on<SearchScreenSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
  }

  FutureOr<void> _onFetchAllocatedAccountsOnSearch(
      SearchScreenSearchIconTapEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    String? searchText = event.searchText?.toUpperCase();
    emit(state.copyWith(status: HomeScreenStatus.searchLoading));
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.searchText = event.searchText?.toUpperCase();
    listAccounts.clear();
    await _fetchAllocatedAccounts(emit, reqEntity);
    _updateHomeScreenData(emit, HomeScreenStatus.success,
        searchText: searchText!, isSearchEnabled: true);
  }

  //Search Started
  FutureOr<void> _homeScreenSearchIconTap(HomeSearchIconTapEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    emit(state.copyWith(status: HomeScreenStatus.initial));
  }

  //Search API Calls
  FutureOr<void> _fetchAllocatedAccounts(Emitter<HomeScreenCompletedState> emit,
      AllocatedAccountsReqEntity reqEntity) async {
    final Result<AllocatedAccountDataEntity> result =
        await accountListingRepository.fetchAllocatedAccounts(reqEntity);
    if (result is Success<AllocatedAccountDataEntity>) {
      listAccounts.clear();
      listAccounts.addAll(result.data.allocatedAccounts);
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  FutureOr<void> _getLandingCollectionsData(GetLandingCollectionsEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    emit(state.copyWith(status: HomeScreenStatus.loading));
    final Result<LandingCollectionsEntity> result =
        await landingCollectionRepository.fetchLandingCollectionsData();
    if (result is Success<LandingCollectionsEntity>) {
      landingCollectionsEntity = result.data;
      _updateHomeScreenData(emit, HomeScreenStatus.success,
          collectionsEntity: landingCollectionsEntity);
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }

  void handleFailure(Emitter<HomeScreenCompletedState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: HomeScreenStatus.failure));
  }

  //Private function
  Future<void> _updateHomeScreenData(
      Emitter<HomeScreenCompletedState> emit, HomeScreenStatus status,
      {bool isSearchEnabled = false,
      String searchText = "",
      LandingCollectionsEntity? collectionsEntity}) async {
    emit(state.copyWith(
        listAccounts: listAccounts,
        isSearched: isSearchEnabled,
        status: status,
        collectionsEntity: collectionsEntity,
        searchText: searchText));
  }
}

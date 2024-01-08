import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/user/data/datasource/remote/user_info_api.dart";
import "../../../../common/user/data/repository_impl/user_info_data_db_source_impl.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../../domain/entities/home_screen_entity.dart";

part "home_screen_event.dart";
part "home_screen_state.dart";

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenCompletedState> {
  late UserInfoRepository userInfoRepository;
  late AllocatedAccountsRepository accountListingRepository;
  HomeScreenEntity? homeScreenEntity = HomeScreenEntity();
  NetworkConnectivityInfo networkConnectivityInfo = NetworkConnectivityInfo();
  UserInfoEntity? userInfoEntity = UserInfoEntity();
  List<AllocatedAccountEntity> listAccounts = [];

  HomeScreenBloc(
      {UserInfoRepository? userInfoRepository,
      AllocatedAccountsRepository? accountListingRepo})
      : super(HomeScreenCompletedState(status: HomeScreenStatus.initial)) {
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            networkInfo: NetworkConnectivityInfo(),
            userInfoDataDBSource: UserInfoDataDBSourceImpl(),
            userInfoApi: UserInfoApi(CollectionNetworkClient().dio));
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
    reqEntity.globalSearch = true;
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
    final Result<UserInfoEntity> result =
        await userInfoRepository.fetchUserInfoData();
    if (result is Success<UserInfoEntity>) {
      userInfoEntity = result.data;
      _updateHomeScreenData(emit, HomeScreenStatus.success,
          userInfoEntity: userInfoEntity);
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
      UserInfoEntity? userInfoEntity}) async {
    //TODO - moved to Singleton class
    loggedInUserMobileNumber = userInfoEntity?.userDataEntity?.mobileNo;
    loggedInUserEmail = userInfoEntity?.userDataEntity?.mailId;
    emit(state.copyWith(
        listAccounts: listAccounts,
        isSearched: isSearchEnabled,
        status: status,
        userInfoEntity: userInfoEntity,
        searchText: searchText));
  }
}

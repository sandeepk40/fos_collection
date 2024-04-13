import "dart:async";

import "package:bloc/bloc.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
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
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../../notifications/data/repository_impl/notifications_repository_impl.dart";
import "../../../../notifications/domain/entities/notification_entity.dart";
import "../../../../notifications/domain/repositories/notifications_repository.dart";
import "../../../domain/entities/home_screen_entity.dart";

part "home_screen_event.dart";

part "home_screen_state.dart";

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenCompletedState> {
  late UserInfoRepository userInfoRepository;
  late AllocatedAccountsRepository accountListingRepository;
  late NotificationsRepository notificationsRepository;
  HomeScreenEntity? homeScreenEntity = HomeScreenEntity();
  late NetworkConnectivityInfo networkConnectivityInfo;
  List<AllocatedAccountEntity> listAccounts = [];
  int stateCounter = 0;

  HomeScreenBloc(
      {UserInfoRepository? userInfoRepository,
      AllocatedAccountsRepository? accountListingRepo,
      NotificationsRepository? notificationsRepo,
      NetworkConnectivityInfo? networkConnectivityInfo})
      : super(HomeScreenCompletedState(status: HomeScreenStatus.initial)) {
    this.networkConnectivityInfo =
        networkConnectivityInfo ?? NetworkConnectivityInfo();
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    accountListingRepository = accountListingRepo ??
        AllocatedAccountsRepositoryImpl(
            networkInfo: this.networkConnectivityInfo,
            accountListingDbDataSource: AllocatedAccountsDbDataSourceImpl(),
            allocatedAccountApi:
                AllocatedAccountApi(CollectionNetworkClient().dio));
    notificationsRepository = notificationsRepo ??
        NotificationsRepositoryImpl(
            notificationsDbDataSource: NotificationsDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));

    on<GetLandingCollectionsEvent>(_getUserInfo);
    on<HomeSearchIconTapEvent>(_homeScreenSearchIconTap);
    on<SearchScreenSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
    on<UpdateNotificationCountEvent>(_updateNotificationCount);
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
    await _updateHomeScreenData(emit, HomeScreenStatus.success,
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

  FutureOr<void> _getUserInfo(GetLandingCollectionsEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    emit(state.copyWith(status: HomeScreenStatus.loading));
    final userInfoEntity = await userInfoRepository.getUserInfo();
    if (userInfoEntity.branchCode != null &&
        (userInfoEntity.branchCode?.isNotEmpty ?? false) &&
        userInfoEntity.mobileNo != null &&
        (userInfoEntity.mobileNo?.isNotEmpty ?? false)) {
      await _updateHomeScreenData(emit, HomeScreenStatus.success,
          userInfoEntity: userInfoEntity);
    } else {
      final Result<UserInfoEntity> result =
          await userInfoRepository.fetchUserInfoData();
      if (result is Success<UserInfoEntity>) {
        UserInfoEntity entity = result.data;
        await _updateHomeScreenData(emit, HomeScreenStatus.success,
            userInfoEntity: entity);
      } else if (result is Fail) {
        handleFailure(emit, result as Fail);
      }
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
    bool isNetworkStatus = await _getNetworkStatus();
    //Check if user info entity is null then call local db
    if (userInfoEntity == null) {
      userInfoEntity = await userInfoRepository.getUserInfo();
    }
    //TODO - Remove loggedInUserMobileNumber, loggedInUserEmail variable and directly use from realm table user info
    loggedInUserMobileNumber = userInfoEntity?.mobileNo;
    loggedInUserEmail = userInfoEntity?.emailId;
    int? unReadNotificationCount =
        await notificationsRepository.getUnReadNotificationCount();
    emit(state.copyWith(
        listAccounts: listAccounts,
        isSearched: isSearchEnabled,
        status: status,
        notificationCount: unReadNotificationCount,
        isNetworkStatus: isNetworkStatus,
        userInfoEntity: userInfoEntity,
        searchText: searchText,
        stateCounter: uniqueStateCounter()));
  }

  FutureOr<void> _updateNotificationCount(UpdateNotificationCountEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    await notificationsRepository.fetchStoredUserNotification();
    await _updateHomeScreenData(emit, HomeScreenStatus.updateNotificationCount);
  }

  Future<bool> _getNetworkStatus() async {
    return networkConnectivityInfo.isConnected();
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }
}

import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:url_launcher/url_launcher.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../../notifications/data/repository_impl/notifications_repository_impl.dart";
import "../../../../notifications/domain/repositories/notifications_repository.dart";
import "../../../data/dashboard_repository.dart";
import "../../../domain/entities/home_screen_entity.dart";
import "../../../domain/repository/dashboard_repository.dart";

part "home_screen_event.dart";

part "home_screen_state.dart";

class HomeScreenBloc extends Bloc<HomeScreenEvent, HomeScreenCompletedState> {
  late UserInfoRepository userInfoRepository;
  late AllocatedAccountsRepository accountListingRepository;
  late NotificationsRepository notificationsRepository;
  late NetworkConnectivityInfo networkConnectivityInfo;
  List<AllocatedAccountEntity> listAccounts = [];
  late DashboardRepository dashboardRepository;
  late URLLauncherHelper urlLauncherHelper;

  HomeScreenBloc(
      {UserInfoRepository? userInfoRepository,
      AllocatedAccountsRepository? accountListingRepo,
      NotificationsRepository? notificationsRepo,
      NetworkConnectivityInfo? networkConnectivityInfo,
      DashboardRepository? dashboardRepository,
      URLLauncherHelper? urlLauncherHelper})
      : super(HomeScreenCompletedState(status: HomeScreenStatus.initial)) {
    this.urlLauncherHelper = urlLauncherHelper ?? URLLauncherHelper();
    this.networkConnectivityInfo =
        networkConnectivityInfo ?? NetworkConnectivityInfo();
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userInfoDataDBSource:
                UserInfoDataDBSourceImpl(buildNumber: databaseSchemaVersion));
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
    this.dashboardRepository = dashboardRepository ??
        DashboardRepositoryImpl(
          networkInfo: this.networkConnectivityInfo,
        );
    on<GetLandingCollectionsEvent>(_getUserInfo);
    on<HomeSearchIconTapEvent>(_homeScreenSearchIconTap);
    on<SearchScreenSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
    on<XOXOUrlLaunchTapEvent>(_launchXOXOUrl);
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
    late UserInfoEntity userInfoEntity;
    emit(state.copyWith(status: HomeScreenStatus.loading, isNetworkStatus: await _getNetworkStatus()));
    userInfoEntity = await userInfoRepository.getUserInfo();
    if (userInfoEntity.name != null &&
        (userInfoEntity.name?.isNotEmpty ?? false) &&
        userInfoEntity.branchCode != null &&
        (userInfoEntity.branchCode?.isNotEmpty ?? false) &&
        userInfoEntity.mobileNo != null &&
        (userInfoEntity.mobileNo?.isNotEmpty ?? false)) {
      await _updateHomeScreenData(emit, HomeScreenStatus.success,
          userInfoEntity: userInfoEntity);
    } else {
      final Result<UserInfoEntity> result =
          await userInfoRepository.fetchUserInfoData();
      if (result is Success<UserInfoEntity>) {
        userInfoEntity = result.data;
        await _updateHomeScreenData(emit, HomeScreenStatus.success,
            userInfoEntity: userInfoEntity);
      } else if (result is Fail) {
        handleFailure(emit, result as Fail);
      }
    }

    if (userInfoEntity.userType != null) {
      final Result<HomeScreenEntity> resultHomeScreenData =
          await dashboardRepository.fetchDashboardDetails(
              userInfoEntity.userType!, userInfoEntity.empCode ?? "");
      if (resultHomeScreenData is Success<HomeScreenEntity>) {
        var homeScreenEntity = resultHomeScreenData.data;
        await _updateHomeScreenData(emit, HomeScreenStatus.success,
            homeScreenEntity: homeScreenEntity);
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
      UserInfoEntity? userInfoEntity,
      HomeScreenEntity? homeScreenEntity}) async {
    bool isNetworkStatus = await _getNetworkStatus();
    //TODO - moved to Singleton class
    loggedInUserMobileNumber = userInfoEntity?.mobileNo;
    loggedInUserEmail = userInfoEntity?.emailId;
    int notificationCount =
        await notificationsRepository.getUnReadNotificationCount() ?? 0;
    emit(state.copyWith(
        homeScreenEntity: homeScreenEntity,
        listAccounts: listAccounts,
        isSearched: isSearchEnabled,
        status: status,
        notificationCount: notificationCount,
        isNetworkStatus: isNetworkStatus,
        userInfoEntity: userInfoEntity,
        searchText: searchText));
  }

  Future<bool> _getNetworkStatus() async {
    return networkConnectivityInfo.isConnected();
  }

  FutureOr<void> _launchXOXOUrl(XOXOUrlLaunchTapEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    var parsedUrl = Uri.parse(event.url.toString());
    if (await urlLauncherHelper.canLaunchUri(parsedUrl)) {
      await urlLauncherHelper.launchUri(parsedUrl,
          mode: LaunchMode.externalApplication);
    } else {
      emit(state.copyWith(
          errorMessage: "", status: HomeScreenStatus.urlRedirectFailure));
    }
  }
}

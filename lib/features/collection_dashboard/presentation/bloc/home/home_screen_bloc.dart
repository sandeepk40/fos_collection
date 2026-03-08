import "dart:async";
import "dart:io";

import "package:bloc/bloc.dart";

import "package:database/user/user_account_database_connector_impl.dart";
import "package:equatable/equatable.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/cupertino.dart";
import "package:meta/meta.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/assets/local_storage_constants.dart";
import "package:storage/storage_manager.dart";
import "package:url_launcher/url_launcher.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/collection_dashboard_data_sync_info.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/account/data/datasource/remote/allocated_account_api.dart";
import "../../../../common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/allocated_account_request_entity.dart";
import "../../../../common/account/domain/repositories/allocated_accounts_repository.dart";
import "../../../../common/collection_summary/data/repo_impl/collection_summary_repo_impl.dart";
import "../../../../common/collection_summary/domain/repo/collection_summary_repo.dart";
import "../../../../common/collection_summary/domain/sync_status.dart";
import "../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../../notifications/data/repository_impl/notifications_repository_impl.dart";
import "../../../../notifications/domain/repositories/notifications_repository.dart";
import "../../../data/dashboard_repository.dart";
import "../../../domain/entities/home_screen_entity.dart";
import "../../../domain/repository/dashboard_repository.dart";
import "../collection_dashboard_bloc.dart";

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
  int stateCounter = 0;
  late CollectionSummaryRepo collectionSummaryRepo;
  late RemoteConfigRepository remoteConfigRepository;
  CollectionDashboardStatus? dashboardStatus;
  late Storage localStorage;

  HomeScreenBloc(
      {UserInfoRepository? userInfoRepository,
      AllocatedAccountsRepository? accountListingRepo,
      NotificationsRepository? notificationsRepo,
      NetworkConnectivityInfo? networkConnectivityInfo,
      DashboardRepository? dashboardRepository,
      URLLauncherHelper? urlLauncherHelper,
      CollectionSummaryRepo? collectionSummaryRepo,
      RemoteConfigRepository? remoteConfigRepository,
      Storage? localStorage})
      : super(HomeScreenCompletedState(status: HomeScreenStatus.initial)) {
    this.localStorage = localStorage ?? Storage.localManager;
    this.urlLauncherHelper = urlLauncherHelper ?? URLLauncherHelper();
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
    this.dashboardRepository = dashboardRepository ??
        DashboardRepositoryImpl(
          networkInfo: this.networkConnectivityInfo,
        );
    this.collectionSummaryRepo = collectionSummaryRepo ??
        CollectionSummaryRepoImpl(networkInfo: NetworkConnectivityInfo());
    this.remoteConfigRepository =
        remoteConfigRepository ?? RemoteConfigRepositoryImpl();

    on<GetLandingCollectionsEvent>(_getUserInfo);
    on<HomeSearchIconTapEvent>(_homeScreenSearchIconTap);
    on<SearchScreenSearchIconTapEvent>(_onFetchAllocatedAccountsOnSearch);
    on<UpdateNotificationCountEvent>(_updateNotificationCount);
    on<XOXOUrlLaunchTapEvent>(_launchXOXOUrl);
    on<CollectionsRefreshEvent>(_eventRefreshCollectionsSummary);
    on<FetchDashboardDetails>(_eventFetchDashboardDetails);
    on<CollectionInboundSyncStatusEvent>(_collectionInboundSyncStatus);
    on<CollectionsRefreshStatusEvent>(_collectionRefreshStatus);
    on<CheckForBroadCast>(_checkBroadCastDialog);
    on<SetBroadCastSeenEvent>(_setBroadCastHasSeen);
    on<FetchUserAccessDBEvent>(_fetchUserAccessDB);
  }

  FutureOr<void> _checkBroadCastDialog(
      CheckForBroadCast event, Emitter<HomeScreenCompletedState> emit) async {
    await remoteConfigRepository.storeRemoteConfigData();
    final int? localVersion =
        await localStorage.getItem(key: LocalStorageConstants.broadCastVersion);

    final int broadCastVersion =
        (await remoteConfigRepository.getRemoteConfigData()).broadCastVersion ??
            0;

    final bool enableBroadCastWidget =
        (await remoteConfigRepository.getRemoteConfigData())
                .isBroadCastEnable ??
            false;
    final String broadCastMessage =
        (await remoteConfigRepository.getRemoteConfigData()).broadCastMessage ??
            "";

    emit(state.copyWith(
      isBroadCastEnabled: enableBroadCastWidget,
      broadCastMessage: broadCastMessage,
      isBroadCastHasSeen: broadCastVersion == localVersion,
    ));
  }

  FutureOr<void> _setBroadCastHasSeen(SetBroadCastSeenEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    final int broadCastVersion =
        (await remoteConfigRepository.getRemoteConfigData()).broadCastVersion ??
            0;
    await localStorage.setItem(
        key: LocalStorageConstants.broadCastVersion, value: broadCastVersion);
    emit(state.copyWith(
      isBroadCastHasSeen: true,
    ));
  }

  FutureOr<void> _onFetchAllocatedAccountsOnSearch(
      SearchScreenSearchIconTapEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    String? searchText = event.searchText?.toUpperCase();
    emit(state.copyWith(status: HomeScreenStatus.searchLoading));
    AllocatedAccountsReqEntity reqEntity = AllocatedAccountsReqEntity();
    reqEntity.searchText = event.searchText?.toUpperCase();
    reqEntity.globalSearch = checkUserLimitedAccess();
    listAccounts.clear();
    await _fetchAllocatedAccounts(emit, reqEntity);
    await _updateHomeScreenData(emit, HomeScreenStatus.success,
        searchText: searchText!, isSearchEnabled: true);
  }

  bool checkUserLimitedAccess() {
    if (UserSessionInfo().userInfoEntity.isUserHasLimitedAccess) {
      return false;
    }
    return true;
  }

  //Search Started
  FutureOr<void> _homeScreenSearchIconTap(HomeSearchIconTapEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    emit(state.copyWith(status: HomeScreenStatus.initial));
  }

  // Check data refresh status
  FutureOr<void> _collectionRefreshStatus(CollectionsRefreshStatusEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    await fetchDashboardDetails(
      userInfoEntity: UserSessionInfo().userInfoEntity,
      emit: emit,
      isRefreshStarted: true,
    );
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
    bool enableDaemonApp =
        (await remoteConfigRepository.getRemoteConfigData()).enableDaemonApp ??
            false;
    int demonAppVersion =
        (await remoteConfigRepository.getRemoteConfigData()).demonAppVersion ??
            0;
    late UserInfoEntity userInfoEntity;
    bool networkStatus = await _getNetworkStatus();
    emit(state.copyWith(
        status: HomeScreenStatus.loading,
        isNetworkStatus: networkStatus,
        stateCounter: uniqueStateCounter()));
    UserSessionInfo().userInfoEntity = await userInfoRepository.getUserInfo();
    userInfoEntity = UserSessionInfo().userInfoEntity;
    FirebaseCrashlytics.instance.log(
        "Home Screen Bloc User Info Local DB data ${_getUserDetailsForLogs(UserSessionInfo().userInfoEntity)}: ${CommonUtils.getEmpCodeLastFourCharacters()}");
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
        UserSessionInfo().userInfoEntity = result.data;
        userInfoEntity = UserSessionInfo().userInfoEntity;
        FirebaseCrashlytics.instance.log(
            "Home Screen Bloc User Info session data ${_getUserDetailsForLogs(UserSessionInfo().userInfoEntity)}: ${CommonUtils.getEmpCodeLastFourCharacters()} API Response${_getUserDetailsForLogs(result.data)}");
        await _updateHomeScreenData(emit, HomeScreenStatus.success,
            userInfoEntity: userInfoEntity);
      } else if (result is Fail) {
        handleFailure(emit, result as Fail);
      }
    }
    await fetchDashboardDetails(
      userInfoEntity: userInfoEntity,
      emit: emit,
    );
    if (enableDaemonApp && Platform.isAndroid) {
      emit(state.copyWith(
          showLoader: false,
          showWidgetLoader: false,
          enableDaemonApp: enableDaemonApp,
          status: HomeScreenStatus.enabledDaemonApp,
          stateCounter: uniqueStateCounter(),
          demonAppVersion: demonAppVersion));
    }
  }

  FutureOr<void> _collectionInboundSyncStatus(
      CollectionInboundSyncStatusEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    dashboardStatus = event.status;
    loadingStatusHandling(emit);
  }

  String _getUserDetailsForLogs(UserInfoEntity userInfoEntity) {
    return "${userInfoEntity.branchCode} ${userInfoEntity.mobileNo} ${userInfoEntity.emailId}";
  }

  void loadingStatusHandling(Emitter<HomeScreenCompletedState> emit) {
    dashboardStatus = dashboardStatus ?? CollectionDashboardStatus.loaded;
    if (dashboardStatus != CollectionDashboardStatus.loaded) {
      if (state.showLoader != true) {
        emit(state.copyWith(
            showLoader: true,
            showWidgetLoader: false,
            stateCounter: uniqueStateCounter()));
      }
    } else if (state.status != HomeScreenStatus.landingPageDataLoaded) {
      if (state.showWidgetLoader != true) {
        emit(state.copyWith(
            showWidgetLoader: true,
            showLoader: false,
            stateCounter: uniqueStateCounter()));
      }
    } else {
      emit(state.copyWith(
          showWidgetLoader: false,
          showLoader: false,
          stateCounter: uniqueStateCounter()));
    }
  }

  Future<void> _eventFetchDashboardDetails(FetchDashboardDetails event,
      Emitter<HomeScreenCompletedState> emit) async {
    await fetchDashboardDetails(
      emit: emit,
      userInfoEntity: event.userInfoEntity,
    );
  }

  Future fetchDashboardDetails(
      {required UserInfoEntity? userInfoEntity,
      required Emitter<HomeScreenCompletedState> emit,
      bool isRefreshStarted = false}) async {
    HomeScreenEntity? homeScreenEntity;
    if (userInfoEntity != null &&
        userInfoEntity.userType != null &&
        userInfoEntity.userAccessType != null) {
      final Result<HomeScreenEntity> resultHomeScreenData =
          await dashboardRepository.fetchDashboardDetails(
        userType: userInfoEntity.userType!,
        empId: userInfoEntity.empCode ?? "",
        userAccessType: userInfoEntity.userAccessType!,
        isSuperVisor: userInfoEntity.isSupervisor(),
      );
      if (resultHomeScreenData is Success<HomeScreenEntity>) {
        homeScreenEntity = resultHomeScreenData.data;
      }
    }
    if (isRefreshStarted) {
      if (homeScreenEntity?.syncStatus == SyncStatus.Success) {
        CollectionDashboardDataSyncInfo().resetDataRefresh();
        await _updateHomeScreenData(
            emit, HomeScreenStatus.landingPageDataLoaded,
            homeScreenEntity: homeScreenEntity, userInfoEntity: userInfoEntity);
      }
    } else {
      await _updateHomeScreenData(emit, HomeScreenStatus.landingPageDataLoaded,
          homeScreenEntity: homeScreenEntity, userInfoEntity: userInfoEntity);
    }
    loadingStatusHandling(emit);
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
      HomeScreenEntity? homeScreenEntity,
      bool? showLoader}) async {
    bool isNetworkStatus = await _getNetworkStatus();
    //Check if user info entity is null then call local db
    if (userInfoEntity == null) {
      // userInfoEntity = UserSessionInfo().userInfoEntity;
    }

    int? unReadNotificationCount =
        await notificationsRepository.getUnReadNotificationCount();
    emit(state.copyWith(
        showLoader: showLoader,
        homeScreenEntity: homeScreenEntity,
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
    return networkConnectivityInfo.isInternetAvailable();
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

  Future<void> _eventRefreshCollectionsSummary(CollectionsRefreshEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    emit(state.copyWith(
        homeScreenEntity:
            state.homeScreenEntity?.copyWith(status: SyncStatus.inProgress)));
    final Result<bool> result = await collectionSummaryRepo.refreshTeamsData();
    if (result is Success<bool>) {
      if (!result.data) {
        emit(state.copyWith(
            homeScreenEntity:
                state.homeScreenEntity?.copyWith(status: SyncStatus.failed)));
      }
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
      emit(state.copyWith(
          homeScreenEntity:
              state.homeScreenEntity?.copyWith(status: SyncStatus.failed)));
    }
  }

  int uniqueStateCounter() {
    stateCounter = stateCounter + 1;
    return stateCounter;
  }

  Future<void> _fetchUserAccessDB(FetchUserAccessDBEvent event,
      Emitter<HomeScreenCompletedState> emit) async {
    await userInfoRepository.fetchUserLmsFinnoneAccess();
    return;
  }
}

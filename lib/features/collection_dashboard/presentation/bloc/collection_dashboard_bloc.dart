import "dart:async";
import "dart:io";

import "package:clock/clock.dart";

import "package:database/user/user_account_database_connector_impl.dart";

import "package:equatable/equatable.dart";
import "package:external_app_launcher/external_app_launcher.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/assets/local_storage_constants.dart";
import "package:storage/storage_manager.dart";
import "package:database/collection/upload_debug/upload_debug_db_datasource.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/user_session_info.dart";
import "../../../../core/utils/worker.dart";
import "../../../claims/add_claims/data/model/submit_claims_request_model.dart";
import "../../../claims/add_claims/data/model/submit_claims_response_model.dart";
import "../../../claims/add_claims/data/repository_impl/add_claims_repository_impl.dart";
import "../../../claims/add_claims/domain/repositories/add_claims_repository.dart";
import "../../../common/master_config.dart";
import "../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../common/user/user_info_imports.dart";
import "../../../data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";
import "../../../data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "../../../data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "../../../notifications/data/repository_impl/notifications_repository_impl.dart";
import "../../../notifications/domain/repositories/notifications_repository.dart";
import "../../../common/services/data/datasource/common_service_api.dart";
import "../../../common/services/data/respository_impl/common_service_repository_impl.dart";
import "../../../common/services/domain/repository/common_service_repository.dart";
import "../../../quick_links/presentation/constants/quick_links_contants.dart";

part "collection_dashboard_event.dart";

part "collection_dashboard_state.dart";

class CollectionDashboardBloc
    extends Bloc<CollectionDashboardEvent, CollectionDashboardDataState>
    implements IsolateOutboundSyncManagerDelegate {
  late AllocatedAccountSyncManager accountSyncManager;
  late NetworkConnectivityInfo connectivityInfo;
  late PTPMOMMasterDataRepository ptpmomMasterDataRepository;
  late NotificationsRepository notificationsRepository;
  late CommonServiceRepository commonServiceRepository;
  late IsolateOutboundSyncManager isolateOutboundSyncManager;
  late ConfigMasterDataRepository configMasterDataRepository;
  late Storage localStorage;
  late UserInfoRepository userInfoRepository;
  late RemoteConfigRepository remoteConfigRepository;
  late AddClaimsRepository addClaimsRepository;
  URLLauncherHelper _urlLauncherHelper;

  CollectionDashboardBloc(
      {required URLLauncherHelper urlLauncherHelper,
        NetworkConnectivityInfo? connectivityInfo,
      AllocatedAccountSyncManager? accountSyncManager,
      PTPMOMMasterDataRepository? ptpmomMasterDataRepository,
      NotificationsRepository? notificationsRepository,
      CommonServiceRepository? commonServiceRepository,
      IsolateOutboundSyncManager? isolateOutboundSyncManager,
      ConfigMasterDataRepository? configMasterDataRepository,
      UserInfoRepository? userInfoRepository,
      RemoteConfigRepository? remoteConfigRepository,
      AddClaimsRepository? addClaimsRepository,
      Storage? localStorage})
      : _urlLauncherHelper = urlLauncherHelper,
        super(const CollectionDashboardDataState(
            tabIndex: 0, status: CollectionDashboardStatus.initial)) {
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();
    this.accountSyncManager =
        accountSyncManager ?? AllocatedAccountSyncManagerImpl();

    this.ptpmomMasterDataRepository = ptpmomMasterDataRepository ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.notificationsRepository = notificationsRepository ??
        NotificationsRepositoryImpl(
            notificationsDbDataSource: NotificationsDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));
    this.commonServiceRepository = commonServiceRepository ??
        CommonServiceRepositoryImpl(
            commonServiceApi: CommonServiceApi(CollectionNetworkClient().dio),
            uploadDebugDbDataSource: UploadDebugDbDataSourceImpl(
                buildNumber: databaseSchemaVersion));
    //Events handling
    this.isolateOutboundSyncManager =
        isolateOutboundSyncManager ?? IsolateOutboundSyncManager.shared;
    this.isolateOutboundSyncManager.delegate = this;

    this.configMasterDataRepository =
        configMasterDataRepository ?? ConfigMasterDataRepositoryImpl();
    this.localStorage = localStorage ?? Storage.localManager;
    this.userInfoRepository = userInfoRepository ??
        UserInfoRepositoryImpl(
            userAccountDatabaseConnector: UserAccountDatabaseConnectorImpl(
                buildNumber: databaseSchemaVersion));
    this.remoteConfigRepository =
        remoteConfigRepository ?? RemoteConfigRepositoryImpl();
    this.addClaimsRepository = addClaimsRepository ??
        AddClaimsRepositoryImpl(networkInfo: this.connectivityInfo);

    on<TabChangeEvent>(_onTabChange);
    on<StartAccountSyncEvent>(_onDataSyncStart);
    on<FetchNotificationEvent>(_onFetchNotification);
    on<UploadDebugEvent>(_onUploadDebug);
    on<VisitToBaseUploadEvent>(_onVisitToBaseUpload);
    on<HandleReferToWin>(_onNavigateToReferToWin);
  }

  @override
  Future<void> close() async {
    isolateOutboundSyncManager.delegate = null;
    super.close();
  }

  FutureOr<void> _onTabChange(
      TabChangeEvent event, Emitter<CollectionDashboardDataState> emit) async {
    emit(state.copyWith(key: UniqueKey()));
    bool isOffline = await getNetworkStatus();

    emit(state.copyWith(
        tabIndex: event.tabIndex,
        isOffline: isOffline,
        key: UniqueKey(),
        depositionChipFilterType: event.depositionChipFilterType,
        depositionNavigatePage: event.depositionNavigatePage));
  }

  FutureOr<void> _onDataSyncStart(StartAccountSyncEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    await remoteConfigRepository.storeRemoteConfigData();
    bool isAppInaccessible =
        (await remoteConfigRepository.getRemoteConfigData())
                .isAppInaccessible ??
            false;
    if (isAppInaccessible) {
      emit(state.copyWith(status: CollectionDashboardStatus.appInaccessible));
    } else {
      await _onDataSync(event, emit);
    }
  }

  FutureOr<void> _onDataSync(StartAccountSyncEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    emit(state.copyWith(status: CollectionDashboardStatus.loading));
    final userEntity = await userInfoRepository.getUserInfo();
    if (userEntity.name != null && userEntity.name.toString().isNotEmpty) {
      UserSessionInfo().loggedInUserName = userEntity.name;
    }
    if (!await connectivityInfo.isInternetAvailable()) {
      emit(state.copyWith(
          errorMessage: noInternetConnection,
          status: CollectionDashboardStatus.loaded));
      return;
    }
    isolateOutboundSyncManager.executeOutbound();
    await Future.wait([
      configMasterDataRepository.fetchMasterConfigData(),
      ptpmomMasterDataRepository.fetchPtpMomMasterData(),
      ptpmomMasterDataRepository.getReceiptNumbers()
    ]);
    unawaited(accountSyncManager.startAccountSync());
    emit(state.copyWith(status: CollectionDashboardStatus.loaded));
  }

  FutureOr<void> _onFetchNotification(FetchNotificationEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    await notificationsRepository.fetchStoredUserNotification();
  }

  FutureOr<void> _onUploadDebug(UploadDebugEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    emit(state.copyWith(key: UniqueKey(), isShowLoader: true));
    DBStatus status =
        await commonServiceRepository.sendErrorApiDetailsToServer();
    switch (status) {
      case DBStatus.success:
        emit(state.copyWith(
            key: UniqueKey(), alert: CollectionDashboardAlert.uploadSuccess));
        break;
      case DBStatus.partialSuccess:
        emit(state.copyWith(
            key: UniqueKey(),
            toastMessage:
                CollectionDashboardToastMessage.uploadPartialSuccess));
        break;
      case DBStatus.emptyList:
        emit(state.copyWith(
            key: UniqueKey(), alert: CollectionDashboardAlert.noLogToUpload));
        break;
      case DBStatus.failure:
        emit(state.copyWith(
            key: UniqueKey(),
            toastMessage: CollectionDashboardToastMessage.uploadFailure));
        break;
      default:
        break;
    }
  }

  FutureOr<void> _onVisitToBaseUpload(VisitToBaseUploadEvent event,
      Emitter<CollectionDashboardDataState> emit) async {
    emit(state.copyWith(isShowLoader: true));
    SubmitClaimsRequest submitClaimsRequest = SubmitClaimsRequest(
      modeOfTravel: ClaimsConstants.k2Wheeler,
      visitPurpose: ClaimsConstants.kReturnToBase,
      purposeCode: ClaimsConstants.k7Purpose,
      subPurposeCode: ClaimsConstants.k21SubPurpose,
      purpose: ClaimsConstants.kReturnToBase,
      subPurpose: ClaimsConstants.kReturnToOffice,
    );
    await CommonUtils.getCurrentPosition().then((position) {
      if (position != null) {
        submitClaimsRequest.latitude = position.latitude.toString();
        submitClaimsRequest.longitude = position.longitude.toString();
      }
    });

    final Result<SubmitClaimsResponseModel> result = await addClaimsRepository
        .addUserClaimsData(submitClaimsRequestModel: submitClaimsRequest);
    if (result is Success<SubmitClaimsResponseModel>) {
      event.callbackFunction();
      emit(state.copyWith(
          visitToBaseStatus: VisitToBaseStatus.success, isShowLoader: false));
    } else {
      event.callbackFunction();
      emit(state.copyWith(
          visitToBaseStatus: VisitToBaseStatus.failure, isShowLoader: false));
    }
  }

  Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isInternetAvailable();
  }

  @override
  Future<void> onSyncStarted() async {
    emit(state.copyWith(
        toastMessage: CollectionDashboardToastMessage.outboundSyncStarted));
  }

  @override
  Future<void> onSyncCompleted() async {
    int userOfflineAppAccessCount = await localStorage.getItem(
            key: LocalStorageConstants.offlineAppAccessCountKey) ??
        0;
    DateTime lastAppAccessDate = await localStorage.getItem(
            key: LocalStorageConstants.lastAppAccessDateKey) ??
        clock.now();
    if (userOfflineAppAccessCount >=
            MasterConfig.dataConfig.offlineUsageLockDays &&
        (getOnlyDate(clock.now())
                .difference(getOnlyDate(lastAppAccessDate))
                .inDays >=
            1)) {
      emit(state.copyWith(alert: CollectionDashboardAlert.lockUser));
    } else {
      await localStorage.setItem(
          key: LocalStorageConstants.offlineAppAccessCountKey, value: 0);
      await localStorage.setItem(
          key: LocalStorageConstants.lastAppAccessDateKey, value: clock.now());
    }
    emit(state.copyWith(
        toastMessage: CollectionDashboardToastMessage.outboundSyncFinished));
  }

  @override
  Future<void> onSyncInProgress() async {
    emit(state.copyWith(
        toastMessage: CollectionDashboardToastMessage.outboundSyncInProgress));
  }

  @override
  Future<void> onSyncFailed() async {
    emit(state.copyWith(
        toastMessage: CollectionDashboardToastMessage.outboundSyncFailed));
  }

  @override
  Future<void> onSyncAlreadyCompleted() async {}

  DateTime getOnlyDate(DateTime date) {
    return date.copyWith(
        hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);
  }

  FutureOr<void> _onNavigateToReferToWin(
      HandleReferToWin event, Emitter<CollectionDashboardState> emit) async {
    if (Platform.isAndroid) {
      bool isAppInstalled = await LaunchApp.isAppInstalled(
        androidPackageName: QuickLinksConstants.kRTWAndroidPackageName,
        iosUrlScheme: "",
      );
      if (isAppInstalled) {
        await LaunchApp.openApp(
            androidPackageName: QuickLinksConstants.kRTWAndroidPackageName);
      } else {
        _urlLauncherHelper.launchUri(Uri.parse(QuickLinksConstants.kRTWUrl));
      }
    } else {
      _urlLauncherHelper.launchUri(Uri.parse(QuickLinksConstants.kRTWiOSUrl));
    }
  }
}

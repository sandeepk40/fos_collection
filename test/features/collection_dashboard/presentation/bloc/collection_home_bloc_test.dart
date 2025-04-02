import "package:clock/clock.dart";
import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_request_model.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_response_model.dart";
import "package:fos_collection/features/claims/add_claims/domain/repositories/add_claims_repository.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "package:fos_collection/features/common/services/data/respository_impl/common_service_repository_impl.dart";
import "package:fos_collection/features/common/services/domain/entity/remote_config_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/services/remote_config/remote_config_manager_impl.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";
import "package:storage/storage.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountSyncManager extends Mock
    implements AllocatedAccountSyncManager {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

class MockCommonServiceRepository extends Mock
    implements CommonServiceRepositoryImpl {}

class MockIsolateOutboundSyncManager extends Mock
    implements IsolateOutboundSyncManager {}

class MockConfigMasterDataRepository extends Mock
    implements ConfigMasterDataRepositoryImpl {}

class MockStorage extends Mock implements Storage {}

class MockRemoteConfigService extends Mock implements RemoteConfigManagerImpl {}

class MockUrlLanucher extends Mock implements URLLauncherHelper {}

class MockRemoteConfigDataDBSource extends Mock
    implements RemoteConfigDataDBSource {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAddClaimsRepository extends Mock implements AddClaimsRepository {
  @override
  Future<Result<SubmitClaimsResponseModel>> addUserClaimsData(
      {required SubmitClaimsRequest submitClaimsRequestModel}) {
    return Future.value(
        Success(SubmitClaimsResponseModel(data: "success", status: "success")));
  }
}

class MockRemoteConfigRepository extends Mock
    implements RemoteConfigRepository {
  @override
  Future<Result<bool>> storeRemoteConfigData() {
    return Future.value(Success(true));
  }

  @override
  Future<RemoteConfigEntity> getRemoteConfigData() {
    // TODO: implement getRemoteConfigData
    return Future.value(RemoteConfigEntity(
        forceUpdate: true,
        forceUpdateTitle: "",
        maintanceTitle: "",
        refreshCollectionData: false,
        offlineMode: true,
        fosAppMaintanceMode: false,
        enableRootDetection: false,
        enableDaemonApp: false,
        clientId: "",
        clientSecret: "",
        smsNumber: "",
        demonAppVersion: 1,
        cashDueDayMaxLimit: 2,
        chequeDdDueDayMaxLimit: 4,
        isAppInaccessible: false));
  }
}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountSyncManager mockAllocatedAccountSyncManager;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;
  late CollectionDashboardBloc bloc;
  late MockNotificationsRepository mockNotificationsRepository;
  late MockCommonServiceRepository mockCommonServiceRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;
  late MockConfigMasterDataRepository mockConfigMasterDataRepository;
  late MockAddClaimsRepository mockAddClaimsRepository;
  late MockStorage mockStorage;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockUrlLanucher mockUrlLanucher;

  void locationPluginMethod() {
    final gelocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(gelocatorChannel, (methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockAllocatedAccountSyncManager = MockAllocatedAccountSyncManager();
    mockNotificationsRepository = MockNotificationsRepository();
    mockCommonServiceRepository = MockCommonServiceRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockAddClaimsRepository = MockAddClaimsRepository();
    mockStorage = MockStorage();
    mockUrlLanucher = MockUrlLanucher();
    locationPluginMethod();
    bloc = CollectionDashboardBloc(
        connectivityInfo: mockNetworkConnectivityInfo,
        accountSyncManager: mockAllocatedAccountSyncManager,
        ptpmomMasterDataRepository: mockPTPMOMMasterDataRepository,
        notificationsRepository: mockNotificationsRepository,
        commonServiceRepository: mockCommonServiceRepository,
        isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
        configMasterDataRepository: mockConfigMasterDataRepository,
        localStorage: mockStorage,
        addClaimsRepository: mockAddClaimsRepository,
        remoteConfigRepository: MockRemoteConfigRepository(),
        userInfoRepository: mockUserInfoRepository, urlLauncherHelper: mockUrlLanucher);
  });

  UserInfoEntity userInfoEntity = UserInfoEntity(
      name: "Swapnil",
      branchCode: "HO",
      designationCode: "L4DH",
      empCode: "24004088",
      emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      mobileNo: "9678006780");

  test("initial state is correct", () {
    expect(
        bloc.state,
        equals(CollectionDashboardDataState(
            tabIndex: 0, status: CollectionDashboardStatus.initial)));
  });

  void stubbingSuccess({DateTime? currentDate}) {
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockIsolateOutboundSyncManager.executeOutbound())
        .thenAnswer((_) => Future.value());
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value());
    when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
        .thenAnswer((_) =>
            Future.value(Result.success(PTPMOMMasterDataOfflineEntity([]))));
    when(() => mockConfigMasterDataRepository.fetchMasterConfigData())
        .thenAnswer((_) => Future.value(true));
    when(() => mockConfigMasterDataRepository.fetchMasterConfigData())
        .thenAnswer((_) => Future.value(true));
    when(() => mockPTPMOMMasterDataRepository.getReceiptNumbers())
        .thenAnswer((_) => Future.value(Result.success("")));
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.offlineAppAccessCountKey))
        .thenAnswer((_) => Future.value(1));
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.lastAppAccessDateKey))
        .thenAnswer((_) => Future.value(clock.now()));
    when(() => mockStorage.setItem(
        key: LocalStorageConstants.offlineAppAccessCountKey,
        value: 0)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageConstants.lastAppAccessDateKey,
        value: currentDate)).thenAnswer((_) => Future.value());
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
  }

  test(
      "bloc should invoke startAccountSync from mockApiRepository when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //action
    bloc.add(StartAccountSyncEvent());

    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole,
          userType: userInfoEntity.userType)),
    );
    await untilCalled(() => mockAllocatedAccountSyncManager.startAccountSync());
    await untilCalled(
        () => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    await untilCalled(
        () => mockConfigMasterDataRepository.fetchMasterConfigData());
    await untilCalled(() => mockPTPMOMMasterDataRepository.getReceiptNumbers());

    //assert
    verify(() => mockAllocatedAccountSyncManager.startAccountSync());
    verify(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    verify(() => mockConfigMasterDataRepository.fetchMasterConfigData());
  });

  test("bloc should emit outboundSyncStarted when invoke onSyncStarted",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          toastMessage: CollectionDashboardToastMessage.outboundSyncStarted),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.onSyncStarted();
  });

  test("bloc should emit outboundSyncStarted when invoke onSyncInProgress",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          toastMessage: CollectionDashboardToastMessage.outboundSyncInProgress),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.onSyncInProgress();
  });

  test("bloc should emit outboundSyncStarted when invoke onSyncCompleted",
      () async {
    var currentDate = DateTime.now();

    // Arrange: Stubbing
    stubbingSuccess(currentDate: currentDate);
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.offlineAppAccessCountKey))
        .thenAnswer((_) => Future.value(1));
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.lastAppAccessDateKey))
        .thenAnswer((_) => Future.value(clock.now()));
    when(() => mockStorage.setItem(
        key: LocalStorageConstants.offlineAppAccessCountKey,
        value: 0)).thenAnswer((_) => Future.value());
    when(() => mockStorage.setItem(
        key: LocalStorageConstants.lastAppAccessDateKey,
        value: currentDate)).thenAnswer((_) => Future.value());
    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          toastMessage: CollectionDashboardToastMessage.outboundSyncFinished),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    await withClock(
      Clock.fixed(currentDate),
      () async => bloc.onSyncCompleted(),
    );
  });

  test("bloc should emit outboundSyncStarted when invoke onSyncCompleted",
      () async {
    var currentDate = DateTime.now();

    // Arrange: Stubbing
    stubbingSuccess(currentDate: currentDate);
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.offlineAppAccessCountKey))
        .thenAnswer((_) => Future.value(3));
    when(() => mockStorage.getItem(
            key: LocalStorageConstants.lastAppAccessDateKey))
        .thenAnswer((_) => Future.value(DateTime(2024, 3, 24)));
    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          alert: CollectionDashboardAlert.lockUser),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    await withClock(
      Clock.fixed(currentDate),
      () async => bloc.onSyncCompleted(),
    );
  });

  test("bloc should emit outboundSyncStarted when invoke onSyncFailed",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          toastMessage: CollectionDashboardToastMessage.outboundSyncFailed),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.onSyncFailed();
  });

  test(
      "bloc should emit CollectionHomeLoadingState and CollectionHomeLoadedState when send StartAccountSyncEvent",
      () async* {
    // Arrange: Stubbing
    stubbingSuccess();

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.loading, tabIndex: 0),
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.loaded, tabIndex: 0),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.add(StartAccountSyncEvent());
  });

  test(
      "bloc should emit CollectionHomeFailureState and CollectionHomeLoadedState when send StartAccountSyncEvent",
      () async* {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          errorMessage: "No Internet connectivity",
          status: CollectionDashboardStatus.loaded,
          tabIndex: 0),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.add(StartAccountSyncEvent());
  });

  test("bloc should emit visit to branch success on api success", () async {
    // Arrange: Stubbing

    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          isShowLoader: true,
          tabIndex: 0),
    ];
    bloc.add(VisitToBaseUploadEvent(callbackFunction: () {}));

    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
  });
}

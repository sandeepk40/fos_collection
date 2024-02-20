import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "package:fos_collection/features/common/services/data/respository_impl/common_service_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/config_master_data_repository.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/Isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";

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

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountSyncManager mockAllocatedAccountSyncManager;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;
  late CollectionDashboardBloc bloc;
  late MockNotificationsRepository mockNotificationsRepository;
  late MockCommonServiceRepository mockCommonServiceRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;
  late MockConfigMasterDataRepository mockConfigMasterDataRepository;


  setUp(() {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockAllocatedAccountSyncManager = MockAllocatedAccountSyncManager();
    mockNotificationsRepository = MockNotificationsRepository();
    mockCommonServiceRepository = MockCommonServiceRepository();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    bloc = CollectionDashboardBloc(
      connectivityInfo: mockNetworkConnectivityInfo,
      accountSyncManager: mockAllocatedAccountSyncManager,
      ptpmomMasterDataRepository: mockPTPMOMMasterDataRepository,
      notificationsRepository: mockNotificationsRepository,
      commonServiceRepository: mockCommonServiceRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
      configMasterDataRepository: mockConfigMasterDataRepository
    );
  });

  tearDown(() {
    bloc.close();
  });

  test("initial state is correct", () {
    expect(
        bloc.state,
        equals(CollectionDashboardDataState(
            tabIndex: 0, status: CollectionDashboardStatus.initial)));
  });

  void stubbingSuccess() {
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockIsolateOutboundSyncManager.executeOutbound())
        .thenAnswer((_) => Future.value());
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value());
    when(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData())
        .thenAnswer((_) =>
            Future.value(Result.success(PTPMOMMasterDataOfflineEntity([]))));
    when(() => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData())
        .thenAnswer((_) =>
            Future.value(Result.success(PTPMOMConfigCollectionsDataEntity())));
    when(() => mockConfigMasterDataRepository.fetchMasterConfigData())
        .thenAnswer((_) => Future.value(true));
    when(() => mockPTPMOMMasterDataRepository.getReceiptNumbers())
        .thenAnswer((_) => Future.value(Result.success("")));
    when(() => mockNotificationsRepository.fetchStoredUserNotification())
        .thenAnswer((_) => Future.value(Result.success([])));
  }

  test(
      "bloc should invoke startAccountSync from mockApiRepository when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //action
    bloc.add(StartAccountSyncEvent());

    await untilCalled(() => mockAllocatedAccountSyncManager.startAccountSync());
    await untilCalled(
        () => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    await untilCalled(
        () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    await untilCalled(
            () => mockConfigMasterDataRepository.fetchMasterConfigData());
    await untilCalled(() => mockPTPMOMMasterDataRepository.getReceiptNumbers());
    await untilCalled(
        () => mockNotificationsRepository.fetchStoredUserNotification());

    //assert
    verify(() => mockAllocatedAccountSyncManager.startAccountSync());
    verify(() => mockPTPMOMMasterDataRepository.fetchPtpMomMasterData());
    verify(
        () => mockPTPMOMMasterDataRepository.fetchPtpMomConfigurationsData());
    verify(
            () => mockConfigMasterDataRepository.fetchMasterConfigData());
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

  test("bloc should emit outboundSyncStarted when invoke onSyncStarted",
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

  test("bloc should emit outboundSyncStarted when invoke onSyncStarted",
      () async {
    // Arrange: Stubbing
    stubbingSuccess();

    //assert Later
    final expectedStates = [
      CollectionDashboardDataState(
          status: CollectionDashboardStatus.initial,
          tabIndex: 0,
          toastMessage: CollectionDashboardToastMessage.outboundSyncFinished),
    ];
    expectLater(bloc.stream, emitsInOrder(expectedStates));

    //action
    bloc.onSyncCompleted();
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
    when(() => mockNetworkConnectivityInfo.isConnected())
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
}

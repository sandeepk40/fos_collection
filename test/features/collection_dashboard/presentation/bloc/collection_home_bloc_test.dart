import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "package:fos_collection/features/common/services/data/respository_impl/common_service_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_manager.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountSyncManager extends Mock
    implements AllocatedAccountSyncManager {}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {}

class MockPTPMOMMasterDataDBSource extends Mock
    implements PTPMOMMasterDataDBSource {}
class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}
class MockCommonServiceRepository extends Mock
    implements CommonServiceRepositoryImpl {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountSyncManager mockAllocatedAccountSyncManager;
  late PTPMOMMasterDataRepositoryImpl mockPTPMOMMasterDataRepositoryImpl;
  late MockPTPMOMMasterDataApi mockApi;
  late MockPTPMOMMasterDataDBSource mockDBSource;
  late CollectionDashboardBloc bloc;
  late MockNotificationsRepository mockNotificationsRepository;
  late MockCommonServiceRepository mockCommonServiceRepository;
  setUp(() {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockAllocatedAccountSyncManager = MockAllocatedAccountSyncManager();
    mockApi = MockPTPMOMMasterDataApi();
    mockDBSource = MockPTPMOMMasterDataDBSource();
    mockNotificationsRepository = MockNotificationsRepository();
    mockCommonServiceRepository = MockCommonServiceRepository();
    mockPTPMOMMasterDataRepositoryImpl = PTPMOMMasterDataRepositoryImpl(
        ptpMomMasterDataApi: mockApi, dataSource: mockDBSource);
    bloc = CollectionDashboardBloc(
        connectivityInfo: mockNetworkConnectivityInfo,
        accountSyncManager: mockAllocatedAccountSyncManager,
        ptpmomMasterDataRepository: mockPTPMOMMasterDataRepositoryImpl,
        notificationsRepository:mockNotificationsRepository,
        commonServiceRepository: mockCommonServiceRepository
    );
  });

  tearDown(() {
    bloc.close();
  });

  // test("initial state is correct", () {
  //   expect(bloc.state, equals(CollectionHomeInitial()));
  // });

  //TODO: Need to Fix
/*
  test(
      "bloc should invoke startAccountSync from mockApiRepository when send StartAccountSyncEvent",
      () async {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value(null));
    when(() => mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(null));
    when(() =>
            mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomConfigurationsData())
        .thenAnswer((_) => Future.value(null));

    //action
    bloc.add(StartAccountSyncEvent());
    await untilCalled(() => mockAllocatedAccountSyncManager.startAccountSync());
    await untilCalled(
        () => mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomMasterData());
    await untilCalled(() =>
        mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomConfigurationsData());

    //assert
    verify(() => mockAllocatedAccountSyncManager.startAccountSync());
    verify(() => mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomMasterData());
    verify(() =>
        mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomConfigurationsData());
  });*/

  test(
      "bloc should emit CollectionHomeLoadingState and CollectionHomeLoadedState when send StartAccountSyncEvent",
      () async* {
    // Arrange: Stubbing
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountSyncManager.startAccountSync())
        .thenAnswer((_) => Future.value(null));
    when(() => mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomMasterData())
        .thenAnswer((_) => Future.value(null));
    when(() =>
            mockPTPMOMMasterDataRepositoryImpl.fetchPtpMomConfigurationsData())
        .thenAnswer((_) => Future.value(null));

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

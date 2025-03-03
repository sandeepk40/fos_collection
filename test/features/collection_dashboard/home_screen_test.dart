import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/landing_page/landing_page_db_source_impl.dart";
import "package:database/collection/notifications/notifications_db_datasourse.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/data/dashboard_repository.dart";
import "package:fos_collection/features/collection_dashboard/data/datasource/remote/landing_page_api.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/collection_summary/data/datasource/remote/refresh_collection_summary_api.dart";
import "package:fos_collection/features/common/collection_summary/data/repo_impl/collection_summary_repo_impl.dart";
import "package:fos_collection/features/common/services/data/respository_impl/common_service_repository_impl.dart";
import "package:fos_collection/features/common/services/domain/entity/remote_config_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/config_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/allocated_accountsync_repository.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/data_sync/outbound/data/repository_impl/isolated_outbound_sync_manager_impl.dart";
import "package:fos_collection/features/notifications/data/datasource/remote/notifications_api.dart";
import "package:fos_collection/features/notifications/data/repository_impl/notifications_repository_impl.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "package:firebase_core_platform_interface/firebase_core_platform_interface.dart";

import "../common/testable_widget_wrapper.dart";
import "mock_data/mock_home_screen_search_data_source.dart";
import "presentation/bloc/home_screen_bloc_test.dart";

class MockBuildContext extends Mock implements BuildContext {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockUserAccountDatabaseConnectorImpl extends Mock
    implements UserAccountDatabaseConnector {}

class MockUserInfoApi extends Mock implements UserInfoApi {}

class MockStorage extends Mock implements Storage {}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {}

class MockAllocatedAccountSyncDBSourceImpl extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockNotificationsDbDataSource extends Mock
    implements NotificationsDbDataSource {}

class MockNotificationsApi extends Mock implements NotificationsApi {}

class MockLandingPageApi extends Mock implements LandingPageApi {}

class MockLandingPageDataDBSource extends Mock
    implements LandingPageDataDBSource {}

class MockRefreshCollectionSummaryApi extends Mock
    implements RefreshCollectionSummaryApi {}

class MockAllocatedAccountSyncManagerImpl extends Mock
    implements AllocatedAccountSyncManagerImpl {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class MockCommonServiceRepositoryImpl extends Mock
    implements CommonServiceRepositoryImpl {}

class MockIsolateOutboundSyncManagerImpl extends Mock
    implements IsolateOutboundSyncManagerImpl {}

class MockConfigMasterDataRepositoryImpl extends Mock
    implements ConfigMasterDataRepositoryImpl {}

class MockURLLauncherHelper extends Mock implements URLLauncherHelper {}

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
      isAppInaccessible: false,
    ));
  }
}

typedef Callback = void Function(MethodCall call);

void setupFirebaseAuthMocks([Callback? customHandlers]) {
  TestWidgetsFlutterBinding.ensureInitialized();

  setupFirebaseCoreMocks();
}
void setupFirebaseCoreMocks() {
  setUp(() async {
    await Firebase.initializeApp();
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  });
}
Future<T> neverEndingFuture<T>() async {
  // ignore: literal_only_boolean_expressions
  while (true) {
    await Future.delayed(const Duration(minutes: 5));
  }
}

void main() {
  setupFirebaseAuthMocks();
  late UserInfoRepositoryImpl userInfoRepositoryImpl;
  late AllocatedAccountsRepositoryImpl allocatedAccountsRepositoryImpl;
  late NotificationsRepositoryImpl notificationsRepositoryImpl;
  late DashboardRepositoryImpl dashboardRepositoryImpl;
  late CollectionSummaryRepoImpl collectionSummaryRepoImpl;
  late MockRemoteConfigRepository mockRemoteConfigRepository;
  late MockURLLauncherHelper mockURLLauncherHelper;
  late MockAllocatedAccountSyncManagerImpl mockAllocatedAccountSyncManagerImpl;
  late MockPTPMOMMasterDataRepository mockPTPMOMMasterDataRepository;
  late MockCommonServiceRepositoryImpl mockCommonServiceRepositoryImpl;
  late MockIsolateOutboundSyncManagerImpl mockIsolateOutboundSyncManagerImpl;
  late MockConfigMasterDataRepositoryImpl mockConfigMasterDataRepositoryImpl;

  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockStorage mockStorage;
  late MockUserInfoApi mockUserInfoApi;
  late MockUserAccountDatabaseConnectorImpl
      mockUserAccountDatabaseConnectorImpl;
  late MockAllocatedAccountsDbDataSourceImpl
      mockAllocatedAccountsDbDataSourceImpl;
  late MockAllocatedAccountApi mockAllocatedAccountApi;
  late MockAllocatedAccountSyncDBSourceImpl
      mockAllocatedAccountSyncDBSourceImpl;
  late MockNotificationsDbDataSource mockNotificationsDbDataSource;
  late MockNotificationsApi mockNotificationsApi;
  late MockLandingPageApi mockLandingPageApi;
  late MockRefreshCollectionSummaryApi mockRefreshCollectionSummaryApi;
  late MockOnlineCallApi mockOnlineCallApi;
  late MockOnlineCallFailureApi mockOnlineCallFailureApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late OnlineCallRepositoryImpl onlineCallRepositoryFailImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryFailImpl;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;
  late MockCallStatusFailureApi mockCallStatusFailureApi;
  late MockLandingPageDataDBSource mockLandingPageDataDBSource;

  Widget makeTestableWidget({
    required Widget child,
    required HomeScreenBloc homeBloc,
    required CloudTelephonyBloc cloudTelephonyBloc,
    required CollectionDashboardBloc dashboardBloc,
    MockNavigatorObserver? navigatorObserver,
  }) {
    return TestableWidgetWrapper(
      mockObserver: MockNavigatorObserver(),
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<HomeScreenBloc>(create: (_) => homeBloc),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
          BlocProvider<CollectionDashboardBloc>(create: (_) => dashboardBloc),
        ],
        child: child,
      ),
    );
  }

  setUp(() async {
    await Firebase.initializeApp();
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  });

  setUpAll(() {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    mockUserAccountDatabaseConnectorImpl =
        MockUserAccountDatabaseConnectorImpl();
    mockUserInfoApi = MockUserInfoApi();
    mockStorage = MockStorage();
    mockAllocatedAccountsDbDataSourceImpl =
        MockAllocatedAccountsDbDataSourceImpl();
    mockAllocatedAccountApi = MockAllocatedAccountApi();
    mockAllocatedAccountSyncDBSourceImpl =
        MockAllocatedAccountSyncDBSourceImpl();
    mockNotificationsDbDataSource = MockNotificationsDbDataSource();
    mockNotificationsApi = MockNotificationsApi();
    mockLandingPageApi = MockLandingPageApi();
    mockRefreshCollectionSummaryApi = MockRefreshCollectionSummaryApi();
    mockOnlineCallApi = MockOnlineCallApi();
    mockOnlineCallFailureApi = MockOnlineCallFailureApi();
    mockURLLauncherHelper = MockURLLauncherHelper();
    mockLandingPageDataDBSource = MockLandingPageDataDBSource();

    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    mockConfigMasterDataRepositoryImpl = MockConfigMasterDataRepositoryImpl();
    mockIsolateOutboundSyncManagerImpl = MockIsolateOutboundSyncManagerImpl();
    mockCommonServiceRepositoryImpl = MockCommonServiceRepositoryImpl();
    mockPTPMOMMasterDataRepository = MockPTPMOMMasterDataRepository();
    mockAllocatedAccountSyncManagerImpl = MockAllocatedAccountSyncManagerImpl();
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    onlineCallRepositoryFailImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallFailureApi);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    mockCallStatusFailureApi = MockCallStatusFailureApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusCompletedApi);
    callStatusRepositoryFailImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusFailureApi);

    userInfoRepositoryImpl = UserInfoRepositoryImpl(
        networkInfo: mockNetworkConnectivityInfo,
        userAccountDatabaseConnector: mockUserAccountDatabaseConnectorImpl,
        userInfoApi: mockUserInfoApi,
        storage: mockStorage);
    allocatedAccountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      accountListingDbDataSource: mockAllocatedAccountsDbDataSourceImpl,
      allocatedAccountApi: mockAllocatedAccountApi,
      dbSource: mockAllocatedAccountSyncDBSourceImpl,
    );
    notificationsRepositoryImpl = NotificationsRepositoryImpl(
      notificationsDbDataSource: mockNotificationsDbDataSource,
      notificationsApi: mockNotificationsApi,
      networkConnectivityInfo: mockNetworkConnectivityInfo,
    );
    dashboardRepositoryImpl = DashboardRepositoryImpl(
      networkInfo: mockNetworkConnectivityInfo,
      landingPageApi: mockLandingPageApi,
      landingPageDataDBSource: mockLandingPageDataDBSource,
    );
    collectionSummaryRepoImpl = CollectionSummaryRepoImpl(
      networkInfo: mockNetworkConnectivityInfo,
      apiProvider: mockRefreshCollectionSummaryApi,
    );
    mockRemoteConfigRepository = MockRemoteConfigRepository();
  });

  // testWidgets("renders HomeScreen Initial State", (WidgetTester tester) async {
  //   final page = HomeScreenView(
  //     onToggleButtonTapped: (val) {},
  //     onLogout: () {},
  //   );
  //   final bloc = HomeScreenBloc(
  //     userInfoRepository: userInfoRepositoryImpl,
  //     accountListingRepo: allocatedAccountsRepositoryImpl,
  //     notificationsRepo: notificationsRepositoryImpl,
  //     networkConnectivityInfo: mockNetworkConnectivityInfo,
  //     dashboardRepository: dashboardRepositoryImpl,
  //     urlLauncherHelper: mockURLLauncherHelper,
  //     collectionSummaryRepo: collectionSummaryRepoImpl,
  //     remoteConfigRepository: MockRemoteConfigRepository(),
  //   );
  //   final cloudBloc = CloudTelephonyBloc(
  //     onlineCallRepo: onlineCallRepositoryImpl,
  //     callStatusRepository: callStatusRepositoryImpl,
  //     allocatedAccountsRepository: allocatedAccountsRepositoryImpl,
  //     connectivityInfo: mockNetworkConnectivityInfo,
  //   );
  //   final dashboardBloc = CollectionDashboardBloc(
  //     connectivityInfo: mockNetworkConnectivityInfo,
  //     accountSyncManager: mockAllocatedAccountSyncManagerImpl,
  //     ptpmomMasterDataRepository: mockPTPMOMMasterDataRepository,
  //     notificationsRepository: notificationsRepositoryImpl,
  //     commonServiceRepository: mockCommonServiceRepositoryImpl,
  //     isolateOutboundSyncManager: mockIsolateOutboundSyncManagerImpl,
  //     configMasterDataRepository: mockConfigMasterDataRepositoryImpl,
  //     userInfoRepository: userInfoRepositoryImpl,
  //     remoteConfigRepository: mockRemoteConfigRepository,
  //     localStorage: mockStorage,
  //   );
  //   try {
  //     // arrange
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       homeBloc: bloc,
  //       cloudTelephonyBloc: cloudBloc,
  //       dashboardBloc: dashboardBloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   // expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   // expect(find.byKey(const Key("k_home_screen_loading_indicator")),
  //   //     findsOneWidget);
  // });

  // testWidgets("renders HomeScreen AppBar State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState());
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_app_bar")),
  //       findsOneWidget);
  // });

  // testWidgets("renders HomeScreen Failure State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(
  //         HomeScreenCompletedState(status: HomeScreenStatus.failure));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_failure")), findsOneWidget);
  // });

  // testWidgets("renders HomeScreen Data State", (WidgetTester tester) async {
  //   final page = HomeScreen(onToggleButtonTapped: (val) {
  //     1;
  //   });
  //   final bloc = HomeScreenBlocMock();
  //   try {
  //     // arrange
  //     mocktail.when(() => bloc.state).thenReturn(HomeScreenCompletedState(
  //           searchText: "123456",
  //           isSearched: true,
  //           userInfoEntity: UserInfoEntity(
  //               isOffline: true,
  //               roleCount: 2,
  //               directReportsDataEntity: [],
  //               rolesDataDataEntity: [],
  //               userDataEntity: UserDataEntity(
  //                   name: "Swapnil",
  //                   branchCode: "HO",
  //                   designationCode: "L4DH",
  //                   empCode: "24004088",
  //                   mailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
  //                   mobileNo: "9678006780")),
  //           listAccounts: [],
  //         ));
  //     //act
  //     await tester.pumpWidget(makeTestableWidget(
  //       child: page,
  //       bloc: bloc,
  //     ));
  //   } catch (e) {
  //     debugPrint(e.toString());
  //   }
  //   // assert
  //   expect(
  //       find.byKey(const Key("k_home_screen_scaffold")), findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_app_bar")),
  //       findsOneWidget);
  //   expect(find.byKey(const Key("k_home_screen_data_view")),
  //       findsOneWidget);
  // });
}

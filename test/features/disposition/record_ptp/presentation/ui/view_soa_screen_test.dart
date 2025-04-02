import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/common/services/domain/entity/remote_config_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_bloc.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_event.dart";
import "package:fos_collection/features/common/soa/component/widget/soa_widget.dart";
import "package:fos_collection/features/common/soa/data/repository_impl/soa_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/view_soa_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:webview_flutter/webview_flutter.dart";
import "../../mock_data/mock_view_soa_data.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../payment/mock_data/mock_collect_payment_remote_data_source.dart";
import "package:path_provider_platform_interface/path_provider_platform_interface.dart";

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
  late FileHandler fileHandler;
  late MockOutboundSyncEventDBSourceImpl mockDBSource;
  late MockCloudUploadRepository mockCloudUploadRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    WebViewPlatform.instance = MockWebViewPlatform();
    PathProviderPlatform.instance = FakePathProvider();

    mockDBSource = MockOutboundSyncEventDBSourceImpl();
    fileHandler = MockFileHandler(fileSystem: FileSystem());
    mockCloudUploadRepository = MockCloudUploadRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
  });

  /*testWidgets("View Soa Screen Intial State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceViewSoa(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
      recordPtpMomRepository: recordPtpMomRepositoryImpl,
      masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
      unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
      accountDetailsRepository: MockAccountDetailsRepository(),
      storage: MockStorage(),
      systemStatusManager: MockSystemStatusManager(),
      remoteConfigRepository: MockRemoteConfigRepository(),
      configMasterDataRepository: MockConfigMasterDataRepository(),
      userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
    );
    SOABloc soaBloc = SOABloc(
        soaRepository: SOARepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      soaDataApi: MockSOADataApi(),
    ));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RecordPtpBloc>(create: (_) => recordPtpBloc),
          BlocProvider<SOABloc>(create: (_) => soaBloc),
        ],
        child: ViewSOAScreen(
          contractNo: "1005738",
          empCode: "8619693261",
          contractType: kAutofin,
          webViewUrl: "https://www.google.com",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(SOAWidget), findsOneWidget);
  });
  testWidgets("View Soa Screen Api Success State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceViewSoa(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
      recordPtpMomRepository: recordPtpMomRepositoryImpl,
      masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
      unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
      accountDetailsRepository: MockAccountDetailsRepository(),
      storage: MockStorage(),
      remoteConfigRepository: MockRemoteConfigRepository(),
      systemStatusManager: MockSystemStatusManager(),
      configMasterDataRepository: MockConfigMasterDataRepository(),
      userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
    );
    SOABloc soaBloc = SOABloc(
        soaRepository: SOARepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      soaDataApi: MockSOADataApi(),
    ));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RecordPtpBloc>(create: (_) => recordPtpBloc),
          BlocProvider<SOABloc>(create: (_) => soaBloc),
        ],
        child: ViewSOAScreen(
          contractNo: "1005738",
          empCode: "8619693261",
          contractType: kAutofin,
          webViewUrl: "https://www.google.com",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(SOAWidget), findsOneWidget);
    soaBloc.add(GetSOADetailsEvent(
      contractNo: "1005738",
      empCode: "8619693261",
    ));
    await tester.pumpAndSettle(Duration(seconds: 1));

    // expect(find.byType(PDFView), findsOneWidget);
  });
  testWidgets("View Soa Screen Api Failure State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceViewSoa(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
      recordPtpMomRepository: recordPtpMomRepositoryImpl,
      masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
      unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
      accountDetailsRepository: MockAccountDetailsRepository(),
      storage: MockStorage(),
      remoteConfigRepository: MockRemoteConfigRepository(),
      systemStatusManager: MockSystemStatusManager(),
      configMasterDataRepository: MockConfigMasterDataRepository(),
      userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
    );
    SOABloc soaBloc = SOABloc(
        soaRepository: SOARepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      soaDataApi: MockSOADataFailureApi(),
    ));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RecordPtpBloc>(create: (_) => recordPtpBloc),
          BlocProvider<SOABloc>(create: (_) => soaBloc),
        ],
        child: ViewSOAScreen(
          contractNo: "1005738",
          contractType: kAutofin,
          empCode: "8619693261",
          webViewUrl: "https://www.google.com",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(SOAWidget), findsOneWidget);
    soaBloc.add(GetSOADetailsEvent(
      contractNo: "1005738",
      empCode: "8619693261",
    ));
    await tester.pumpAndSettle(Duration(seconds: 1));

    expect(find.byType(SOAWebViewWidget), findsOneWidget);
  });
  testWidgets("View Soa Screen No Contract Exist State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceViewSoa(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
      recordPtpMomRepository: recordPtpMomRepositoryImpl,
      masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
      unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
      accountDetailsRepository: MockAccountDetailsRepository(),
      storage: MockStorage(),
      remoteConfigRepository: MockRemoteConfigRepository(),
      systemStatusManager: MockSystemStatusManager(),
      configMasterDataRepository: MockConfigMasterDataRepository(),
      userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
    );
    SOABloc soaBloc = SOABloc(
        soaRepository: SOARepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      soaDataApi: MockSOADataApi(),
    ));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RecordPtpBloc>(create: (_) => recordPtpBloc),
          BlocProvider<SOABloc>(create: (_) => soaBloc),
        ],
        child: ViewSOAScreen(
          contractNo: "1005738",
          empCode: "8619693261",
          contractType: kAutofin,
          webViewUrl: "https://www.google.com",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(SOAWidget), findsOneWidget);
    soaBloc.add(NoContractExitEvent());
    await tester.pumpAndSettle(Duration(seconds: 1));

    expect(find.byType(SOAWebViewWidget), findsOneWidget);
  });

  testWidgets("View Soa Screen Submit button State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceViewSoa(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
      recordPtpMomRepository: recordPtpMomRepositoryImpl,
      masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
      allocatedAccountsRepository: MockAllocatedAccountsRepository(),
      unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
      accountDetailsRepository: MockAccountDetailsRepository(),
      storage: MockStorage(),
      remoteConfigRepository: MockRemoteConfigRepository(),
      systemStatusManager: MockSystemStatusManager(),
      configMasterDataRepository: MockConfigMasterDataRepository(),
      userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
    );
    SOABloc soaBloc = SOABloc(
        soaRepository: SOARepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      soaDataApi: MockSOADataApi(),
    ));

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RecordPtpBloc>(create: (_) => recordPtpBloc),
          BlocProvider<SOABloc>(create: (_) => soaBloc),
        ],
        child: ViewSOAScreen(
          contractNo: "1005738",
          empCode: "8619693261",
          contractType: kAutofin,
          webViewUrl: "https://www.google.com",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    final submitButton = find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });*/
}

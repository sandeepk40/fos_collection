import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/view_soa_screen.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_bloc.dart";
import "package:fos_collection/features/common/soa/component/widget/soa_widget.dart";
import "package:fos_collection/features/common/soa/data/repository_impl/soa_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:webview_flutter/webview_flutter.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../disposition/record_ptp/mock_data/mock_view_soa_data.dart";
import "../../../../payment/mock_data/mock_collect_payment_remote_data_source.dart";

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockRemoteConfigRepository extends Mock
    implements RemoteConfigRepository {}

void main() {
  late FileHandler fileHandler;
  late MockOutboundSyncEventDBSourceImpl mockDBSource;
  late MockCloudUploadRepository mockCloudUploadRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    WebViewPlatform.instance = MockWebViewPlatform();
    mockDBSource = MockOutboundSyncEventDBSourceImpl();
    fileHandler = MockFileHandler(fileSystem: FileSystem());
    mockCloudUploadRepository = MockCloudUploadRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
  });

  testWidgets("View Soa Screen Initial State", (WidgetTester tester) async {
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
    final mockRemoteConfigRepository = MockRemoteConfigRepository();

    RecordPtpBloc recordPtpBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        masterDataRepositoryObj: MockPTPMOMMasterDataRepository(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        unDepositedPaymentsRepository: MockUnDepositedPaymentsRepository(),
        accountDetailsRepository: MockAccountDetailsRepository(),
        storage: MockStorage(),
        remoteConfigRepository: mockRemoteConfigRepository,
        systemStatusManager: MockSystemStatusManager(),
        configMasterDataRepository: MockConfigMasterDataRepository(),
        userLocationDbDataSourceImpl: MockUserLocationDbDataSourceImpl(),
        remoteConfigRepository: MockRemoteConfigRepository());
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
  });
}

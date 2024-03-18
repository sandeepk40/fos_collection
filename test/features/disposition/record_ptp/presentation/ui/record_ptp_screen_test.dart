import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_disposition_data_db.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/Isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud%20_upload_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../account_details/mock_data/mock_account_details_remote_data_source.dart";
import "../../../../account_details/presentation/ui/components/account_details_screen_widget_test.dart";
import "../../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../deposition/bank_branch_deposition/mock_data/mock_bank_branch_deposition_remote_data_source.dart";
import "../../mock_data/mock_ptp_record_remote_data_source.dart";
import "../bloc/record_ptp_mom_bloc_test.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";

class MockBuildContext extends Mock implements BuildContext {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockIsolateOutboundSyncManager extends Mock
    implements IsolateOutboundSyncManager {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockCloudUploadRepository extends Mock implements CloudUploadRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockPTPMOMMasterDataDBSource extends Mock
    implements PTPMOMMasterDataDBSource {
  @override
  List<PTPMOMConfigCollectionsDataDB> getConfigCollectionsData() {
    // TODO: implement getConfigCollectionsData
    throw UnimplementedError();
  }

  @override
  List<PTPMOMDispositionDataDB> getDispositionData() {
    return [];
  }

  @override
  bool storeConfigCollectionsData(
      List<PTPMOMConfigCollectionsDataDB> configCollectionsDb) {
    // TODO: implement storeConfigCollectionsData
    return true;
  }

  @override
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb) {
    return true;
  }

  @override
  Future<bool> updateReceiptNumbersAssigned({required String receiptNumber}) {
    // TODO: implement updateReceiptNumbersAssigned
    throw UnimplementedError();
  }
}

void main() {
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockStorage mockStorage;
  late MockConfigMasterDataRepository mockConfigMasterDataRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockPTPMOMMasterDataDBSource mockPTPMOMMasterDataDBSource;
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;

  setUpAll(() async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockPTPMOMMasterDataDBSource = MockPTPMOMMasterDataDBSource();
  });

  RecordPtpAlert successRecordPtpMomAlert = RecordPtpAlert(
      image: AppAsset.document_success,
      title: "PTP recorded successfully.",
      description: "PTP scheduled for SEP 24 Jun 2023, Wednesday");

  testWidgets("Record PTP - Loading Initial Data", (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Record PTP - Click Back Button and Ok button click",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(ValueKey(kpaymentHpa)), findsOneWidget);
    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).first),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);

    final backIcon = find.byIcon(FOSIcons.back_icon);
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle();

    final okButton = find.text("Ok");
    expect(okButton, findsOneWidget);
    await tester.tap(okButton);
    await tester.pumpAndSettle();
  });

  testWidgets("Record PTP - Click Back Button and Close button click",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(ValueKey(kpaymentHpa)), findsOneWidget);
    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).first),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.scaffold), findsOneWidget);
    await tester.pumpWidget(widget);

    final backIcon = find.byIcon(FOSIcons.back_icon);
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle();

    final closeIcon = find.byIcon(Icons.close);
    expect(closeIcon, findsOneWidget);
    await tester.tap(closeIcon);
    await tester.pumpAndSettle();
  });

  testWidgets("Record PTP - Global User", (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
          isAllocatedUser: false,
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is Promise To Pay",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(ValueKey(kpaymentHpa)), findsOneWidget);
    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).first),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final dispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.dispositionWidgetKey);
    expect(dispositionDropDown, findsOneWidget);
    await tester.tap(dispositionDropDown);
    await tester.pumpAndSettle();

    final dispositionDropDownItem = find.text(kPromiseToPay).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    var amountTextField = find.byKey(RecordPTPWidgetKeys.amountWidgetKey);
    await tester.enterText(amountTextField, "40");
    expect(find.text("40"), findsOneWidget);
    await tester.pumpWidget(widget);

    var ptpDateField = find.byKey(RecordPTPWidgetKeys.ptpDateWidgetKey);
    expect(ptpDateField, findsOneWidget);
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.timeWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.addressWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final submitButton =
        find.byType(FilledButtonWidget, skipOffstage: false).first;
    expect(submitButton, findsOneWidget);
    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpMomAlert: successRecordPtpMomAlert,
        recordPtpEntity: RecordPtpEntity(isSubmitEnable: true)));
    await tester.pumpWidget(widget);

    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byKey(RecordPTPWidgetKeys.popUpWidgetKey), findsOneWidget);

    final okButton = find.text("Ok");
    expect(okButton, findsOneWidget);
    await tester.tap(okButton);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is Walk in branch",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(ValueKey(kpaymentHpa)), findsOneWidget);
    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).first),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final dispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.dispositionWidgetKey);
    expect(dispositionDropDown, findsOneWidget);
    await tester.tap(dispositionDropDown);
    await tester.pumpAndSettle();

    final dispositionDropDownItem = find.text(kPromiseToPayBranch).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    var amountTextField = find.byKey(RecordPTPWidgetKeys.amountWidgetKey);
    await tester.enterText(amountTextField, "50");
    expect(find.text("50"), findsOneWidget);
    await tester.pumpWidget(widget);

    var ptpDateField = find.byKey(RecordPTPWidgetKeys.ptpDateWidgetKey);
    expect(ptpDateField, findsOneWidget);
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final submitButton =
        find.byType(FilledButtonWidget, skipOffstage: false).first;
    expect(submitButton, findsOneWidget);
    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpMomAlert: successRecordPtpMomAlert,
        recordPtpEntity: RecordPtpEntity(isSubmitEnable: true)));
    await tester.pumpWidget(widget);

    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byKey(RecordPTPWidgetKeys.popUpWidgetKey), findsOneWidget);

    final closeIcon = find.byIcon(Icons.close);
    expect(closeIcon, findsOneWidget);
    await tester.tap(closeIcon);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is Payment done by customer",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSource mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSource();
    final MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource =
        MockAllocatedAccountSyncDBSource();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbSource);
    final PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl =
        PTPMOMMasterDataRepositoryImpl(
            dataSource: mockPTPMOMMasterDataDBSource,
            ptpMomMasterDataApi: MockPTPMOMMasterDataApi(),
            networkInfo: MockNetworkConnectivityInfo());
    final RecordPtpRepositoryManagerImpl recordPtpRepositoryManagerImpl =
        RecordPtpRepositoryManagerImpl(
            uploadRepository: MockCloudUploadRepository(),
            dataSource: MockOutboundSyncEventDBSource(),
            isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
            networkInfo: MockNetworkConnectivityInfo(),
            recordPtpMomApi: MockRecordPtpApi());
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);

    var unDepositedPaymentsRepositoryImpl = UnDepositedPaymentsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        unDepositedPaymentsApi: MockUnDepositedPaymentsApi(),
        dataSource: MockUnDepositedPaymentsDbDataSource());

    mockStorage = MockStorage();
    mockConfigMasterDataRepository = MockConfigMasterDataRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();

    RecordPtpBloc recordPtpMomBloc = RecordPtpBloc(
        recordPtpMomRepository: recordPtpRepositoryManagerImpl,
        masterDataRepositoryObj: ptpmomMasterDataRepositoryImpl,
        accountDetailsRepository: accountDetailsRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl,
        unDepositedPaymentsRepository: unDepositedPaymentsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        storage: mockStorage,
        configMasterDataRepository: mockConfigMasterDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<RecordPtpBloc>(
        create: (_) => recordPtpMomBloc,
        child: RecordPtpView(
          hpaNumber: "1234567",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(ValueKey(kpaymentHpa)), findsOneWidget);
    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).first),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final dispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.dispositionWidgetKey);
    expect(dispositionDropDown, findsOneWidget);
    await tester.tap(dispositionDropDown);
    await tester.pumpAndSettle();

    final dispositionDropDownItem = find.text(kPaymentDoneByCustomer).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Branch").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final viewSOAButton =
        find.byType(FilledButtonWidget, skipOffstage: false).first;
    expect(viewSOAButton, findsOneWidget);

    ContactNumberEntity contactEntity = ContactNumberEntity();
    contactEntity.type = kPrimaryNumber;
    contactEntity.phoneNumber = "9769576841";

    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpEntity: RecordPtpEntity(
            allocatedAccountEntity:
                AllocatedAccountEntity(contactNumberList: [contactEntity]),
            isSubmitEnable: true,
            selectDispositionEntity: DispositionDataOfflineModelEntity(
                kPaymentDoneByCustomer, "", [
              SubDispositionDataOfflineModelEntity(
                  "Branch", "", "", 0, false, false, false)
            ]))));
    await tester.pumpWidget(widget);

    // Tap on Submit button
    //await tester.tap(viewSOAButton, warnIfMissed: false);
    //await tester.pumpAndSettle();
  });
}

//void main() {
// IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // NEW
//
// Widget makeTestableWidget({Widget? child, required RecordPtpBloc bloc}) {
//   return BlocProvider<RecordPtpBloc>(
//     create: (context) => bloc,
//     child: MaterialApp(home: child),
//   );
// }
//
// late MockBuildContext mockBuildContext;
//
// setUp(() {
//   mockBuildContext = MockBuildContext();
// });
//
// testWidgets("renders RecordPtpMomInitial State", (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail
//         .when(() => bloc.state)
//         .thenReturn(RecordPtpDataState(key: UniqueKey()));
//     //act
//     await tester.pumpWidget(makeTestableWidget(
//       child: page,
//       bloc: bloc,
//     ));
//   } catch (e) {
//     debugPrint(e.toString());
//   }
//   // assert
//   //TODO 15-12 - FIX
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsNothing);
//  // expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           modeOfContact: [],
//           personContactedEntities: [],
//           dispositionEntities: [],
//           subDispositionEntities: [],
//           addressEntities: [],
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   //TODO 15-12 - FIX
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsNothing);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsNothing);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsNothing);
// });
// //TODO: Need to Work
// // testWidgets("renders PtpMomFieldChangeState State with back popup",
// //     (WidgetTester tester) async {
// //   final page = RecordPtpScreen();
// //   final bloc = RecordPtpBlocMock();
// //   try {
// //     // arrange
// //     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
// //           key: UniqueKey(),
// //           hpaNumberEntity: RecordPtpHpaSearchEntity(),
// //           modeOfContact: [],
// //           personContactedEntities: [],
// //           dispositionEntities: [],
// //           subDispositionEntities: [],
// //           addressEntities: [],
// //           contactEntities: [],
// //           haveYouSeenVehicleOptions: [],
// //           vehicleWithEntities: [],
// //           selectedVehicleImages: [],
// //           proofOfVisitEntities: [],
// //           selectedProofOfImages: [],
// //           selectedInsuranceClaimFormImages: [],
// //           selectedFIRImages: [],
// //         ));
// //     //act
// //     await tester.pumpWidget(makeTestableWidget(
// //       child: page,
// //       bloc: bloc,
// //     ));
// //   } catch (e) {
// //     debugPrint(e.toString());
// //   }
// //   // assert
// //   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
// //   await tester.tap(find.byKey(const Key("k_back_button")));
// //   await tester.pump();
// //   // k_back_button
// //   expect(
// //       find.byKey(const Key("k_DialogBoxWidget_OnBackPress")), findsOneWidget);
// // });
//
// testWidgets("renders PtpMomFieldChangeState State with Submit Success",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           modeOfContact: [],
//           personContactedEntities: [],
//           dispositionEntities: [],
//           subDispositionEntities: [],
//           addressEntities: [],
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
//         ));
//     bloc_test.whenListen(
//         bloc,
//         Stream.fromIterable([
//           RecordPtpDataState(
//             key: UniqueKey(),
//             modeOfContact: [],
//             personContactedEntities: [],
//             dispositionEntities: [],
//             subDispositionEntities: [],
//             addressEntities: [],
//             contactEntities: [],
//             haveYouSeenVehicleOptions: [],
//             vehicleWithEntities: [],
//             selectedVehicleImages: [],
//             proofOfVisitEntities: [],
//             selectedProofOfImages: [],
//             recordPtpMomAlert:
//                 RecordPtpAlert(isSuccess: true, title: "", description: ""),
//             selectedInsuranceClaimFormImages: [],
//             selectedFIRImages: [],
//           )
//         ]));
//     //act
//     await tester.pumpWidget(makeTestableWidget(
//       child: page,
//       bloc: bloc,
//     ));
//   } catch (e) {
//     debugPrint(e.toString());
//   }
//   // assert
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   await tester.pump();
//   expect(find.byKey(const Key("k_DialogBoxWidget_OnSubmit")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with isFromLandingPage",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           subDispositionEntities: [],
//           addressEntities: [],
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with showLoader",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           subDispositionEntities: [],
//           addressEntities: [],
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           showLoader: true,
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(
//       find.byKey(const Key("k_showLoader_ImageViewWidget")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           subDispositionEntities: [],
//           addressEntities: [],
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_RecordPtpMomFields")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with kPromiseToPay Visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [], contactNumberEntity: []),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           selectDispositionEntity:
//               DispositionDataOfflineModelEntity(kPromiseToPay, "", []),
//           amount: 45.0,
//           date: DateTime.now(),
//           subDispositionEntities: [],
//           addressEntities: [ContactAddressEntity(addressLine1: "")],
//           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           selectedVehicleSeenOption: kYes,
//           vehicleWithEntities: [],
//           selectVehicleWithEntity: ConfigurationsDataCommonEntity("Customer"),
//           selectedVehicleImages: [XFile("test/resources/test_image.png")],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with kFollowUp Call",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [],
//               contactNumberEntity: [],
//               lineOfBusiness: "BFE"),
//           modeOfContact: [],
//           selectModeOfContact: kCall,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           selectDispositionEntity:
//               DispositionDataOfflineModelEntity(kFollowUp, "", []),
//           amount: 45.0,
//           date: DateTime.now(),
//           subDispositionEntities: [],
//           addressEntities: [ContactAddressEntity(addressLine1: "")],
//           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           selectedVehicleSeenOption: kYes,
//           vehicleWithEntities: [],
//           selectVehicleWithEntity: ConfigurationsDataCommonEntity("Customer"),
//           selectedVehicleImages: [XFile("test/resources/test_image.png")],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with kCustomerNonContactble Call",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [], contactNumberEntity: []),
//           modeOfContact: [],
//           selectModeOfContact: kCall,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           selectDispositionEntity: DispositionDataOfflineModelEntity(
//               kCustomerNonContactble, "", []),
//           date: DateTime.now(),
//           subDispositionEntities: [],
//           selectSubDispositionEntity:
//               SubDispositionDataOfflineModelEntity("Wrong number", "", kCall),
//           addressEntities: [],
//           contactEntities: [],
//           selectContactEntity: ContactNumberEntity(phoneNumber: ""),
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with kCustomerNonContactable Visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [], contactNumberEntity: []),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           selectDispositionEntity: DispositionDataOfflineModelEntity(
//               kCustomerNonContactble, "", []),
//           date: DateTime.now(),
//           subDispositionEntities: [
//             SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth)
//           ],
//           selectSubDispositionEntity:
//               SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth),
//           addressEntities: [],
//           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with haveYouSeenInsuranceClaimForm Visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [], contactNumberEntity: []),
//           modeOfContact: [],
//           selectModeOfContact: kVisit,
//           personContactedEntities: [],
//           selectPersonContactedEntity:
//               ConfigurationsDataCommonEntity(kWillNotPay),
//           dispositionEntities: [],
//           selectDispositionEntity:
//               DispositionDataOfflineModelEntity(kWillNotPay, "", []),
//           date: DateTime.now(),
//           subDispositionEntities: [
//             SubDispositionDataOfflineModelEntity(kDoorLocked, "", kBoth)
//           ],
//           selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
//               kInsuranceClaimPending, "", kBoth),
//           addressEntities: [],
//           selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//           contactEntities: [],
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [ConfigurationsDataCommonEntity("Customer")],
//           selectedVehicleImages: [XFile("test/resources/test_image.png")],
//           proofOfVisitEntities: [],
//           selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [
//             XFile("test/resources/test_image.png")
//           ],
//           selectedSeenInsuranceClaimOption: kYes,
//           isRequestForSupervisorVisit: true,
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with DeathCertificate Visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//         key: UniqueKey(),
//         hpaNumberEntity: RecordPtpHpaSearchEntity(
//             contactAddressEntity: [], contactNumberEntity: []),
//         modeOfContact: [],
//         selectModeOfContact: kVisit,
//         personContactedEntities: [],
//         selectPersonContactedEntity:
//             ConfigurationsDataCommonEntity("Office Staff"),
//         dispositionEntities: [],
//         selectDispositionEntity:
//             DispositionDataOfflineModelEntity(kCanNotPay, "", []),
//         date: DateTime.now(),
//         subDispositionEntities: [
//           SubDispositionDataOfflineModelEntity(kCustomerExpired, "", kBoth)
//         ],
//         selectSubDispositionEntity:
//             SubDispositionDataOfflineModelEntity(kCustomerExpired, "", kBoth),
//         addressEntities: [],
//         selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//         contactEntities: [],
//         haveYouSeenVehicleOptions: [],
//         vehicleWithEntities: [ConfigurationsDataCommonEntity("Customer")],
//         selectedVehicleImages: [XFile("test/resources/test_image.png")],
//         proofOfVisitEntities: [],
//         selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
//         selectedProofOfImages: [],
//         selectedInsuranceClaimFormImages: [
//           XFile("test/resources/test_image.png")
//         ],
//         selectedFIRImages: [],
//         selectedDeathCertificateImages: [
//           XFile("test/resources/test_image.png")
//         ]));
//     //act
//     await tester.pumpWidget(makeTestableWidget(
//       child: page,
//       bloc: bloc,
//     ));
//   } catch (e) {
//     debugPrint(e.toString());
//   }
//   // assert
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets("renders PtpMomFieldChangeState State with FIR Visit",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//         key: UniqueKey(),
//         hpaNumberEntity: RecordPtpHpaSearchEntity(
//             contactAddressEntity: [], contactNumberEntity: []),
//         modeOfContact: [],
//         selectModeOfContact: kVisit,
//         personContactedEntities: [],
//         selectPersonContactedEntity: ConfigurationsDataCommonEntity(
//             "Customer Relative / Friend/ Other"),
//         dispositionEntities: [],
//         selectDispositionEntity:
//             DispositionDataOfflineModelEntity(kCanNotPay, "", []),
//         date: DateTime.now(),
//         subDispositionEntities: [
//           SubDispositionDataOfflineModelEntity(kVehicleTheftStolen, "", kBoth)
//         ],
//         selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
//             kVehicleTheftStolen, "", kBoth),
//         addressEntities: [],
//         selectAddressEntity: ContactAddressEntity(addressLine1: ""),
//         contactEntities: [],
//         haveYouSeenVehicleOptions: [],
//         vehicleWithEntities: [],
//         selectedVehicleImages: [],
//         proofOfVisitEntities: [],
//         selectProofOfVisitEntity: ConfigurationsDataCommonEntity(kOther),
//         selectedProofOfImages: [],
//         selectedInsuranceClaimFormImages: [],
//         selectedSeenFIROption: kYes,
//         selectedFIRImages: [XFile("test/resources/test_image.png")]));
//     //act
//     await tester.pumpWidget(makeTestableWidget(
//       child: page,
//       bloc: bloc,
//     ));
//   } catch (e) {
//     debugPrint(e.toString());
//   }
//   // assert
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with Show BottomSheet Customer Contact Call",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//           key: UniqueKey(),
//           hpaNumberEntity: RecordPtpHpaSearchEntity(
//               contactAddressEntity: [],
//               contactNumberEntity: [
//                 ContactNumberEntity(
//                     phoneNumber: "1234567890", type: kAlternateNumber)
//               ]),
//           modeOfContact: [],
//           selectModeOfContact: kCall,
//           personContactedEntities: [],
//           dispositionEntities: [],
//           selectDispositionEntity: DispositionDataOfflineModelEntity(
//               kCustomerNonContactble, "", []),
//           date: DateTime.now(),
//           subDispositionEntities: [],
//           selectSubDispositionEntity:
//               SubDispositionDataOfflineModelEntity("Wrong number", "", kCall),
//           addressEntities: [],
//           contactEntities: [],
//           selectContactEntity: ContactNumberEntity(
//               phoneNumber: "1234567890", type: kAlternateNumber),
//           haveYouSeenVehicleOptions: [],
//           vehicleWithEntities: [],
//           selectedVehicleImages: [],
//           proofOfVisitEntities: [],
//           selectedProofOfImages: [],
//           selectedInsuranceClaimFormImages: [],
//           selectedFIRImages: [],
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
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
//
//   await tester.tap(find.byType(ContactNumberWidget));
//   await tester.pumpAndSettle();
//
//   // Assert
//   verifyNever(() => showModalBottomSheet(
//         context: mockBuildContext,
//         builder: (context) {
//           return FcContactMobileWidget(
//             listContactEntity: [
//               ContactNumberEntity(
//                   phoneNumber: "1234567890", type: kAlternateNumber)
//             ],
//             onTapContactItem: (selectedAddress) {},
//           );
//         },
//       )).called(0);
// });
//
// testWidgets(
//     "renders PtpMomFieldChangeState State with Show BottomSheet Customer Address Call",
//     (WidgetTester tester) async {
//   final page = RecordPtpScreen();
//   final bloc = RecordPtpBlocMock();
//
//   ContactAddressEntity contactAddressEntity = ContactAddressEntity(
//       addressLine1: "971",
//       addressLine2: "78",
//       city: "Abc",
//       state: "def",
//       type: kOfficeAddressType);
//
//   try {
//     // arrange
//     mocktail.when(() => bloc.state).thenReturn(RecordPtpDataState(
//         key: UniqueKey(),
//         hpaNumberEntity: RecordPtpHpaSearchEntity(
//             contactAddressEntity: [contactAddressEntity],
//             contactNumberEntity: []),
//         modeOfContact: [],
//         selectModeOfContact: kCall,
//         personContactedEntities: [],
//         dispositionEntities: [
//           DispositionDataOfflineModelEntity(kPromiseToPay, "", [])
//         ],
//         selectDispositionEntity:
//             DispositionDataOfflineModelEntity(kPromiseToPay, "", []),
//         date: DateTime.now(),
//         time: "8:00 AM",
//         subDispositionEntities: [],
//         addressEntities: [],
//         selectAddressEntity: contactAddressEntity,
//         amount: 45.0,
//         comments: "Testing"));
//     //act
//     await tester.pumpWidget(makeTestableWidget(
//       child: page,
//       bloc: bloc,
//     ));
//   } catch (e) {
//     debugPrint(e.toString());
//   }
//   // assert
//   expect(find.byKey(const Key("k_record_ptp_mom_scaffold")), findsOneWidget);
//   expect(find.byKey(const Key("k_HpaNumberWidget")), findsOneWidget);
//   expect(find.byKey(const Key("k_ModeOfContactWidget")), findsOneWidget);
//
//   await tester.tap(find.byType(AddressWidget));
//   await tester.pumpAndSettle();
//
//   verifyNever(() => showModalBottomSheet(
//         context: mockBuildContext,
//         builder: (context) {
//           return FcContactAddressWidget(
//             listAdressEntity: [contactAddressEntity],
//             onTapAddressItem: (selectedAddress) {},
//           );
//         },
//       )).called(0);
// });
//}

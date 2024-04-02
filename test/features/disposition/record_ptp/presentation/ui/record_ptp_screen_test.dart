import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/ptp_mom_config_collections_data_db.dart";
import "package:database/collection/data_sync/tables/ptp_mom_disposition_data_db.dart";
import "package:database/collection/undeposited_payments/tables/undeposited_payments_db.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/bottom_sheet_dropdown_widget.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/undeposited_payments_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud_upload_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../account_details/mock_data/mock_account_details_remote_data_source.dart";
import "../../../../account_details/presentation/ui/components/account_details_screen_widget_test.dart";
import "../../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../deposition/bank_branch_deposition/mock_data/mock_bank_branch_deposition_remote_data_source.dart";
import "../../../../deposition/unbatched_deposition/mock_data/mock_unbatched_deposition_api.dart";
import "../../mock_data/mock_ptp_record_remote_data_source.dart";
import "../bloc/record_ptp_mom_bloc_test.dart";

class MockBuildContext extends Mock implements BuildContext {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {
  @override
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate}) {
    return Future.value(true);
  }
}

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

  @override
  Future<bool> isInternetAvailable() async {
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

class MockRecordPtpSystemStatusManagerData extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

class MockRecordPtpSystemStatusManagerDataWithOption extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.autoTimeZone];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

class FakeUnDepositedPaymentdDB extends Fake implements UnDepositedPaymentsDB {}

void main() {
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockStorage mockStorage;
  late MockConfigMasterDataRepository mockConfigMasterDataRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockPTPMOMMasterDataDBSource mockPTPMOMMasterDataDBSource;
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;
  late MockRecordPtpScreenActions mockActions;

  setUpAll(() async {
    registerFallbackValue(FakeUnDepositedPaymentdDB());
    mockAccountDetailsApi = MockAccountDetailsApi();
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockPTPMOMMasterDataDBSource = MockPTPMOMMasterDataDBSource();
    mockActions = MockRecordPtpScreenActions();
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
          recordPtpScreenActions: mockActions,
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
    await tester.tap(viewSOAButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is CustomerNonContactable , subDisposition is Wrong contact number and restrictions is not null",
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
        systemStatusManager: MockRecordPtpSystemStatusManagerDataWithOption(),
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

    final dispositionDropDownItem = find.text(kCustomerNonContactble).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Wrong contact number").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    final contactNumberWidget =
        find.byKey(RecordPTPWidgetKeys.contactNumberWidgetKey);
    expect(contactNumberWidget, findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheetDropDownWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final bottomSheetTap =
        find.byKey(RecordPTPWidgetKeys.bottomSheetContactNumberWidgetKey);
    expect(bottomSheetTap, findsOneWidget);
    await tester.tap(bottomSheetTap);
    await tester.pumpAndSettle();

    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final contactItemTapped = find
        .byKey(RecordPTPWidgetKeys.contactNumberListItemTappedWidgetKey)
        .first;
    expect(contactItemTapped, findsOneWidget);
    await tester.tap(contactItemTapped);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is CustomerNonContactable , subDisposition is Wrong contact number",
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
        systemStatusManager: MockRecordPtpSystemStatusManagerData(),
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

    final dispositionDropDownItem = find.text(kCustomerNonContactble).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Wrong contact number").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    final contactNumberWidget =
        find.byKey(RecordPTPWidgetKeys.contactNumberWidgetKey);
    expect(contactNumberWidget, findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheetDropDownWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final bottomSheetTap =
        find.byKey(RecordPTPWidgetKeys.bottomSheetContactNumberWidgetKey);
    expect(bottomSheetTap, findsOneWidget);
    await tester.tap(bottomSheetTap);
    await tester.pumpAndSettle();

    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final contactItemTapped = find
        .byKey(RecordPTPWidgetKeys.contactNumberListItemTappedWidgetKey)
        .first;
    expect(contactItemTapped, findsOneWidget);
    await tester.tap(contactItemTapped);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final submitButton =
        find.byType(FilledButtonWidget, skipOffstage: false).first;
    expect(submitButton, findsOneWidget);

    ContactNumberEntity contactEntity = ContactNumberEntity();
    contactEntity.type = kPrimaryNumber;
    contactEntity.phoneNumber = "9769576841";
    contactEntity.isInvalidContactNumber = true;

    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpEntity: RecordPtpEntity(
            allocatedAccountEntity:
                AllocatedAccountEntity(contactNumberList: [contactEntity]),
            selectedPhoneIndex: 1,
            isSubmitEnable: true,
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kCustomerNonContactble, "", [
              SubDispositionDataOfflineModelEntity("Wrong contact number",
                  "CNC_WRONG_NO", "", 0, false, false, false)
            ]))));
    await tester.pumpWidget(widget);

    // Tap on Submit button
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(find.byKey(RecordPTPWidgetKeys.popUpWidgetKey), findsOneWidget);

    final closeIcon = find.byIcon(Icons.close);
    expect(closeIcon, findsOneWidget);
    await tester.tap(closeIcon);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is Cannot Pay, contract status is DL, repoStatus is R",
      (WidgetTester tester) async {
    mockAccountDetailsApi = MockAccountDetailsApi();
    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();
    final MockAllocatedAccountsDbSourceWithContractStatus
        mockAllocatedAccountsDbSource =
        MockAllocatedAccountsDbSourceWithContractStatus();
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

    final dispositionDropDownItem = find.text(kCanNotPay).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Customer in jail").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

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
      "Record PTP - Mode of contact is CALL , disposition is CanNot Pay and check RestrictionType is autoTimeZone",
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
        systemStatusManager: MockRecordPtpSystemStatusManagerDataWithOption(),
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

    final dispositionDropDownItem = find.text(kCanNotPay).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Customer in jail").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final submitButton =
        find.byType(FilledButtonWidget, skipOffstage: false).first;
    expect(submitButton, findsOneWidget);

    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpMomAlert: successRecordPtpMomAlert,
        recordPtpEntity: RecordPtpEntity(isSubmitEnable: true)));
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.popUpWidgetKey), findsOneWidget);
  });

  testWidgets(
      "Record PTP - Mode of contact is CALL and disposition is Send Payment link",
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
          recordPtpScreenActions: mockActions,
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

    final dispositionDropDownItem = find.text(kSendPaymentLink).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Quick pay").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    final proceedButton = find.byType(FilledButtonWidget).first;
    expect(proceedButton, findsOneWidget);

    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpEntity: RecordPtpEntity(
            isSubmitEnable: true,
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kSendPaymentLink, "", [
              SubDispositionDataOfflineModelEntity(
                  "Quick pay", "", "", 0, false, false, false)
            ]))));
    await tester.pumpWidget(widget);

    // Tap on Submit button
    await tester.tap(proceedButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Record PTP - Mode of contact is Visit and disposition is Collect Payment",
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
          recordPtpScreenActions: mockActions,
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
          matching: find.byType(Radio<String>).last),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final dispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.dispositionWidgetKey);
    expect(dispositionDropDown, findsOneWidget);
    await tester.tap(dispositionDropDown);
    await tester.pumpAndSettle();

    final dispositionDropDownItem = find.text(kCollectPayment).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Cash").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    expect(find.byKey(RecordPTPWidgetKeys.commentsWidgetKey), findsOneWidget);
    await tester.pumpWidget(widget);

    expect(find.byKey(RecordPTPWidgetKeys.haveYouSeenVehicleWidgetKey),
        findsOneWidget);
    await tester.pumpWidget(widget);

    expect(
        find.byKey(RecordPTPWidgetKeys.modeOfContactWidgetKey), findsOneWidget);
    await tester.tap(
      find.descendant(
          of: find.byType(RadioButtonWidget),
          matching: find.byType(Radio<String>).last),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final proceedButton = find.byType(FilledButtonWidget).first;
    expect(proceedButton, findsOneWidget);

    recordPtpMomBloc.emit(RecordPtpDataState(
        collectPaymentScreenNavigation: true,
        recordPtpEntity: RecordPtpEntity(
            isSubmitEnable: true,
            selectDispositionEntity: DispositionDataOfflineModelEntity(
                kCollectPayment, "", [
              SubDispositionDataOfflineModelEntity(
                  "Cash", "", "", 0, false, false, false)
            ]))));
    await tester.pumpWidget(widget);
  });

  testWidgets(
      "Record PTP - Mode of contact is Visit and disposition is Collect Payment with Un Deposited Payment",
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
        unDepositedPaymentsApi: MockUnDepositedPayments(),
        dataSource: MockUnDepositedPaymentsDB());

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
          recordPtpScreenActions: mockActions,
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
          matching: find.byType(Radio<String>).last),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    final dispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.dispositionWidgetKey);
    expect(dispositionDropDown, findsOneWidget);
    await tester.tap(dispositionDropDown);
    await tester.pumpAndSettle();

    final dispositionDropDownItem = find.text(kCollectPayment).last;
    await tester.tap(dispositionDropDownItem);
    await tester.pumpAndSettle();

    final subDispositionDropDown =
        find.byKey(RecordPTPWidgetKeys.subDispositionWidgetKey);
    expect(subDispositionDropDown, findsOneWidget);
    await tester.tap(subDispositionDropDown);
    await tester.pumpAndSettle();

    final subDispositionDropDownItem = find.text("Cash").last;
    await tester.tap(subDispositionDropDownItem);
    await tester.pumpAndSettle();

    recordPtpMomBloc.emit(RecordPtpDataState(
        recordPtpEntity: RecordPtpEntity(
            isSubmitEnable: true,
            selectDispositionEntity:
                DispositionDataOfflineModelEntity(kCollectPayment, "", [
              SubDispositionDataOfflineModelEntity(
                  "Cash", "COLLPAY_DD", "", 0, false, false, false)
            ]))));
    await tester.pumpWidget(widget);
  });
}

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/search_widget_component.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/cloud_upload_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_manager_impl.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:fos_collection/features/payment/presentation/ui/components/denomination_widget.dart";
import "package:fos_collection/features/payment/presentation/ui/components/transaction_widget.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/view_soa_screen_test.dart";
import "../../../mock_data/mock_collect_payment_remote_data_source.dart";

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

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {}

class MockFileHandler extends Mock implements FileHandler {}

class MockOutboundSyncEventDBSourceImpl extends Mock
    implements OutboundSyncEventDBSourceImpl {}

class MockPTPMOMMasterDataDBSourceImpl extends Mock
    implements PTPMOMMasterDataDBSourceImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockMasterDatabaseConnectorImpl extends Mock
    implements MasterDatabaseConnectorImpl {
  @override
  BankMasterDB queryBankInBankMaster({required String neftCode}) {
    return BankMasterDB("1233434566",
        bankBranch: "SaroorNagar Branch",
        bankBranchCode: "12345",
        bankName: "ICICI Bank",
        neftCode: "54243");
  }
}

class MockCloudUploadRepository extends Mock implements CloudUploadRepository {}

class MockIsolateOutboundSyncManager extends Mock
    implements IsolateOutboundSyncManager {
  @override
  void startOutboundSyncScheduler() {}
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late PaymentRepositoryManagerImpl paymentRepositoryImpl;
  late RecordPtpRepositoryManagerImpl recordPtpRepositoryImpl;
  late RecordPtpEntity recordPtpEntity;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCollectPaymentApi mockCollectPaymentApi;
  late MockPTPMOMMasterDataApi mockPTPMOMMasterDataApi;

  late MockFileHandler mockFileHandler;
  late OutboundSyncEventDBSource dataSource;
  late PTPMOMMasterDataRepositoryImpl ptpmomMasterDataRepositoryImpl;
  late PTPMOMMasterDataDBSource ptpmomMasterDataDBSource;
  late MockMasterDatabaseConnectorImpl mockMasterDatabaseConnectorImpl;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockRemoteConfigRepository mockRemoteConfigRepository;

  MasterConfig.paymentDropdown.autoFinTransactionList = [
    NestedConfigDropdown(value: "Installment amount"),
    NestedConfigDropdown(value: "AIC"),
    NestedConfigDropdown(value: "Legal charges"),
    NestedConfigDropdown(value: "Cheque return charges"),
    NestedConfigDropdown(value: "Vehicle release charges"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];
  MasterConfig.paymentDropdown.finOneTransactionList = [
    NestedConfigDropdown(value: "Total overdue amount"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];

  void sourceOfFund() {
    MasterConfig.dataConfig.souceOfFund = [
      NestedConfigDropdown(
          code: "4", value: "Savings from salary ~ SAVINGS_FROM_SALARY"),
      NestedConfigDropdown(
          code: "3",
          value:
              "Savings from Business and profession income ~ SAVINGS_FROM_BUSINESS_PROFESSION_INCOME"),
      NestedConfigDropdown(
          code: "2",
          value: "Savings from Agriculture income ~ SAVINGS_FROM_AGRI_INCOME"),
      NestedConfigDropdown(value: "Sale of assets ~ SALE_OF_ASSET"),
      NestedConfigDropdown(
          code: "1",
          value:
              "Borrowing from employer/bank/FI’s ~ BORROW_FROM_EMPLOYER_BANK_FIS")
    ];
  }

  setUpAll(() {
    sourceOfFund();
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockCollectPaymentApi = MockCollectPaymentApi();
    mockRecordPtpApi = MockRecordPtpApi();
    mockPTPMOMMasterDataApi = MockPTPMOMMasterDataApi();
    mockFileHandler = MockFileHandler();
    mockMasterDatabaseConnectorImpl = MockMasterDatabaseConnectorImpl();
    dataSource = MockOutboundSyncEventDBSourceImpl();
    ptpmomMasterDataDBSource = MockPTPMOMMasterDataDBSourceImpl();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockRemoteConfigRepository = MockRemoteConfigRepository();
    ptpmomMasterDataRepositoryImpl = PTPMOMMasterDataRepositoryImpl(
        dataSource: ptpmomMasterDataDBSource,
        networkInfo: MockNetworkConnectivityInfo(),
        ptpMomMasterDataApi: mockPTPMOMMasterDataApi);
    paymentRepositoryImpl = PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      paymentApi: mockCollectPaymentApi,
      dataSource: dataSource,
      recordPtpApi: mockRecordPtpApi,
      masterDataRepository: ptpmomMasterDataRepositoryImpl,
      masterDatabaseConnector: mockMasterDatabaseConnectorImpl,
      accountSyncDb: MockAllocatedAccountSyncDBSource(),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    recordPtpRepositoryImpl = RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      fileHandler: mockFileHandler,
      recordPtpMomApi: mockRecordPtpApi,
      dataSource: dataSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    recordPtpEntity = RecordPtpEntity();
    recordPtpEntity.allocatedAccountEntity = AllocatedAccountEntity(
        amount: "100",
        totalOverdue: 1000.00,
        loanAccountNumber: "123456575",
        accountType: kAutofin,
        contactNumberList: [
          ContactNumberEntity(
              isInvalidContactNumber: true,
              type: kPrimaryNumber,
              phoneNumber: "123457891",
              isUnverified: false,
              id: 1)
        ]);
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kCheque, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
  });

  testWidgets("Collect Payment Screen - Initial Setup",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(SearchWidgetComponent), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - PaymentOverDueInfoTappedEvent",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(find.byIcon(FOSIcons.info_blue), warnIfMissed: false);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(OverDueDetailWidget), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - TransactionListEvent Add",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    await tester.tap(
        find.byKey(ValueKey("addNewDenominationItem"), skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.text("Transaction type"), findsWidgets);
  });

  testWidgets(
      "Collect Payment Screen - TransactionListEvent delete confirmation alert",
      (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.tap(
        find.byKey(ValueKey("addNewDenominationItem"), skipOffstage: false));
    await tester.pumpAndSettle();
    await tester
        .tap(find.byKey(ValueKey("k_delete_button"), skipOffstage: false));
    await tester.pumpAndSettle();
    expect(
        find.byKey(ValueKey("k_DialogBoxWidget_OnBackPress")), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - SubDisposition Cash",
      (WidgetTester tester) async {
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kCash, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(DenominationWidget), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - SubDisposition DD",
      (WidgetTester tester) async {
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kDD, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(TransactionWidget), findsOneWidget);
    expect(find.byType(DDChequeInstrumentDetailsWidgets), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - Select Contact Number",
      (WidgetTester tester) async {
    recordPtpEntity.isContactUnverified = false;
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kCash, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(DenominationWidget), findsOneWidget);
    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();
  });

  testWidgets("Collect Payment Screen - Verify IFSC code",
      (WidgetTester tester) async {
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kCheque, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    //enter IFSC code as 12345678901
    await tester.enterText(
        find.byType(OutlinedTextFieldWidgetWithLoader), "12345678901");
    await tester.pumpAndSettle();
    expect(find.text("ICICI Bank SaroorNagar Branch"), findsOneWidget);
  });

  testWidgets("Collect Payment Screen - Submit Payment - Cash",
      (WidgetTester tester) async {
    MasterConfig.paymentDropdown.denominationsList = [
      "500",
      "200",
      "100",
      "50",
      "20",
      "10",
      "5",
      "2",
      "1"
    ];
    recordPtpEntity.selectSubDispositionEntity =
        SubDispositionDataOfflineModelEntity(
            kCash, "CNC_NT_ANS_CALL", "Call", 0, false, false, false);
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        recordPtpMomRepository: recordPtpRepositoryImpl,
        remoteConfigRepository: mockRemoteConfigRepository);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ContactNumbersWidget), findsOneWidget);

    //tap contactNumber Input widget to select contact.
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    //tap and select contact from contactNumbers BottomSheet
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(DenominationWidget), findsOneWidget);

    //enter text for denomination count as 2
    await tester.enterText(find.byKey(ValueKey("k_denomination_count0")), "2");
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButtonWidget, skipOffstage: false));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    //expect(find.byKey(ValueKey("k_DialogBoxWidget_OnSubmit")), findsOneWidget);
  });
}

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/services/data/respository_impl/remote_config_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_manager_impl.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../../disposition/record_ptp/presentation/ui/view_soa_screen_test.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";

class CollectPaymentBlocMock
    extends bloc_test.MockBloc<CollectPaymentEvent, CollectPaymentDataState>
    implements CollectPaymentBloc {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

class MockInternetConnection extends Mock implements InternetConnection {
  @override
  Future<bool> get hasInternetAccess async {
    return true;
  }
}

class MockUserInfoRepository extends Mock implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() {
    return Future.value(UserInfoEntity());
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {
  @override
  AllocatedAccountEntity? fetchAccountForSelectedHPA(String? hpaNumber) {
    // TODO: implement fetchAccountForSelectedHPA
    throw UnimplementedError();
  }

  @override
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel) {
    // TODO: implement fetchAllocatedAccounts
    throw UnimplementedError();
  }

  @override
  Future<void> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    // TODO: implement updateAllocatedAccounts
    return Future.value(true);
  }
}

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

class MockAllocatedAccountSyncDBSource implements AllocatedAccountSyncDBSource {
  @override
  Future<bool> addPaymentHistory(
      {required AllocatedAccountDB allocatedAccount,
      required PaymentHistoryDB paymentHistoryDB}) {
    // TODO: implement addPaymentHistory
    return Future.value(true);
  }

  @override
  Future<bool> isAllocationAvailable({required String hpaNumber}) {
    return Future.value(true);
  }

  @override
  Future<bool> clearAllocatedAccountsOldThan(DateTime date) {
    // TODO: implement clearAllocatedAccountsOldThan
    throw UnimplementedError();
  }

  @override
  void close() {
    // TODO: implement close
  }

  @override
  AllocatedAccountDB? findAllocatedAccount(String hpaNumber) {
    // TODO: implement findAllocatedAccount
    return AllocatedAccountDB("1234567", DateTime.now());
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccounts(String query,
      [List<Object?> args = const []]) {
    // TODO: implement getAllocatedAccounts
    throw UnimplementedError();
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccountsForCalenderDate(
      DateTime calendarDate) {
    // TODO: implement getAllocatedAccountsForCalenderDate
    throw UnimplementedError();
  }

  @override
  List<String> getHPANumbersWithNoPaymentHistory() {
    // TODO: implement getHPANumbersWithNoPaymentHistory
    throw UnimplementedError();
  }

  @override
  Future<bool> storeAllocatedAccounts(List<AllocatedAccountDB> accounts) {
    // TODO: implement storeAllocatedAccounts
    throw UnimplementedError();
  }

  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    // TODO: implement updateAllocatedAccounts
    return Future.value(true);
  }

  @override
  Future<bool> updatePaymentHistory(PaymentHistoryDataDB paymentHistoryData) {
    // TODO: implement updatePaymentHistory
    throw UnimplementedError();
  }

  @override
  Future<bool> updateReceiptsPrintableFlag(
      {required bool receiptNoFlag, required String receiptNo}) {
    // TODO: implement updateReceiptsPrintableFlag
    throw UnimplementedError();
  }

  @override
  Future<bool> updatePaymentReceiptStatus(
      {required String hpaNumber,
      required bool hasError,
      required String receiptNo}) {
    // TODO: implement updatePaymentReceiptStatus
    throw UnimplementedError();
  }

  @override
  Future<bool> addAddressAllocatedAccount(
      {required String hpaNumber,
      required List<ContactAddressListDB> contactAddressListDB}) {
    // TODO: implement addAddressAllocatedAccount
    throw UnimplementedError();
  }

  @override
  int getLinkedLoanCountFromAllocatedAccountDB(String hpaNo, String clusterId) {
    // TODO: implement getLinkedLoanCountFromAllocatedAccountDB
    throw UnimplementedError();
  }

  @override
  Future<bool> addContactNumber(
      {required String hpaNumber,
      required ContactNumberListDB contactNumberListDB}) {
    // TODO: implement addContactNumber
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> storeAllocatedAccountsNew(
      List<AllocatedAccountDB> accounts) {
    // TODO: implement storeAllocatedAccountsNew
    throw UnimplementedError();
  }

  @override
  void setLogs({required Function(String p1)? logs}) {
    // TODO: implement setLogs
  }

  @override
  Future<List<int?>> getContactNumber({required String hpaNumber}) {
    // TODO: implement getContactNumber
    throw UnimplementedError();
  }

  @override
  Future<ContactNumberListDB?> getContactNumberById(
      {required String hpaNumber, required int contactId}) {
    // TODO: implement getContactNumberById
    throw UnimplementedError();
  }

  @override
  Future<bool> updateContactNumber(
      {required String hpaNumber,
      required int contactNumberId,
      required ContactNumberListDB updatedContact}) {
    // TODO: implement updateContactNumber
    throw UnimplementedError();
  }
}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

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

void newPaymentDropdownList() {
  MasterConfig.paymentDropdown.autoFinCashTransactionList = [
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
  MasterConfig.paymentDropdown.autoFinChequeTransactionList = [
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
  MasterConfig.paymentDropdown.autoFinDDTransactionList = [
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

  MasterConfig.paymentDropdown.finOneCashTransactionList = [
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
  MasterConfig.paymentDropdown.finOneChequeTransactionList = [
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
  MasterConfig.paymentDropdown.finOneDDTransactionList = [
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

  MasterConfig.paymentDropdown.finOneNonDueChequeTransactionList = [
    NestedConfigDropdown(value: "Vehicle release charges"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];
}

void oldPaymentDropdownList() {
  MasterConfig.paymentDropdown.finOneCashTransactionList = [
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
  MasterConfig.paymentDropdown.finOneChequeTransactionList = [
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
  MasterConfig.paymentDropdown.finOneDDTransactionList = [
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
}

void main() {
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUpAll(() async {
    sourceOfFund();
    TestWidgetsFlutterBinding.ensureInitialized();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
  });

  testWidgets("Collect Payment Screen Intial State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final CollectPaymentBloc accountsBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => accountsBloc,
        child: CollectPaymentScreen(),
      ),
    );

    newPaymentDropdownList();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Collect Payment Screen Intial State with old dropdown",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final CollectPaymentBloc accountsBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => accountsBloc,
        child: CollectPaymentScreen(),
      ),
    );

    oldPaymentDropdownList();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Account Type AUTOFIN",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );

    newPaymentDropdownList();
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Account Type AUTOFIN and Contract Type Bad Debt ",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());

    oldPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity: getRecordPtpBadDebtEntity(
                  type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    // collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    // collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
    //     "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Receipt Number Not found",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApiFailure(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApiFailure(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApiFailue(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepositoryFailure(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());

    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Id Deponent Not found",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApiFailure(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApiFailure(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApiFailue(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());

    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.successAlert), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Submit api Failure",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApiFailue(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.successAlert), findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Internet Not Connected",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfoNotConnected(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApiFailue(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets("renders CollectPaymentDataState State with Cheque flow",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCheque, accountType: kFinnone))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.chequeNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets(
      "renders CollectPaymentDataState State with Cheque flow with old dropdown",
      (WidgetTester tester) async {
    oldPaymentDropdownList();
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCheque, accountType: kFinnone))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.chequeNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets(
      "renders CollectPaymentDataState State with Cheque flow with old dropdown",
      (WidgetTester tester) async {
    oldPaymentDropdownList();
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCheque, accountType: kFinnone))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.chequeNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets("renders CollectPaymentDataState State with DD flow",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kDD, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.ddNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets("renders CollectPaymentDataState State with Dynamic Qr flow",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    sourceOfFund();
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kDynamicQR, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    // collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    // collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
    //     "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    // collectPaymentBloc.add(SubmitCollectPaymentEvent());
    //
    // await tester.pumpWidget(widget);
    // await tester.binding.setSurfaceSize(Size(1064, 768));
    // await tester.pumpAndSettle(const Duration(milliseconds: 400));
    //
    // expect(
    //     find.byKey(CollectPaymentWidgetKeys.dynamicQr).first, findsOneWidget);
    //
    // collectPaymentBloc.add(SubmitCollectPaymentEvent(callRecordMomApi: true));
  });

  testWidgets("Tap Total OverDue Amount Info", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kDynamicQR, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var totalOverdueAmount =
        find.byKey(CollectPaymentWidgetKeys.totalOverdueAmount).first;

    expect(totalOverdueAmount, findsOneWidget);

    await tester.tap(totalOverdueAmount, warnIfMissed: false);
    await tester.pumpAndSettle();
    collectPaymentBloc.add(PaymentOverDueInfoTappedEvent());
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Exceed Bad debt amount",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 700;
    collectPaymentBloc.paymentEntity.transactionList![0].name = kTravelDebt;

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Exceed Cheque return charges",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 700;
    collectPaymentBloc.paymentEntity.transactionList![0].name =
        kChequeReturnCharges;

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets("renders CollectPaymentDataState State with AutoFin Cheque flow",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    sourceOfFund();
    oldPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCheque, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));
    collectPaymentBloc.paymentEntity.transactionList![0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList![0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.chequeNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });

  testWidgets("Select Add and Delete transaction type",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kDynamicQR, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    var totalOverdueAmount =
        find.byKey(CollectPaymentWidgetKeys.totalOverdueAmount).first;

    expect(totalOverdueAmount, findsOneWidget);
    await tester.tap(totalOverdueAmount, warnIfMissed: false);
    await tester.pumpAndSettle();

    collectPaymentBloc.add(TransactionListEvent(
        isAdd: true,
        value: TransactionTypeData(name: "AIC", code: 0, value: 0),
        listLength: 3));
    await tester.pumpWidget(widget);
    collectPaymentBloc.add(TransactionListEvent(
        isDelete: true,
        value: TransactionTypeData(name: "AIC", code: 0, value: 0),
        listLength: 3));
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Exceed Bad debt amount",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 700;
    collectPaymentBloc.paymentEntity.transactionList![0].name = kTravelDebt;

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets(
      "renders CollectPaymentDataState State with CASH flow - Exceed Cheque return charges",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      paymentApi: MockCollectPaymentApi(),
      internetConnection: MockInternetConnection(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        paymentRepository: paymentRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager(),
        remoteConfigRepository: MockRemoteConfigRepository());
    newPaymentDropdownList();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCash, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(CollectPaymentWidgetKeys.scaffold), findsOneWidget);

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList![0].value = 700;
    collectPaymentBloc.paymentEntity.transactionList![0].name =
        kChequeReturnCharges;

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList![0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList![0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList![0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(CollectPaymentWidgetKeys.successAlert).first,
        findsOneWidget);
  });

  testWidgets("renders CollectPaymentDataState State with AutoFin Cheque flow",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSource(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );

    final PaymentRepositoryManagerImpl paymentRepositoryImpl =
        PaymentRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpApi: MockRecordPtpApi(),
      internetConnection: MockInternetConnection(),
      paymentApi: MockCollectPaymentApi(),
      masterDatabaseConnector: MockMasterDatabaseConnector(),
      masterDataRepository: MockPTPMOMMasterDataRepository(),
      dataSource: MockOutboundSyncEventDBSourceImpl(),
      fileHandler: MockFileHandler(fileSystem: FileSystem()),
      accountSyncDb: mockAllocatedAccountSyncDBSource,
      uploadRepository: MockCloudUploadRepository(),
      isolateOutboundSyncManager: MockIsolateOutboundSyncManager(),
    );
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        systemStatusManager: MockSystemStatusManager(),
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        paymentRepository: paymentRepositoryImpl,
        remoteConfigRepository: MockRemoteConfigRepository());

    oldPaymentDropdownList();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc
          ..add(InitialCollectPaymentEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: kCheque, accountType: kAutofin))),
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.contact));

    collectPaymentBloc.paymentEntity.transactionList?[0].value = 200;
    collectPaymentBloc.paymentEntity.transactionList?[0].selectedChildName =
        "MLS";

    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.transactionList));

    collectPaymentBloc.paymentEntity.denominationList?[0].value = "500";
    collectPaymentBloc.paymentEntity.denominationList?[0].quantity = 1;
    collectPaymentBloc.paymentEntity.denominationList?[0].total = 500;

    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.denominationList));

    collectPaymentBloc.paymentEntity.accountNumber = "1234567890";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.accountNumber));

    collectPaymentBloc.paymentEntity.accountHolderName = "Testing";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.accountHolderName));

    collectPaymentBloc.paymentEntity.confirmAccountNumber = "1234567890";
    collectPaymentBloc.add(
        getCollectionFieldChangeEvent(CollectPaymentEnum.confirmAccountNumber));

    collectPaymentBloc.paymentEntity.ifsc = "HDFC0004191";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ifsc));

    collectPaymentBloc.paymentEntity.chequeNumber = "123456789";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.ddChequeNumber));

    collectPaymentBloc.paymentEntity.calenderDate = "12/10/2023";
    collectPaymentBloc
        .add(getCollectionFieldChangeEvent(CollectPaymentEnum.calenderDate));

    collectPaymentBloc.add(SubmitCollectPaymentEvent());
  });
}

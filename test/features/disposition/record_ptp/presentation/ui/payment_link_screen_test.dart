import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_event.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../payment/mock_data/mock_collect_payment_remote_data_source.dart";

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
  Future<bool> addAddressAllocatedAccount(
      {required String hpaNumber,
      required List<ContactAddressListDB> contactAddressListDB}) {
    // TODO: implement addAddressAllocatedAccount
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

void main() {
  late FileHandler fileHandler;
  late MockOutboundSyncEventDBSourceImpl mockDBSource;
  late MockCloudUploadRepository mockCloudUploadRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockDBSource = MockOutboundSyncEventDBSourceImpl();
    fileHandler = MockFileHandler(fileSystem: FileSystem());
    mockCloudUploadRepository = MockCloudUploadRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
  });

  testWidgets("Collect Payment Screen Intial State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AppBarFullScreenWidget), findsOneWidget);
  });
  testWidgets("Collect Payment on info tap State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    final textField =
        find.byType(OutlinedTextFieldWidgetV2, skipOffstage: false);
    expect(textField, findsNWidgets(5));
    // Tap on Submit button
    await tester.tap(textField.first, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(OverDueDetailWidget), findsOneWidget);
    await tester.tap(textField.first, warnIfMissed: false);
  });
  testWidgets("Collect Payment select contact number tap State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    // await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
  });
  testWidgets("Collect Payment submit button tap State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    /*  expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();
*/
    final submitButton = find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
  testWidgets("Collect Payment submit button failure tap State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      allocatedAccountSyncDBSource: MockAllocatedAccountSyncDBSourceImpl(),
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApiFailure(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository(),
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
/*
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();
*/

    final submitButton = find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
}

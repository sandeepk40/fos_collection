import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connector_impl.dart";
import "package:dio/dio.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:fos_collection/core/components/custom_radio_button.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/get_statcard_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/legal_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/record_payment_print_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/accordion_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/address_list_bottom_sheet.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/contact_action_item_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_card_alert_list_item_alert_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/no_contact_number_found_bottomsheet.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
import "package:fos_collection/features/common/latlong/domain/repositories/lat_long_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/qr_data_repository.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/account_details_accordions_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_details_widget.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/services/domain/repository/battery_manager.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_request_entity.dart";
import "package:fos_collection/features/nach/domain/entities/verify_account_status_response_entity.dart";
import "package:fos_collection/features/nach/domain/repository/penny_drop_repository.dart";
import "package:fos_collection/features/nach/presentation/ui/components/nach_status_dialog_widget.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../allocated_accounts/presentation/ui/components/allocated_accounts_widget_test.dart";
import "../../../../common/account/mock_data/mock_allocated_accounts_remote_data_source.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../nach/mock_data/mock_bank_account_remote_data_source.dart";
import "../../../mock_data/mock_account_details_remote_data_source.dart"
    as account_details;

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

class MockUserInfoDataDBSourceImpl extends Mock
    implements UserAccountDatabaseConnectorImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {
  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    return Future.value(true);
  }
}

class MockLatLongRepository extends Mock implements LatLongRepository {}

class MockLegalHistoryRepository extends Mock
    implements LegalHistoryRepository {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockRecordPaymentPrintRepository extends Mock
    implements RecordPaymentPrintRepository {}

class MockGetStatCardRepository extends Mock implements GetStatCardRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}
class MockRemoteConfigRepository extends Mock implements RemoteConfigRepository{}

class MockPennyDropRepository extends Mock implements PennyDropRepository {
  @override
  Future<Result<VerifyBankAccountStatusResponseEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestEntity requestEntity}) {
    return Future.value(
      Success(
        VerifyBankAccountStatusResponseEntity(),
      ),
    );
  }
}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

class MockBatteryManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus {
    return Future.value(BatteryLevelStatus.healthy);
  }
}

class MockWarningBatteryManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus {
    return Future.value(BatteryLevelStatus.warning);
  }
}

class MockDangerBatteryManager extends Mock implements BatteryManager {
  @override
  Future<BatteryLevelStatus> get getBatteryStatus {
    return Future.value(BatteryLevelStatus.danger);
  }
}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockQrDataRepository extends Mock implements QrDataRepository {}

void main() async {
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late account_details.MockAccountDetailsApi mockAccountDetailsApi;
  late account_details.MockAccountDetailsFailureApi
      mockAccountDetailsFailureApi;
  late account_details.MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  final String hpaNumber = "1234";
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late UserAccountDatabaseConnector userInfoDataDBSource;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;
  late MockRecordPaymentPrintRepository mockRecordPaymentPrintRepository;
  late MockGetStatCardRepository mockGetStatCardRepository;
  late MockNavigatorObserver mockNavigatorObserver;
  late MockBatteryManager mockBatteryManager;
  late MockQrDataRepository mockQrDataRepository;
  late UserSessionInfo userSessionInfo;
  late MockRemoteConfigRepository mockRemoteConfigRepository;

  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: account_details.MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: account_details.MockCallStatusApi()),
      allocatedAccountsRepository: MockAllocatedAccountsRepository());
  late MockLatLongRepository mockLatLongRepository;
  late MockLegalHistoryRepository mockLegalHistoryRepository;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();

    VisibilityDetectorController.instance.updateInterval = Duration.zero;

    mockAccountDetailsApi = account_details.MockAccountDetailsApi();
    mockAccountDetailsFailureApi =
        account_details.MockAccountDetailsFailureApi();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockPaymentHistoryApi = account_details.MockPaymentHistoryApi();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockResendReceiptRepository = MockResendReceiptRepository();
    mockLatLongRepository = MockLatLongRepository();
    mockLegalHistoryRepository = MockLegalHistoryRepository();
    mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl();
    mockRecordPaymentPrintRepository = MockRecordPaymentPrintRepository();
    mockGetStatCardRepository = MockGetStatCardRepository();
    mockBatteryManager = MockBatteryManager();
    mockQrDataRepository = MockQrDataRepository();
    userSessionInfo = UserSessionInfo();
    mockRemoteConfigRepository = MockRemoteConfigRepository();

    userSessionInfo.userInfoEntity = UserInfoEntity(mobileNo: "9876543211");

    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    userInfoDataDBSource = MockUserInfoDataDBSourceImpl();
    accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistoryApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);
  });

  AccountDetailsBloc getAccountDetailsBloc() {
    return AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
        getStatCardRepository: mockGetStatCardRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        batteryManager: mockBatteryManager,
        qrDataRepo: mockQrDataRepository,
        remoteConfigRepo: mockRemoteConfigRepository,
        pennyDropRepository: MockPennyDropRepository());
  }

  TestableWidgetWrapper getTestableWidgetWrapper(AccountDetailsBloc bloc) {
    return TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => bloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: "123123"),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions(),
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
  }

  testWidgets("Account Details Screen - Something went wrong",
      (WidgetTester tester) async {
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        accountListingDbDataSource: allocatedAccountsDbDataSource,
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsFailureApi);
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
        getStatCardRepository: mockGetStatCardRepository,
        latLongRepo: mockLatLongRepository,
        batteryManager: mockBatteryManager,
        remoteConfigRepo: mockRemoteConfigRepository,
        pennyDropRepository: MockPennyDropRepository(),
        qrDataRepo: mockQrDataRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
          contactAddresses: [],
          hpaNumber: hpaNumber,
          listContactNumber: [],
          customerEmail: "",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.text("Something went wrong !..."), findsOneWidget);
  });

  testWidgets("Account Details Screen - Initial Setup",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
  });

  testWidgets("Account Details Screen - View Alerts toggle",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.text("View more"), findsOne);
    await tester.dragUntilVisible(
      find.text("View more").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(find.text("View more").first);
    await tester.pumpAndSettle();
    expect(find.text("View less"), findsOne);
    await tester.dragUntilVisible(
      find.text("View linked loan updates").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(
      find.text("View linked loan updates").first,
    );
  });

  testWidgets("Account Details Screen - Check the kebab menu click ",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusFailureApi mockCallStatusFailureApi =
        account_details.MockCallStatusFailureApi();
    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();
    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());
    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);
    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );
    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: "",
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions()),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(kebabMenuButton), findsWidgets);
    kebabMenuButton kebabMenuButtonWidget() =>
        find.byType(kebabMenuButton).evaluate().first.widget as kebabMenuButton;
    kebabMenuButtonWidget().onItemSelected(0);
    kebabMenuButtonWidget().onItemSelected(1);
    kebabMenuButtonWidget().onItemSelected(2);
  });

  testWidgets("Account Details Screen - View Alerts toggle - nach inactive",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.text("View more"), findsOne);
    await tester.dragUntilVisible(
      find.text("View more").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(find.text("View more").first);
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text("Register NACH(Inactive)").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(
      find.text("Register NACH(Inactive)").first,
    );
    // await tester.pumpAndSettle();
  });

  testWidgets("Account Details Screen - View Alerts toggle - nach pending",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    accountDetailsBloc.state.accountDetailsEntity?.loanBankAccountEntity
        ?.nachStatus = kPending;
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.text("View more"), findsOne);
    await tester.dragUntilVisible(
      find.text("View more").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(find.text("View more").first);
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text("Register NACH(Inactive)").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(
      find.text("Register NACH(Inactive)").first,
    );
    await tester.pumpAndSettle();
    expect(find.text("E-Mandate Pending"), findsOne);
    // await tester.dragUntilVisible(
    //   find.byType(Checkbox).first,
    //   find.byType(SingleChildScrollView), // widget you want to scroll
    //   const Offset(0, 50),
    // );
    // await tester.tap(
    //   find.byType(Checkbox).first,
    // );
    // await tester.dragUntilVisible(
    //   find.text("Yes").first,
    //   find.byType(SingleChildScrollView), // widget you want to scroll
    //   const Offset(0, 50),
    // );
    await tester.tap(
      find.text("Yes").first,
    );
  });

  testWidgets("Account Details Screen - View Alerts toggle - nach declined",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    accountDetailsBloc.state.accountDetailsEntity?.loanBankAccountEntity
        ?.nachStatus = kDeclined;
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.text("View more"), findsOne);
    await tester.dragUntilVisible(
      find.text("View more").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(find.text("View more").first);
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text("Register NACH(Inactive)").first,
      find.byType(SingleChildScrollView), // widget you want to scroll
      const Offset(0, 50),
    );
    await tester.tap(
      find.text("Register NACH(Inactive)").first,
    );
    await tester.pumpAndSettle();
    expect(find.text("E-Mandate Declined"), findsOne);
  });

  // testWidgets("Account Details Screen - Tap on Customer Details Whatsapp",
  //     (WidgetTester tester) async {
  //   final accountDetailsBloc = getAccountDetailsBloc();
  //   final widget = getTestableWidgetWrapper(accountDetailsBloc);
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(CustomerDetailsWidget), findsOneWidget);
  //   // await tester.tap(find.byKey(ValueKey("CustomerDetails_Call_Action")));

  //   // Tap on Whatsapp button from Customer Details view
  //   await tester.tap(find.byType(ContactActionItemWidget).at(0));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(NoContactBottomsheet), findsOneWidget);
  // });

  // testWidgets("Account Details Screen - Tap on Customer Details SMS",
  //     (WidgetTester tester) async {
  //   final accountDetailsBloc = getAccountDetailsBloc();
  //   final widget = getTestableWidgetWrapper(accountDetailsBloc);
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(CustomerDetailsWidget), findsOneWidget);

  //   // Tap on SMS button from Customer Details view
  //   await tester.tap(find.byType(ContactActionItemWidget).at(2),
  //       warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(NoContactBottomsheet), findsOneWidget);
  // });

  testWidgets("Account Details Screen - Tap on Customer Details Location",
      (WidgetTester tester) async {
    final accountDetailsBloc = getAccountDetailsBloc();
    final widget = getTestableWidgetWrapper(accountDetailsBloc);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    // Tap on SMS button from Customer Details view
    await tester.tap(find.byType(ContactActionItemWidget).at(1),
        warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(AddressListBottomSheet), findsOneWidget);
  });

  testWidgets("Account Details Screen - Tap on Record PTP",
      (WidgetTester tester) async {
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

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final widget = getTestableWidgetWrapper(accountDetailsBloc);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerDetailsWidget), findsOneWidget);
    // Tap on Whatsapp button from Customer Details view
    await tester.tap(find.byType(ContactActionItemWidget).at(3),
        warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets("Account Details Screen - Tap on Collect Payment",
      (WidgetTester tester) async {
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

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final widget = getTestableWidgetWrapper(accountDetailsBloc);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerDetailsWidget), findsOneWidget);
    // Tap on Whatsapp button from Customer Details view
    await tester.tap(find.byType(ContactActionItemWidget).at(4),
        warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets("Account Details Screen - Tap on Payment Link",
      (WidgetTester tester) async {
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

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final widget = getTestableWidgetWrapper(accountDetailsBloc);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerDetailsWidget), findsOneWidget);
    // Tap on Whatsapp button from Customer Details view
    await tester.tap(find.byType(ContactActionItemWidget).at(5),
        warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets("Account Details Screen - onback pressed",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AccountDetailsBloc>(
          create: (_) => accountDetailsBloc
            ..add(
              GetAccountDetailsEvent(
                listContactNumbers: [],
                customerEmail: "",
                accountDetailsRequestModel:
                    AccountDetailsRequestModel(hpaNumber: ""),
              ),
            ),
        ),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
      ],
      child: AccountDetailsView(
        contactAddresses: [],
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });

  testWidgets(
      "Account Details Screen - ScrollToBottom And Floating Button Action",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AccountDetailsBloc>(
          create: (_) => accountDetailsBloc
            ..add(
              GetAccountDetailsEvent(
                listContactNumbers: [],
                customerEmail: "",
                accountDetailsRequestModel:
                    AccountDetailsRequestModel(hpaNumber: ""),
              ),
            ),
        ),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
      ],
      child: AccountDetailsView(
        contactAddresses: [],
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);

    final floatingButton =
        find.byKey(AccountDetailWidgetKeys.floatingButtonKey);
    expect(floatingButton, findsNothing);

    await tester.dragUntilVisible(
      find.text(kBureauHistoryLabel), // what you want to find
      find.byType(AccordionWidget), // widget you want to scroll
      const Offset(-240, 0), // delta to move
    );
    await tester.pump();

    await tester.tap(floatingButton, warnIfMissed: false);
    await tester.pumpAndSettle(Duration(milliseconds: 1000));
    expect(floatingButton, findsNothing);
  });

  testWidgets("Account Details Screen - Show battery warning alert",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      batteryManager: MockWarningBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.byType(PopScope), findsOneWidget);

    final title = find.text("Low battery (<= 20%)!");
    expect(title, findsOneWidget);

    final okayButton = find.text("Ok");
    expect(okayButton, findsOneWidget);

    await tester.tap(okayButton);

    await tester.pump();
  });

  testWidgets("Account Details Screen - Show battery warning alert",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    expect(find.byType(PopScope), findsOneWidget);
    // final dialog = find.descendant(
    //     of: find.byType(WillPopScope),
    //     matching: find.byType(CustomDialogBoxWidget));
    // expect(find.byType(CustomDialogBoxWidget), findsOneWidget);
    final title =
        find.text("Low battery (<=10%)! battery remaining - Access blocked.");
    expect(title, findsOneWidget);

    final okayButton = find.text("Ok");
    expect(okayButton, findsOneWidget);

    await tester.tap(okayButton);

    await tester.pump();
  });

  testWidgets("Account Details Screen - Penny Drop Dialog",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    accountDetailsBloc.emit(AccountDetailsDataState(
        nameMatchResponseEntity: getBankAccountStatusResponseEntity(),
        status: AccountDetailStatus.pennyDropNameMatchSuccess));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(NACHStatusDialogWidget), findsOneWidget);

    final closeIcon = find.byIcon(Icons.close).first;
    expect(closeIcon, findsOneWidget);
    await tester.tap(closeIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("Account Details Screen - PennyDrop Dailog With Change account",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: hpaNumber,
            listContactNumber: [],
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    accountDetailsBloc.emit(AccountDetailsDataState(
        nameMatchResponseEntity: getBankAccountStatusResponseEntity(),
        status: AccountDetailStatus.pennyDropNameMatchSuccess));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(NACHStatusDialogWidget), findsOneWidget);

    final changeAccountButton = find.text("Change account");
    expect(changeAccountButton, findsOneWidget);
    await tester.tap(changeAccountButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets(
      "Account Details Screen - Cloud Telephony- Multiple Contact - show bottom sheet",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusApi mockCallStatusApi =
        account_details.MockCallStatusApi();

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets("Account Details Screen - Cloud Telephony- No Data",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusApi mockCallStatusApi =
        account_details.MockCallStatusApi();

    final MockAllocatedAccountSuccessApi mockAllocatedAccountSuccessApi =
        MockAllocatedAccountSuccessApi();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi: mockAllocatedAccountSuccessApi,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: MockAllocatedAccountsRepository());

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Account Details Screen - Cloud Telephony- Multiple Contact-Call Started-Call Completed",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusApi mockCallStatusApi =
        account_details.MockCallStatusApi();

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: "",
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions()),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle(Duration(seconds: 2));
  });

  testWidgets(
      "Account Details Screen - Cloud Telephony- Multiple Contact-Call Not Connected ",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusApiNotConnected
        mockCallStatusApiNotConnected =
        account_details.MockCallStatusApiNotConnected();

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusApiNotConnected);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: "",
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions()),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle(Duration(seconds: 2));
  });

  testWidgets(
      "Account Details Screen - Cloud Telephony- Multiple Contact-Call Failure ",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusFailureApi mockCallStatusFailureApi =
        account_details.MockCallStatusFailureApi();

    final MockAllocatedAccountSuccessApiWithMultipleContacts
        mockAllocatedAccountSuccessApiWithMultipleContacts =
        MockAllocatedAccountSuccessApiWithMultipleContacts();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithMultipleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: "",
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions()),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();

    expect(find.byType(ContactListBottomSheet), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(GetContactListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customRadioButton = find.byType(CustomRadioButton).first;
    expect(customRadioButton, findsOneWidget);
    await tester.tap(customRadioButton);
    await tester.pumpAndSettle();

    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(GetCallNowButtonWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final customCallNowButton = find.byType(CustomButton).first;
    expect(customCallNowButton, findsOneWidget);
    await tester.tap(customCallNowButton);
    await tester.pumpAndSettle(Duration(seconds: 2));
  });

  testWidgets(
      "Account Details Screen - Cloud Telephony- Single Contact-Call Failure ",
      (WidgetTester tester) async {
    final account_details.MockOnlineCallApi mockOnlineCallApi =
        account_details.MockOnlineCallApi();
    final account_details.MockCallStatusFailureApi mockCallStatusFailureApi =
        account_details.MockCallStatusFailureApi();

    final MockAllocatedAccountSuccessApiWithSingleContact
        mockAllocatedAccountSuccessApiWithSingleContacts =
        MockAllocatedAccountSuccessApiWithSingleContact();

    final AllocatedAccountsRepositoryImpl accountsRepositoryImpl =
        AllocatedAccountsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            allocatedAccountApi:
                mockAllocatedAccountSuccessApiWithSingleContacts,
            dbSource: mockAllocatedAccountSyncDBSource,
            accountListingDbDataSource:
                MockAllocatedAccountsWithContactListDbSource());

    final OnlineCallRepositoryImpl callRepositoryImpl =
        OnlineCallRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            onlineCallApi: mockOnlineCallApi);
    final CallStatusRepositoryImpl callStatusRepositoryImpl =
        CallStatusRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            callStatusInfoApi: mockCallStatusFailureApi);

    final CloudTelephonyBloc cloudTelephonyBloc1 = CloudTelephonyBloc(
        connectivityInfo: MockNetworkConnectivityInfo(),
        onlineCallRepo: callRepositoryImpl,
        callStatusRepository: callStatusRepositoryImpl,
        allocatedAccountsRepository: accountsRepositoryImpl);

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: accountsRepositoryImpl,
      batteryManager: MockDangerBatteryManager(),
      pennyDropRepository: MockPennyDropRepository(),
      qrDataRepo: mockQrDataRepository,
      remoteConfigRepo: mockRemoteConfigRepository,
    );

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(
                GetAccountDetailsEvent(
                  listContactNumbers: [],
                  customerEmail: "",
                  accountDetailsRequestModel:
                      AccountDetailsRequestModel(hpaNumber: ""),
                ),
              ),
          ),
          BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc1),
        ],
        child: AccountDetailsView(
            contactAddresses: [],
            hpaNumber: "96457",
            listContactNumber: account_details.getContactNumbers(),
            customerEmail: "",
            accountDetailsScreenActions:
                account_details.MockAccountDetailsActions()),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(AccountDetailsView), findsWidgets);

    expect(find.byType(CustomerDetailsWidget), findsOneWidget);

    final contactActionItemWidget = find.byType(ContactActionItemWidget).at(0);
    expect(contactActionItemWidget, findsOneWidget);

    final callWidget = find.byType(CallWidget).at(0);
    expect(callWidget, findsOneWidget);

    InkWell? inkWellButton() =>
        find.byKey(Key("CustomerDetails_Call_Action")).evaluate().first.widget
            as InkWell;
    inkWellButton()?.onTap!();
    await tester.pumpAndSettle();
  });

  //TODO:- Need to Fix it Firebase issue
  /*testWidgets("Account Details Screen - PaymentHistory Accordions Widget onTap",
      (WidgetTester tester) async {
    account_details.MockPaymentHistoryApi mockPaymentHistorySuccessApi =
        account_details.MockPaymentHistoryApi();
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistorySuccessApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()));

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AccountDetailsBloc>(
          create: (_) => accountDetailsBloc
            ..add(
              GetAccountDetailsEvent(
                listContactNumbers: [],
                customerEmail: "",
                accountDetailsRequestModel:
                    AccountDetailsRequestModel(hpaNumber: ""),
              ),
            ),
        ),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
      ],
      child: AccountDetailsView(
        contactAddresses: [],
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);

    final paymentHistoryWidgetDropDown = find.byType(AccordionWidget).at(5);
    expect(paymentHistoryWidgetDropDown, findsOneWidget);
    await tester.ensureVisible(paymentHistoryWidgetDropDown);
    await tester.tap(paymentHistoryWidgetDropDown);
    await tester.pumpAndSettle();

    expect(find.byType(PaymentHistoryWidget), findsOneWidget);
  });

  testWidgets("Account Details Screen - PaymentHistory Failure Widget",
      (WidgetTester tester) async {
    account_details.MockPaymentHistoryFailureApi mockPaymentHistoryFailureApi =
        account_details.MockPaymentHistoryFailureApi();
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistoryFailureApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()));

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AccountDetailsBloc>(
          create: (_) => accountDetailsBloc
            ..add(
              GetAccountDetailsEvent(
                listContactNumbers: [],
                customerEmail: "",
                accountDetailsRequestModel:
                    AccountDetailsRequestModel(hpaNumber: ""),
              ),
            ),
        ),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
      ],
      child: AccountDetailsView(
        contactAddresses: [],
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);

    final paymentHistoryWidgetDropDown = find.byType(AccordionWidget).at(5);
    expect(paymentHistoryWidgetDropDown, findsOneWidget);
    await tester.ensureVisible(paymentHistoryWidgetDropDown);
    await tester.tap(paymentHistoryWidgetDropDown);
    await tester.pumpAndSettle();

    expect(find.byType(PaymentHistoryWidget), findsOneWidget);
  });

  testWidgets("Account Details Screen - PaymentHistory Widget With Success",
      (WidgetTester tester) async {
    account_details.MockPaymentHistoryApi mockPaymentHistorySuccessApi =
        account_details.MockPaymentHistoryApi();
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistorySuccessApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);

    final UserInfoRepository userInfoRepository = UserInfoRepositoryImpl(
        userAccountDatabaseConnector: MockUserInfoDataDBSource(),
        networkInfo: MockNetworkConnectivityInfo(),
        userInfoApi: MockUserInfoApi(MockDio()));

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
      legalHistoryRepo: mockLegalHistoryRepository,
      resendReceiptRepo: mockResendReceiptRepository,
      accountDetailsRepo: accountDetailsRepositoryImpl,
      userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
      paymentHistoryRepo: paymentHistoryRepositoryImpl,
      latLongRepo: mockLatLongRepository,
      recordPaymentPrintRepo: mockRecordPaymentPrintRepository,
      getStatCardRepository: mockGetStatCardRepository,
      allocatedAccountsRepository: mockAllocatedAccountsRepository,
      pennyDropRepository: MockPennyDropRepository(),
      batteryManager: mockBatteryManager,
      qrDataRepo: mockQrDataRepository,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider<AccountDetailsBloc>(
          create: (_) => accountDetailsBloc
            ..add(
              GetAccountDetailsEvent(
                listContactNumbers: [],
                customerEmail: "",
                accountDetailsRequestModel:
                    AccountDetailsRequestModel(hpaNumber: ""),
              ),
            ),
        ),
        BlocProvider<CloudTelephonyBloc>(create: (_) => cloudTelephonyBloc),
      ],
      child: AccountDetailsView(
        contactAddresses: [],
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);

    final paymentHistoryWidgetDropDown = find.byType(AccordionWidget).at(5);
    expect(paymentHistoryWidgetDropDown, findsOneWidget);
    await tester.ensureVisible(paymentHistoryWidgetDropDown);
    await tester.tap(paymentHistoryWidgetDropDown);
    await tester.pumpAndSettle();

    expect(find.byType(PaymentHistoryWidget), findsOneWidget);
  });*/
}

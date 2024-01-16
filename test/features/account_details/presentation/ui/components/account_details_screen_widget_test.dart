import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/timer_service.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/account_details_accordions_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/borrower_coborrower_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_details_widget.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_data_db_source_impl.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "../../../../collection_dashboard/presentation/bloc/home_screen_bloc_test.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../mock_data/mock_account_details_remote_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockOnlineCallApi extends Mock implements OnlineCallApi {}

class MockCallStatusApi extends Mock implements CallStatusApi {}

class MockRealm extends Mock implements Realm {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

void main() {
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late MockOnlineCallApi mockOnlineCallApi;
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockAccountDetailsFailureApi mockAccountDetailsFailureApi;
  late MockPaymentHistoryFailureApi mockPaymentHistoryFailureApi;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  late MockCallStatusApi mockCallStatusApi;
  final String hpaNumber = "1234";
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;
  late MockRealm mockRealm;
  late TimerService timerService;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late UserInfoDataDBSource userInfoDataDBSource;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockAccountDetailsApi = MockAccountDetailsApi();
    mockAccountDetailsFailureApi = MockAccountDetailsFailureApi();
    mockPaymentHistoryFailureApi = MockPaymentHistoryFailureApi();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockOnlineCallApi = MockOnlineCallApi();
    mockUserInfoRepository = MockUserInfoRepository();
    mockPaymentHistoryApi = MockPaymentHistoryApi();
    mockCallStatusApi = MockCallStatusApi();
    mockRealm = MockRealm();
    mockUserInfoRepository = MockUserInfoRepository();
    mockResendReceiptRepository = MockResendReceiptRepository();
    allocatedAccountsDbDataSource =
        AllocatedAccountsDbDataSourceImpl(mockRealm);
    userInfoDataDBSource = UserInfoDataDBSourceImpl(
        realm: mockRealm, buildNumber: databaseSchemaVersion);
    accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistoryApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);
    timerService = TimerService();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusApi);
  });

  testWidgets("Account Details Screen - Something went wrong",
          (WidgetTester tester) async {
        var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            accountDetailsApi: mockAccountDetailsFailureApi);
        AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
            resendReceiptRepo: mockResendReceiptRepository,
            userInfoRepo: mockUserInfoRepository,
            callStatusRepository: callStatusRepositoryImpl,
            accountDetailsRepo: accountDetailsRepositoryImpl,
            onlineCallRepo: onlineCallRepositoryImpl,
            paymentHistoryRepo: paymentHistoryRepositoryImpl,
            allocatedAccountsRepository: mockAllocatedAccountsRepository);
        accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
        accountDetailsBloc.accountDetailsEntity =
            accountDetailsBloc.accountDetailsEntity?.copyWith(
                accordionsEntity:
                accountDetailsBloc.accountDetailsEntity?.getAccordions(),
                borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
                    ?.getBorrowerCoBorrowerTabs());
        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          childWidget: BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(GetInitialAccountDetailsEvent(
                  listContactNumbers: [], customerEmail: ""))
              ..add(GetAccountDetailsEvent(
                  accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
            child: AccountDetailsView(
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
            resendReceiptRepo: mockResendReceiptRepository,
            userInfoRepo: mockUserInfoRepository,
            callStatusRepository: callStatusRepositoryImpl,
            accountDetailsRepo: accountDetailsRepositoryImpl,
            onlineCallRepo: onlineCallRepositoryImpl,
            paymentHistoryRepo: paymentHistoryRepositoryImpl,
            allocatedAccountsRepository: mockAllocatedAccountsRepository);
        accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
        accountDetailsBloc.accountDetailsEntity =
            accountDetailsBloc.accountDetailsEntity?.copyWith(
                accordionsEntity:
                accountDetailsBloc.accountDetailsEntity?.getAccordions(),
                borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
                    ?.getBorrowerCoBorrowerTabs());
        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          childWidget: BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(GetInitialAccountDetailsEvent(
                  listContactNumbers: [], customerEmail: ""))
              ..add(GetAccountDetailsEvent(
                  accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: hpaNumber))),
            child: AccountDetailsView(
                hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pump();
        expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
            findsOneWidget);
      });

  testWidgets("Account Details Screen - Tap on Customer Details Call",
          (WidgetTester tester) async {
        AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
            resendReceiptRepo: mockResendReceiptRepository,
            userInfoRepo: mockUserInfoRepository,
            callStatusRepository: callStatusRepositoryImpl,
            accountDetailsRepo: accountDetailsRepositoryImpl,
            onlineCallRepo: onlineCallRepositoryImpl,
            paymentHistoryRepo: paymentHistoryRepositoryImpl,
            allocatedAccountsRepository: mockAllocatedAccountsRepository);
        accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
        accountDetailsBloc.accountDetailsEntity =
            accountDetailsBloc.accountDetailsEntity?.copyWith(
                accordionsEntity:
                accountDetailsBloc.accountDetailsEntity?.getAccordions(),
                borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
                    ?.getBorrowerCoBorrowerTabs());
        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          childWidget: BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(GetInitialAccountDetailsEvent(
                  listContactNumbers: [], customerEmail: ""))
              ..add(GetAccountDetailsEvent(
                  accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: hpaNumber))),
            child: AccountDetailsView(
                hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle();
        expect(find.byType(CustomerDetailsWidget), findsOneWidget);
      });

  testWidgets("Account Details Screen - Tap on Borrower/CoBorrower/Guarantor",
          (WidgetTester tester) async {
        AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
            resendReceiptRepo: mockResendReceiptRepository,
            userInfoRepo: mockUserInfoRepository,
            callStatusRepository: callStatusRepositoryImpl,
            accountDetailsRepo: accountDetailsRepositoryImpl,
            onlineCallRepo: onlineCallRepositoryImpl,
            paymentHistoryRepo: paymentHistoryRepositoryImpl,
            allocatedAccountsRepository: mockAllocatedAccountsRepository);
        accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
        accountDetailsBloc.accountDetailsEntity =
            accountDetailsBloc.accountDetailsEntity?.copyWith(
                accordionsEntity:
                accountDetailsBloc.accountDetailsEntity?.getAccordions(),
                borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
                    ?.getBorrowerCoBorrowerTabs());
        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          childWidget: BlocProvider<AccountDetailsBloc>(
            create: (_) => accountDetailsBloc
              ..add(GetInitialAccountDetailsEvent(
                  listContactNumbers: [], customerEmail: ""))
              ..add(GetAccountDetailsEvent(
                  accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: hpaNumber))),
            child: AccountDetailsView(
                hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pump();
        expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
        await tester.tap(find.text(kBorrowerLabel));
        await tester.pumpAndSettle();
        expect(find.byType(BorrowerCoBorrowerWidget), findsOneWidget);
      });

  // testWidgets("Account Details Screen - Tap on Loan Details",
  //     (WidgetTester tester) async {
  //   AccountDetailsBloc accountDetailsBloc =AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  // userInfoRepo: mockUserInfoRepository,
  //         callStatusRepository: callStatusRepositoryImpl,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //   expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //   await tester.tap(find.text(kLoanDetailsLabel));
  //   await tester.pumpAndSettle();
  //   expect(find.byType(LoanDetailsWidget, skipOffstage: false), findsOneWidget);
  // });
  //
  // testWidgets("Account Details Screen - Tap on Vehicle/Collateral Details",
  //     (WidgetTester tester) async {
  //   AccountDetailsBloc accountDetailsBloc =AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  //       userInfoRepo: mockUserInfoRepository,
  //         callStatusRepository: callStatusRepositoryImpl,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //   expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //   await tester.tap(find.text(kVehicleDetailsLabel), warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(VehicleCollateralDetailsWidget), findsOneWidget);
  // });
  //
  // testWidgets("Account Details Screen - Tap on Linked Loan Details",
  //     (WidgetTester tester) async {
  //   AccountDetailsBloc accountDetailsBloc =AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  //       userInfoRepo: mockUserInfoRepository,
  //         callStatusRepository: callStatusRepositoryImpl,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //   expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //   await tester.tap(find.text(kLinkedLoanDetailsLabel), warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(LinkedLoanDetailsWidget), findsOneWidget);
  // });
  //
  // testWidgets("Account Details Screen - Tap on Bureau History",
  //     (WidgetTester tester) async {
  //   AccountDetailsBloc accountDetailsBloc =AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  //       userInfoRepo: mockUserInfoRepository,
  //         callStatusRepository: callStatusRepositoryImpl,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //   expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //   await tester.tap(find.text(kBureauHistoryLabel), warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(BureauHistoryWidget), findsOneWidget);
  // });
  //
  // testWidgets("Account Details Screen - Tap on Payment History",
  //     (WidgetTester tester) async {
  //   AccountDetailsBloc accountDetailsBloc =AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  // userInfoRepo: mockUserInfoRepository,
  //         callStatusRepository: callStatusRepositoryImpl,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pump();
  //   expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //   await tester.tap(find.text(kPaymentHistoryLabel), warnIfMissed: false);
  //   await tester.pumpAndSettle();
  //   expect(find.byType(PaymentHistoryWidget), findsOneWidget);
  // });
  //
  // testWidgets("Account Details Screen - Payment History Something went wrong",
  //     (WidgetTester tester) async {
  //   var paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
  //       networkInfo: MockNetworkConnectivityInfo(),
  //       paymentHistoryApi: mockPaymentHistoryFailureApi,
  //       accountListingDbDataSource: allocatedAccountsDbDataSource);
  //   AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
  //       resendReceiptRepo: mockResendReceiptRepository,
  //       userInfoRepo: mockUserInfoRepository,
  //       accountDetailsRepo: accountDetailsRepositoryImpl,
  //       onlineCallRepo: onlineCallRepositoryImpl,
  //       paymentHistoryRepo: paymentHistoryRepositoryImpl);
  //   accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //   accountDetailsBloc.accountDetailsEntity =
  //       accountDetailsBloc.accountDetailsEntity?.copyWith(
  //           accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //           borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //               ?.getBorrowerCoBorrowerTabs());
  //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //     childWidget: BlocProvider<AccountDetailsBloc>(
  //       create: (_) => accountDetailsBloc
  //         ..add(GetInitialAccountDetailsEvent(listContactNumbers: []))
  //         ..add(GetAccountDetailsEvent(
  //             accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //       child: AccountDetailsView(
  //         hpaNumber: hpaNumber,
  //         listContactNumber: [],
  //       ),
  //     ),
  //   );
  //   await tester.pumpWidget(widget);
  //   await tester.binding.setSurfaceSize(Size(1064, 768));
  //   await tester.pumpAndSettle();
  //   expect(find.text(kFailedText), findsOneWidget);
  // });
}

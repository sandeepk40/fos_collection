import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/timer_service.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/legal_history_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/address_list_bottom_sheet.dart";
import "package:fos_collection/features/common/latlong/domain/repositories/lat_long_repository.dart";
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
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";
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

class MockUserInfoDataDBSourceImpl extends Mock
    implements UserInfoDataDBSourceImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

class MockLatLongRepository extends Mock implements LatLongRepository {}

class MockLegalHistoryRepository extends Mock implements LegalHistoryRepository{}

void main() {
void main() async {
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockAccountDetailsFailureApi mockAccountDetailsFailureApi;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
  final String hpaNumber = "1234";
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late UserInfoDataDBSource userInfoDataDBSource;

  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()));
  late MockNavigatorObserver mockNavigatorObserver;
  late MockLatLongRepository mockLatLongRepository;
  late MockLegalHistoryRepository mockLegalHistoryRepository;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockAccountDetailsApi = MockAccountDetailsApi();
    mockAccountDetailsFailureApi = MockAccountDetailsFailureApi();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    mockUserInfoRepository = MockUserInfoRepository();
    mockPaymentHistoryApi = MockPaymentHistoryApi();
    mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
    mockUserInfoRepository = MockUserInfoRepository();
    mockResendReceiptRepository = MockResendReceiptRepository();
    mockLatLongRepository = MockLatLongRepository();
    mockLegalHistoryRepository = MockLegalHistoryRepository();
    allocatedAccountsDbDataSource = AllocatedAccountsDbDataSourceImpl(
        dbSource: mockAllocatedAccountSyncDBSource);
    userInfoDataDBSource = MockUserInfoDataDBSourceImpl();
    accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistoryApi,
        userInfoDataDBSource: userInfoDataDBSource,
        accountListingDbDataSource: allocatedAccountsDbDataSource);
  });

  testWidgets("Account Details Screen - Something went wrong",
      (WidgetTester tester) async {
    var accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsFailureApi);
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
        latLongRepo: mockLatLongRepository);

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
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
          contactAddresses: [],
          legalInitiated: false,
          hpaNumber: hpaNumber,
          listContactNumber: [],
          customerEmail: "",
        ),
      ),
    ));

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
        userInfoRepo: mockUserInfoRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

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
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
            contactAddresses: [],
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
  });

  testWidgets("Account Details Screen - Tap on Customer Details Call",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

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
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
            contactAddresses: [],
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerDetailsWidget), findsOneWidget);
  });

  testWidgets("Account Details Screen - Tap on Borrower/CoBorrower/Guarantor",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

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
        hpaNumber: hpaNumber,
        listContactNumber: [],
        customerEmail: "",
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
            contactAddresses: [],
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
    await tester.tap(find.text(kBorrowerLabel));
    await tester.pumpAndSettle();
    expect(find.byType(BorrowerCoBorrowerWidget), findsOneWidget);
  });

  testWidgets("Account Details Screen - onback pressed",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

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
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: "",
      ),
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });

  testWidgets("Account Details Screen - Tap on customer card call icon",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
            contactAddresses: [],
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.phone_icon));
    await tester.pumpAndSettle();
    expect(find.byType(ContactListBottomSheet), findsOneWidget);
  });

  testWidgets("Account Details Screen - Location icon",
      (WidgetTester tester) async {
    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        legalHistoryRepo: mockLegalHistoryRepository,
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        latLongRepo: mockLatLongRepository,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AccountDetailsBloc>(
        create: (_) => accountDetailsBloc
          ..add(GetAccountDetailsEvent(
              listContactNumbers: [],
              customerEmail: "",
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: ""))),
        child: AccountDetailsView(
            contactAddresses: [],
            legalInitiated: false,
            hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AccountDetailsAccordionsWidget, skipOffstage: false),
        findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.navigation));
    await tester.pumpAndSettle();
    expect(find.byType(AddressListBottomSheet), findsOneWidget);
  });

  // testWidgets("Account Details Screen - Tap on raise a ticket",
  //         (WidgetTester tester) async {
  //       AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
  //       legalHistoryRepo: mockLegalHistoryRepository,
  //           resendReceiptRepo: mockResendReceiptRepository,
  //           userInfoRepo: mockUserInfoRepository,
  //           callStatusRepository: callStatusRepositoryImpl,
  //           accountDetailsRepo: accountDetailsRepositoryImpl,
  //           onlineCallRepo: onlineCallRepositoryImpl,
  //           paymentHistoryRepo: paymentHistoryRepositoryImpl,
  //               latLongRepo: mockLatLongRepository,
  //           allocatedAccountsRepository: mockAllocatedAccountsRepository);
  //       accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //       accountDetailsBloc.accountDetailsEntity =
  //           accountDetailsBloc.accountDetailsEntity?.copyWith(
  //               accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //               borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //                   ?.getBorrowerCoBorrowerTabs());
  //       final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //         mockObserver: mockNavigatorObserver,
  //         childWidget: BlocProvider<AccountDetailsBloc>(
  //           create: (_) => accountDetailsBloc
  //             ..add(GetInitialAccountDetailsEvent(
  //                 listContactNumbers: [], customerEmail: ""))
  //             ..add(GetAccountDetailsEvent(
  //                 accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //           child: AccountDetailsView(
  // contactAddresses: [],
  // legalInitiated: false,
  //               hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
  //         ),
  //       );
  //       await tester.pumpWidget(widget);
  //       await tester.binding.setSurfaceSize(Size(1064, 768));
  //       await tester.pump();
  //       expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //
  //       // Check kebab menu button widget is available
  //       final kebabMenu = find.byType(kebabMenuButton);
  //       expect(kebabMenu, findsOneWidget);
  //
  //       // Click on kebabMenu
  //       await tester.tap(kebabMenu);
  //       await tester.pumpAndSettle(Duration(microseconds: 10));
  //
  //       final raiseTicket = find.text("Raise a Ticket");
  //       await tester.tap(raiseTicket);
  //       await tester.pumpAndSettle();
  //       verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
  //       expect(find.byType(Container), findsOneWidget);
  //     });

  // testWidgets("Account Details Screen - Tap on customer card recordptp icon",
  //         (WidgetTester tester) async {
  //       AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
  //       legalHistoryRepo: mockLegalHistoryRepository,
  //           resendReceiptRepo: mockResendReceiptRepository,
  //           userInfoRepo: mockUserInfoRepository,
  //           callStatusRepository: callStatusRepositoryImpl,
  //           accountDetailsRepo: accountDetailsRepositoryImpl,
  //           onlineCallRepo: onlineCallRepositoryImpl,
  //           paymentHistoryRepo: paymentHistoryRepositoryImpl,
  //               latLongRepo: mockLatLongRepository,
  //           allocatedAccountsRepository: mockAllocatedAccountsRepository);
  //       accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //       accountDetailsBloc.accountDetailsEntity =
  //           accountDetailsBloc.accountDetailsEntity?.copyWith(
  //               accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //               borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //                   ?.getBorrowerCoBorrowerTabs());
  //       final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //         mockObserver: mockNavigatorObserver,
  //         childWidget: BlocProvider<AccountDetailsBloc>(
  //           create: (_) => accountDetailsBloc
  //             ..add(GetInitialAccountDetailsEvent(
  //                 listContactNumbers: [], customerEmail: ""))
  //             ..add(GetAccountDetailsEvent(
  //                 accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //           child: AccountDetailsView(
  // contactAddresses: [],
  // legalInitiated: false,
  //               hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
  //         ),
  //       );
  //       await tester.pumpWidget(widget);
  //       await tester.binding.setSurfaceSize(Size(1064, 768));
  //       await tester.pump();
  //       expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //       await tester.tap(find.byIcon(FOSIcons.do_insurance_icon));
  //       await tester.pumpAndSettle();
  //       verify(() => mockNavigatorObserver.didPush(recordPtpScreen, any()));
  //       expect(find.byType(Container), findsOneWidget);
  //     });
  //
  //
  // testWidgets("Account Details Screen - Tap on customer card collect payment icon",
  //         (WidgetTester tester) async {
  //       AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
  //       legalHistoryRepo: mockLegalHistoryRepository,
  //           resendReceiptRepo: mockResendReceiptRepository,
  //           userInfoRepo: mockUserInfoRepository,
  //           callStatusRepository: callStatusRepositoryImpl,
  //           accountDetailsRepo: accountDetailsRepositoryImpl,
  //           onlineCallRepo: onlineCallRepositoryImpl,
  //           paymentHistoryRepo: paymentHistoryRepositoryImpl,
  //               latLongRepo: mockLatLongRepository,
  //           allocatedAccountsRepository: mockAllocatedAccountsRepository);
  //       accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //       accountDetailsBloc.accountDetailsEntity =
  //           accountDetailsBloc.accountDetailsEntity?.copyWith(
  //               accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //               borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //                   ?.getBorrowerCoBorrowerTabs());
  //       final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //         mockObserver: mockNavigatorObserver,
  //         childWidget: BlocProvider<AccountDetailsBloc>(
  //           create: (_) => accountDetailsBloc
  //             ..add(GetInitialAccountDetailsEvent(
  //                 listContactNumbers: [], customerEmail: ""))
  //             ..add(GetAccountDetailsEvent(
  //                 accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //           child: AccountDetailsView(
  // contactAddresses: [],
  // legalInitiated: false,
  //               hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
  //         ),
  //       );
  //       await tester.pumpWidget(widget);
  //       await tester.binding.setSurfaceSize(Size(1064, 768));
  //       await tester.pump();
  //       expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //       await tester.tap(find.byIcon(FOSIcons.collect_payment));
  //       await tester.pumpAndSettle();
  //       verify(() => mockNavigatorObserver.didPush(recordPtpScreen, any()));
  //       expect(find.byType(Container), findsOneWidget);
  //     });
  //
  // testWidgets("Account Details Screen - Tap on customer card payment link icon",
  //         (WidgetTester tester) async {
  //       AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
  //       legalHistoryRepo: mockLegalHistoryRepository,
  //           resendReceiptRepo: mockResendReceiptRepository,
  //           userInfoRepo: mockUserInfoRepository,
  //           callStatusRepository: callStatusRepositoryImpl,
  //           accountDetailsRepo: accountDetailsRepositoryImpl,
  //           onlineCallRepo: onlineCallRepositoryImpl,
  //           paymentHistoryRepo: paymentHistoryRepositoryImpl,
  //               latLongRepo: mockLatLongRepository,
  //           allocatedAccountsRepository: mockAllocatedAccountsRepository);
  //       accountDetailsBloc.accountDetailsEntity = AccountDetailsEntity();
  //       accountDetailsBloc.accountDetailsEntity =
  //           accountDetailsBloc.accountDetailsEntity?.copyWith(
  //               accordionsEntity:
  //               accountDetailsBloc.accountDetailsEntity?.getAccordions(),
  //               borrowerCoBorrowerTabs: accountDetailsBloc.accountDetailsEntity
  //                   ?.getBorrowerCoBorrowerTabs());
  //       final TestableWidgetWrapper widget = TestableWidgetWrapper(
  //         mockObserver: mockNavigatorObserver,
  //         childWidget: BlocProvider<AccountDetailsBloc>(
  //           create: (_) => accountDetailsBloc
  //             ..add(GetInitialAccountDetailsEvent(
  //                 listContactNumbers: [], customerEmail: ""))
  //             ..add(GetAccountDetailsEvent(
  //                 accountDetailsRequestModel:
  //                 AccountDetailsRequestModel(hpaNumber: hpaNumber))),
  //           child: AccountDetailsView(
  // contactAddresses: [],
  // legalInitiated: false,
  //               hpaNumber: hpaNumber, listContactNumber: [], customerEmail: ""),
  //         ),
  //       );
  //       await tester.pumpWidget(widget);
  //       await tester.binding.setSurfaceSize(Size(1064, 768));
  //       await tester.pump();
  //       expect(find.byType(AccountDetailsAccordionsWidget), findsOneWidget);
  //       await tester.tap(find.byIcon(FOSIcons.link));
  //       await tester.pumpAndSettle();
  //       verify(() => mockNavigatorObserver.didPush(recordPtpScreen, any()));
  //       expect(find.byType(Container), findsOneWidget);
  //     });
}

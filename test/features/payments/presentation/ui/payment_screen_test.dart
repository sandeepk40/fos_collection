import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/repositories/resend_receipt_repository.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";
import "components/collect_payment_screen_widget_test.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockBuildContext extends Mock implements BuildContext {}

class MockCallStatusApi extends Mock implements CallStatusApi {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockResendReceiptRepository extends Mock
    implements ResendReceiptRepository {}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {}

class MockOnlineCallApi extends Mock implements OnlineCallApi {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;
  late PaymentScreenActions paymentScreenActions;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockResendReceiptRepository mockResendReceiptRepository;
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late MockCallStatusApi mockCallStatusApi;
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockOnlineCallApi mockOnlineCallApi;
  late AllocatedAccountsDbDataSource allocatedAccountsDbDataSource;
  late MockRealm mockRealm;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;

  setUpAll(() async {
    mockRealm = MockRealm();
    mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockAccountDetailsApi = MockAccountDetailsApi();
    paymentScreenActions = PaymentScreenActions();
    mockOnlineCallApi = MockOnlineCallApi();
    mockCallStatusApi = MockCallStatusApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusApi);
    mockPaymentHistoryApi = MockPaymentHistoryApi();
    mockUserInfoRepository = MockUserInfoRepository();
    allocatedAccountsDbDataSource =
        AllocatedAccountsDbDataSourceImpl(mockRealm);
    mockResendReceiptRepository = MockResendReceiptRepository();
    accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        accountDetailsApi: mockAccountDetailsApi);
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        paymentHistoryApi: mockPaymentHistoryApi,
        userInfoRepository: mockUserInfoRepository,
        accountListingDbDataSource: allocatedAccountsDbDataSource);
  });

  testWidgets("Payment Screen Intial State", (WidgetTester tester) async {
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
        paymentScreenActions: paymentScreenActions,
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byKey(PaymentScreenWidgetKeys.scaffold), findsWidgets);
  });

  testWidgets("Tap On Allocated Account Card", (WidgetTester tester) async {
    mockNavigatorObserver = MockNavigatorObserver();

    AccountDetailsBloc accountDetailsBloc = AccountDetailsBloc(
        resendReceiptRepo: mockResendReceiptRepository,
        userInfoRepo: mockUserInfoRepository,
        callStatusRepository: callStatusRepositoryImpl,
        accountDetailsRepo: accountDetailsRepositoryImpl,
        onlineCallRepo: onlineCallRepositoryImpl,
        paymentHistoryRepo: paymentHistoryRepositoryImpl,
        allocatedAccountsRepository: mockAllocatedAccountsRepository);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider(
        create: (context) => accountDetailsBloc,
        child: PaymentScreen(
          allocatedAccountEntity: allocatedAccountEntity,
          paymentScreenActions: paymentScreenActions,
        ),
      ),
    );

    await tester.pumpWidget(MaterialApp(
      home: widget,
      navigatorObservers: [mockNavigatorObserver],
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final cardKey = find.byKey(PaymentScreenWidgetKeys.accountCardKey).first;
    expect(cardKey, findsOneWidget);
    //tap on card
    await tester.tap(cardKey);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    verify(() => mockNavigatorObserver.didPush(any(), any()));
  });

  testWidgets("Tap Send Payment", (WidgetTester tester) async {
    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
        paymentScreenActions: paymentScreenActions,
      ),
    );

    await tester.pumpWidget(MaterialApp(
      home: widget,
      navigatorObservers: [mockNavigatorObserver],
    ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final sendPaymentButton =
        find.byKey(PaymentScreenWidgetKeys.sendPaymentButton).first;
    expect(sendPaymentButton, findsOneWidget);
    //tap on send Payment Button
    await tester.tap(sendPaymentButton);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(any(), any()));
  });

  testWidgets("Tap Collect Payment", (WidgetTester tester) async {
    mockNavigatorObserver = MockNavigatorObserver();

    RecordPtpBloc recordPtpBloc = RecordPtpBloc();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
        paymentScreenActions: paymentScreenActions,
      ),
    );

    // await tester.pumpWidget(MaterialApp(
    //   home: widget,
    //   navigatorObservers: [mockNavigatorObserver],
    // ));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final collectPaymentButton =
        find.byKey(PaymentScreenWidgetKeys.collectPaymentButton).first;
    expect(collectPaymentButton, findsOneWidget);
    //tap on send Collect Payment Button
    await tester.tap(collectPaymentButton);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(any(), any())).called(1);
  });
}

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/user_session_info.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../common/testable_widget_wrapper.dart";
import "../../../payments/mock_data/mock_payment_remote_data.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;
  late MockPaymentScreenActions mockPaymentScreenActions;
  late MockOnlineCallApi mockOnlineCallApi;
  late MockOnlineCallFailureApi mockOnlineCallFailureApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late OnlineCallRepositoryImpl onlineCallRepositoryFailImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryFailImpl;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;
  late MockCallStatusFailureApi mockCallStatusFailureApi;
  late UserSessionInfo userSessionInfo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockPaymentScreenActions = MockPaymentScreenActions();
    mockOnlineCallApi = MockOnlineCallApi();
    mockOnlineCallFailureApi = MockOnlineCallFailureApi();
    userSessionInfo = UserSessionInfo();
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    onlineCallRepositoryFailImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallFailureApi);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    mockCallStatusFailureApi = MockCallStatusFailureApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusCompletedApi);
    callStatusRepositoryFailImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusFailureApi);
  });

  group("Payment Screen Test", () {
    testWidgets("Payment Screen Intial State", (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryImpl,
          callStatusRepository: callStatusRepositoryImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());

      final TestableWidgetWrapper widget = TestableWidgetWrapper(
        mockObserver: mockNavigatorObserver,
        childWidget: BlocProvider<CloudTelephonyBloc>(
          create: (_) => cloudTelephonyBloc,
          child: PaymentScreenView(
            allocatedAccountEntity: allocatedAccountEntity,
            paymentScreenActions: mockPaymentScreenActions,
          ),
        ),
      );

      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle();
      expect(find.byKey(PaymentScreenWidgetKeys.scaffold), findsWidgets);
    });

    testWidgets("Tap Collect Payment", (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryImpl,
          callStatusRepository: callStatusRepositoryImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<CloudTelephonyBloc>(
            create: (context) => cloudTelephonyBloc,
            child: PaymentScreenView(
              allocatedAccountEntity: allocatedAccountEntity,
              paymentScreenActions: mockPaymentScreenActions,
            ),
          ));
      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));
      final collectPaymentButton =
          find.byKey(PaymentScreenWidgetKeys.collectPaymentButton).first;
      expect(collectPaymentButton, findsOneWidget);
      //tap on send Collect Payment Button
      await tester.tap(collectPaymentButton);
      await tester.pumpAndSettle();
      verify(() => mockNavigatorObserver.didPush(recordPtpScreen, any()));
    });

    testWidgets("Tap On Allocated Account Card", (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();

      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryImpl,
          callStatusRepository: callStatusRepositoryImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<CloudTelephonyBloc>(
            create: (context) => cloudTelephonyBloc,
            child: PaymentScreenView(
              allocatedAccountEntity: allocatedAccountEntity,
              paymentScreenActions: mockPaymentScreenActions,
            ),
          ));
      await tester.pumpWidget(widget);
      await tester.binding.setSurfaceSize(Size(1064, 768));
      await tester.pumpAndSettle(const Duration(milliseconds: 400));

      final cardKey = find.byKey(PaymentScreenWidgetKeys.accountCardKey).first;
      expect(cardKey, findsOneWidget);
      //tap on card
      await tester.tap(cardKey);
      await tester.pumpAndSettle(const Duration(milliseconds: 1000));
      verify(() => mockNavigatorObserver.didPush(accountDetailsScreen, any()));
    });

    testWidgets(
        "Shows snackbar on CloudTelephonyStateStatus.failure or CloudTelephonyStateStatus.callFailure",
        (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();
      // Arrange
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryFailImpl,
          callStatusRepository: callStatusRepositoryFailImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());

      // Act
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<CloudTelephonyBloc>(
            create: (context) => cloudTelephonyBloc,
            child: PaymentScreenView(
              allocatedAccountEntity: allocatedAccountEntity,
              paymentScreenActions: mockPaymentScreenActions,
            ),
          ));
      await tester.pumpWidget(widget);

      cloudTelephonyBloc.emit(CloudTelephonyDataState(
          status: CloudTelephonyStateStatus.noDataFound, message: kFailedText));
      // Wait for animations to complete
      await tester.pumpAndSettle();
      // Assert
      expect(find.text(kFailedText), findsOneWidget);
    });

    testWidgets("Shows snackbar on CloudTelephonyStateStatus.noDataFound",
        (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();

      // Arrange
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryFailImpl,
          callStatusRepository: callStatusRepositoryFailImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());
      userSessionInfo.userInfoEntity = UserInfoEntity(
          mobileNo: ""
      );
      // Act
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<CloudTelephonyBloc>(
            create: (context) => cloudTelephonyBloc,
            child: PaymentScreenView(
              allocatedAccountEntity: allocatedAccountEntity,
              paymentScreenActions: mockPaymentScreenActions,
            ),
          ));
      await tester.pumpWidget(widget);

      // Trigger the noDataFound state
      cloudTelephonyBloc.emit(CloudTelephonyDataState(
          status: CloudTelephonyStateStatus.noDataFound,
          message: noAgentDetailFound));

      await tester.pump();
      await tester.pumpAndSettle();

      // Assert
      expect(find.text(noAgentDetailFound), findsOneWidget);
    });

    testWidgets(
        "Shows contact list bottom sheet on CloudTelephonyStateStatus.contactListBottomSheet",
        (WidgetTester tester) async {
      // Arrange
      mockNavigatorObserver = MockNavigatorObserver();

      // Arrange
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryFailImpl,
          callStatusRepository: callStatusRepositoryFailImpl,
          allocatedAccountsRepository: MockAllocatedAccountsRepository());
      // Act
      final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<CloudTelephonyBloc>(
            create: (context) => cloudTelephonyBloc,
            child: PaymentScreenView(
              allocatedAccountEntity: allocatedAccountEntity,
              paymentScreenActions: mockPaymentScreenActions,
            ),
          ));

      await tester.pumpWidget(widget);
      // Trigger the contactListBottomSheet state
      cloudTelephonyBloc.emit(CloudTelephonyDataState(
        status: CloudTelephonyStateStatus.contactListBottomSheet,
        contactNumberListEntity: [],
      ));

      // Wait for animations to complete
      await tester.pump();
      await tester.pumpAndSettle();

      // Assert that showModalBottomSheet is called
      expect(find.byType(ContactListBottomSheet), findsOneWidget);
    });
  });

  tearDown(() {});
}

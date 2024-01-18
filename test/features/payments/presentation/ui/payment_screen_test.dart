import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen.dart";
import "package:mocktail/mocktail.dart";
import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";
import "../../mock_data/mock_payment_remote_data.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;
  late MockPaymentScreenActions mockPaymentScreenActions;
  late MockOnlineCallApi mockOnlineCallApi;
  late OnlineCallRepositoryImpl onlineCallRepositoryImpl;
  late CallStatusRepositoryImpl callStatusRepositoryImpl;
  late MockCallStatusCompletedApi mockCallStatusCompletedApi;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockPaymentScreenActions = MockPaymentScreenActions();
    mockOnlineCallApi = MockOnlineCallApi();
    onlineCallRepositoryImpl = OnlineCallRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        onlineCallApi: mockOnlineCallApi);
    mockCallStatusCompletedApi = MockCallStatusCompletedApi();
    callStatusRepositoryImpl = CallStatusRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        callStatusInfoApi: mockCallStatusCompletedApi);
  });

  group("Payment Screen Test", () {
    testWidgets("Payment Screen Intial State", (WidgetTester tester) async {
      mockNavigatorObserver = MockNavigatorObserver();
      final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
          onlineCallRepo: onlineCallRepositoryImpl,
          callStatusRepository: callStatusRepositoryImpl);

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
          callStatusRepository: callStatusRepositoryImpl);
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
          callStatusRepository: callStatusRepositoryImpl);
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
  });
}

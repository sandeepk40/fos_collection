import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_collect_payment_remote_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockNavigatorObserver = MockNavigatorObserver();
  });

  testWidgets("Payment Screen Intial State", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
      ),
      mockObserver: mockNavigatorObserver,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: widget,
        navigatorObservers: [mockNavigatorObserver],
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(PaymentScreenWidgetKeys.scaffold), findsWidgets);

    final cardKey = find.byKey(PaymentScreenWidgetKeys.accountCardKey).first;
    expect(cardKey, findsOneWidget);
    //tap on card
    await tester.tap(cardKey);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(any(), any()));
  });

  testWidgets("Tap On Allocated Account Card", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
      ),
      mockObserver: mockNavigatorObserver,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: widget,
        navigatorObservers: [mockNavigatorObserver],
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final cardKey = find.byKey(PaymentScreenWidgetKeys.accountCardKey).first;
    expect(cardKey, findsOneWidget);
    //tap on card
    await tester.tap(cardKey);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(any(), any()));
  });

  testWidgets("Tap Send Payment", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
      ),
      mockObserver: mockNavigatorObserver,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: widget,
        navigatorObservers: [mockNavigatorObserver],
      ),
    );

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
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
      ),
      mockObserver: mockNavigatorObserver,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: widget,
        navigatorObservers: [mockNavigatorObserver],
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final collectPaymentButton =
        find.byKey(PaymentScreenWidgetKeys.collectPaymentButton).first;
    expect(collectPaymentButton, findsOneWidget);
    //tap on send Collect Payment Button
    await tester.tap(collectPaymentButton);
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(, any()));

  });

}

import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/allocated_accounts_widget_keys.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    mockNavigatorObserver = MockNavigatorObserver();
  });

  testWidgets("Payment Screen Intial State", (WidgetTester tester) async {
    AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
        accountName: "Balram",
        loanAccountNumber: "LOREM123456354",
        amount: "10000",
        dDate: "23 Sep 2023",
        caseType: CaseType.PD,
        ccReferred: true,
        openingDPD: "10",
        currentDPD: "20",
        riskRatingColor:
            CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
                .riskTypeColor,
        riskRatingText:
            CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
                .riskTypeText,
        allocatedUser: false);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: PaymentScreen(
        allocatedAccountEntity: allocatedAccountEntity,
      ),
      mockObserver: mockNavigatorObserver,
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

    final sendPaymentButton =
        find.byKey(PaymentScreenWidgetKeys.sendPaymentButton).first;
    expect(sendPaymentButton, findsOneWidget);
    //tap on card
    await tester.tap(sendPaymentButton);
    await tester.pumpAndSettle();

    final collectPaymentButton =
        find.byKey(PaymentScreenWidgetKeys.collectPaymentButton).first;
    expect(collectPaymentButton, findsOneWidget);
    //tap on card
    await tester.tap(collectPaymentButton);
    await tester.pumpAndSettle();

    // verify(() => mockNavigatorObserver.didPush(any(), any()));

  });
}

import "package:dls/theme/app_theme.dart";
import "package:flutter/src/widgets/basic.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  AccountDetailsEntity entity = AccountDetailsEntity(
      paymentHistoryEntity: PaymentHistoryEntity(
          currentNACHMandateStatus: "Inactive",
          lastReceiptIssuedMobileNo: "9845634567",
          payments: [
        PaymentHistoryItemEntity(
            mobileNo: "9845634567",
            paymentMode: "Cash",
            receiptNo: "1004260261",
            amount: 15000.00,
            paymentDate: "05 Feb 2023"),
        PaymentHistoryItemEntity(
            mobileNo: "9445634564",
            paymentMode: "Cash",
            receiptNo: "1004260262",
            amount: 25000.00,
            paymentDate: "05 Jan 2023")
      ]));

  PaymentHistoryEntity? getErrorState() {
    var paymentEntity = entity.paymentHistoryEntity;
    return paymentEntity?.copyWith(status: kFail);
  }

  testGoldens(
    "Payment History",
    (tester) async {
      builder
        ..addScenario(
            "Payment History Table",
            Expanded(
              child: PaymentHistoryWidget(
                paymentHistoryEntity: entity.paymentHistoryEntity,
                isOffline: false,
              ),
            ))
        ..addScenario(
            "Payment History Error",
            SizedBox(
              height: 200,
              child: PaymentHistoryWidget(
                paymentHistoryEntity: getErrorState(),
                isOffline: false,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "payment_history_widget_golden_test");
    },
  );
}

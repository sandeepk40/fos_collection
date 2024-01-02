import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_list_item_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Payment History List Item Widget Golden Test",
    (tester) async {
      builder
        ..addScenario(
            "Payment History List Item with showPrintReceipt true",
            PaymentHistoryListItemWidget(
              itemEntity: PaymentHistoryItemEntity(
                  paymentDate: "05 May 2023",
                  amount: 1000.00,
                  receiptNo: "120343",
                  paymentMode: "Cash",
                  mobileNo: "123655467547"),
              showPrintReceipt: true,
            ))
        ..addScenario(
            "Payment History List Item with showPrintReceipt false",
            PaymentHistoryListItemWidget(
              itemEntity: PaymentHistoryItemEntity(
                  paymentDate: "05 May 2023",
                  amount: 1000.00,
                  receiptNo: "120343",
                  paymentMode: "Cash",
                  mobileNo: "123655467547"),
              showPrintReceipt: false,
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "payment_history_list_item_widget_golden_test");
    },
  );
}

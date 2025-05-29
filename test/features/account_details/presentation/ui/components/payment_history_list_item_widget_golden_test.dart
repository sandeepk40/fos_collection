import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_list_item_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );
  PaymentHistoryEntity paymentHistoryEntity = PaymentHistoryEntity();
  testGoldens(
    "Payment History List Item Widget Golden Test",
    (tester) async {
      builder
        ..addScenario(
            "Payment History List Item with showPrintReceipt true",
            PaymentHistoryListItemWidget(
              itemEntity: PaymentHistoryItemEntity(
                  paymentDate: "2023-03-02 00:00:00",
                  amount: 1000.00,
                  receiptNo: "120343",
                  paymentMode: "Cash",
                  mobileNo: "123655467547"),
              showPrintReceipt: true,
              paymentHistoryEntity: paymentHistoryEntity,
              printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
              showViewReceipt: false,
              viewReceiptCallback: (paymentHistoryItemEntity) {},
            ))
        ..addScenario(
            "Payment History List Item with showPrintReceipt false",
            PaymentHistoryListItemWidget(
              itemEntity: PaymentHistoryItemEntity(
                  paymentDate: "2023-04-02 00:00:00",
                  amount: 1000.00,
                  receiptNo: "120343",
                  paymentMode: "Cash",
                  mobileNo: "123655467547"),
              showPrintReceipt: false,
              paymentHistoryEntity: paymentHistoryEntity,
              printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
              showViewReceipt: false,
              viewReceiptCallback: (paymentHistoryItemEntity) {},
            ))
        ..addScenario(
            "Payment History List Item with showPrintReceipt true and Resend Receipt true",
            PaymentHistoryListItemWidget(
              itemEntity: PaymentHistoryItemEntity(
                  paymentDate: "2023-12-02 00:00:00",
                  amount: 1000.00,
                  receiptNo: "120343",
                  paymentMode: "Cash",
                  mobileNo: "123655467547"),
              showPrintReceipt: true,
              paymentHistoryEntity: paymentHistoryEntity,
              printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
              showViewReceipt: false,
              viewReceiptCallback: (paymentHistoryItemEntity) {},
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "payment_history_list_item_widget_golden_test");
    },
  );
}

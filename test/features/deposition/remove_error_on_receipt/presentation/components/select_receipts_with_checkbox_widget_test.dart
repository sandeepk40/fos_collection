import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/presentation/ui/components/select_receipts_with_checkbox_widget.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );
  testGoldens(
    "Select Receipts with checkbox widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Receipts list",
          SelectReceiptsWithCheckBoxWidget(
            label: "Cash receipts",
            receiptsData: [
              ReceiptDataEntity(
                  receiptDate: "2024-02-19T09:41:58.468",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "001004260262",
                  branch: "JNP",
                  receiptNo: "1004260262",
                  paymentMode: "cash",
                  accountType: "FINNONE"),
            ],
            onTapSelected: (selectedValue, index) {},
            onViewReceiptClick: () {},
          ),
        );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "select_receipts_with_checkbox_widget_golden_test");
    },
  );
}

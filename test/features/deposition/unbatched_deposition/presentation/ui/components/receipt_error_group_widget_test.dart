import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/components/receipts_with_error_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Deposition Card widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Deposition Card",
            ReceiptsWithErrorWidget(
              unBatchedPaymentListEntity:
                  UnBatchedPaymentTypeEntity(receiptsWithError: {
                  DepositionChipFilterType.cash: [
                  ReceiptDataEntity(
                      receiptDate: "2023-06-19T00:00:00",
                      receiptAmount: 10000,
                      customerName: "Sharad Dusane",
                      hpaNo: "6564050",
                      branch: "JNP",
                      receiptNo: "1004260262",
                      hasError: true,
                      errorReportedDate: "2023-06-19"),
                ]
              }),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "deposition_card_widget_golden_test");
    },
  );
}

import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/components/receipts_with_error_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );
  testGoldens(
    "Receipt with Error widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Receipt with Error",
            ReceiptsWithErrorWidget(
              unBatchedPaymentListEntity: UnBatchedPaymentTypeEntity(
                totalAmount: 10000,
                totalReceipts: 1,
                paymentTypeList: [
                  ReceiptDataEntity(
                      paymentMode: "CASH",
                      accountType: "FINONE",
                      hpaNo: "1246532",
                      branch: "",
                      customerName: "Ashvinee Sasamkar",
                      receiptDate: "2023-06-19",
                      hasError: true,
                      receiptNo: "1476478387",
                      errorReportedDate: "2023-07-23",
                      receiptAmount: 10000)
                ],
                receiptsWithError: {
                  DepositionChipFilterType.cash: [
                    ReceiptDataEntity(
                        paymentMode: "CASH",
                        accountType: "FINONE",
                        hpaNo: "1246532",
                        branch: "",
                        customerName: "Ashvinee Sasamkar",
                        receiptDate: "2023-06-19",
                        hasError: true,
                        receiptNo: "1476478387",
                        errorReportedDate: "2023-07-23",
                        receiptAmount: 10000)
                  ]
                },
              ),
              onViewReceiptClick: () {},
            ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "receipt_with_error_widget_golden_test");
    },
  );
}

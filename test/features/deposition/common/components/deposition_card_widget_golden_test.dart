import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/common/components/deposition_card_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );
  testGoldens(
    "Deposition Card widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Deposition Card",
            DepositionCardWidget(
              onViewReceiptClick: () {},
              receiptDataEntity: ReceiptDataEntity(
                  receiptDate: "2024-02-19T09:41:58.468",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "6564050",
                  branch: "JNP",
                  receiptNo: "1004260262"),
            ))
        ..addScenario(
            "Deposition Card with payment mode tag",
            DepositionCardWidget(
              onViewReceiptClick: () {},
              isTag: true,
              tagType: TagType.paymentMode,
              receiptDataEntity: ReceiptDataEntity(
                  receiptDate: "2024-02-19T09:41:58.468",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "6564050",
                  branch: "JNP",
                  paymentMode: "Cash",
                  receiptNo: "1004260262"),
            ))
        ..addScenario(
            "Deposition Card with PENDING status tag",
            DepositionCardWidget(
              onViewReceiptClick: () {},
              isTag: true,
              tagType: TagType.status,
              tagColor: Color(0xffFFD6DE),
              receiptDataEntity: ReceiptDataEntity(
                  receiptDate: "2024-02-19T09:41:58.468",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "6564050",
                  branch: "JNP",
                  paymentMode: "Cash",
                  receiptNo: "1004260262",
                  status: "PENDING"),
            ))
        ..addScenario(
            "Deposition Card with COMPLETED status tag",
            DepositionCardWidget(
              onViewReceiptClick: () {},
              isTag: true,
              tagType: TagType.status,
              tagColor: Color(0xffBFF8D6),
              receiptDataEntity: ReceiptDataEntity(
                  receiptDate: "22024-02-19T09:41:58.468",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "6564050",
                  branch: "JNP",
                  paymentMode: "Cash",
                  receiptNo: "1004260262",
                  status: "COMPLETED"),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "deposition_card_widget_golden_test");
    },
  );
}

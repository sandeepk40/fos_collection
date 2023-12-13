import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/domain/entities/deposition_unbatched_payment_entity.dart";
import "package:fos_collection/features/deposition/presentation/ui/components/deposition_screen_card_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Deposition Screen Card widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Deposition Screen Card",
            DepositionScreenCardWidget(
              receiptDataEntity: ReceiptDataEntity(
                  receiptDate: "19 Jun 2023",
                  receiptAmount: 10000,
                  customerName: "Sharad Dusane",
                  hpaNo: "6564050",
                  branch: "JNP",
                  receiptNo: "1004260262"),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "deposition_screen_card_widget_golden_test");
    },
  );
}

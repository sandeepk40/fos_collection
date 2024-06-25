import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/components/confirm_button_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  testGoldens(
    "Confirm Button widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Confirm Button",
            Row(
              children: [
                Container(
                  height: 100,
                  child: ConfirmButtonWidget(
                    onConfirmClick: () {},
                    totalReceiptsAmount: 15000,
                    totalReceipts: 2,
                  ),
                ),
              ],
            ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "confirm_button_widget_golden_test");
    },
  );
}

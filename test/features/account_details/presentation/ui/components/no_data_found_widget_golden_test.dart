import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "No data found widget Golden Test",
    (tester) async {
      builder.addScenario(
        "No data found widget",
        const NoDataFoundWidget(),
      );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "no_data_found_widget_golden_test");
    },
  );
}

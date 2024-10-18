import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/app_inaccessible_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5);
    },
  );

  testGoldens(
    "App Inaccessible Screen",
    (tester) async {
      builder
        ..addScenario("App Inaccessible Popup",
            SizedBox(height: 500, child: AppInaccessibleScreen()));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "app_inaccessible_screen_golden");
    },
  );
}

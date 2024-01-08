import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Home Performance Header",
        (tester) async {
      builder
        ..addScenario(
          "Home Performance Header",
          Container(
            width: 450,
            height: 200,
            child:HomePerformanceHeader(
              incentive: '₹ 10,000',
              collectionEfficiency: 2.0,
              cdEfficiency: 2.0,
              forwardFlow: 2.0,
              mobValue: 2.0,
            )
        )
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_performance_golden");
    },
  );
}

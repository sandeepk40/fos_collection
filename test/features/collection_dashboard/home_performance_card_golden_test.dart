import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Home Performance Header Card",
        (tester) async {
      builder
        ..addScenario(
            "Home Performance Header Card",
            Container(
                width: 450,
                height: 200,
                child:HomePerformanceCard()
            )
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "home_performance_card_golden");
    },
  );
}

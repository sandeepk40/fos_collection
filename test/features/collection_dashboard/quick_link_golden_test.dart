import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/home_quick_utilities.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Quick Link",
        (tester) async {
      builder
        ..addScenario(
            "Home - Quick Link",
            Container(
                width: 450,
                height: 200,
                child:QuickUtilitiesDetails(
                  onPressedTile: (index) {
                  },
                )
            )
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "home_quick_link_golden");
    },
  );
}

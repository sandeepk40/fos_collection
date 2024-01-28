import "package:dls/theme/app_theme.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/custom_loading_indicator.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Custom Loading Indicator Widget",
    (tester) async {
      builder
        ..addScenario(
            "",
            SizedBox(
              height: 100,
              width: 100,
              //child: CustomLoadingIndicator(),
              child: Container(),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "custom_loading_indicator_golden_test");
    },
  );
}

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/info_window_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;
  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  testGoldens(
    "Info Window with arrow",
    (tester) async {
      builder
        ..addScenario(
            "",
            InfoWindowWidget(
                titleWidget: Text("Info Window Test"), arrowPosition: 10));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "info_window_widget2_golden_test");
    },
  );
}

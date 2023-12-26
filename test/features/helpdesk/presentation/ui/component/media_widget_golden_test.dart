import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/component/media_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );
  var fileList = [];

  testGoldens(
    "Media Widget Test",
    (tester) async {
      builder
        ..addScenario(
            "List of media widget",
            Expanded(
              child: MediaWidget(onDeleted: (p0, p1) => {}, []),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "payment_history_widget_golden_test");
    },
  );
}

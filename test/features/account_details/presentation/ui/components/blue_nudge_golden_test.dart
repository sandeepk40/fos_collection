import 'package:dls/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Blue Nudge Golden Test",
    (tester) async {
      builder.addScenario(
          "Blue Nudge",
          SizedBox(
              height: 50,
              width: 340,
              child: const BlueNudge(description: 'Sample1')));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "blue_nudge_golden_test");
    },
  );
}

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  void onTap() {}

  testGoldens(
    "Blue Nudge Golden Test",
    (tester) async {
      builder
        ..addScenario(
            "Blue Nudge",
            const SizedBox(
                height: 50,
                width: 340,
                child: BlueNudge(
                  description: "Sample1",
                  linkText: "",
                )))
        ..addScenario(
            "Blue Nudge with non empty link",
            SizedBox(
                height: 64,
                width: 200,
                child: BlueNudge(
                  description: "Sample1",
                  linkText: "link sample Text",
                  onTap: onTap,
                )));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "blue_nudge_golden_test");
    },
  );
}

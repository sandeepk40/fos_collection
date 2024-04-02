import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/custom_button.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Custom Button Widget",
    (tester) async {
      builder
        ..addScenario(
          "",
          CustomButton(
            label: "custom button",
            style: TextStyle(
              color: Colors.red,
              fontSize: 15,
            ),
            onPressed: () {},
          ),
        )
        ..addScenario(
          "",
          CustomButton(
            label: "custom button",
            borderColor: Colors.red,
            backgroundColor: Colors.lightBlue,
            style: TextStyle(
              color: Colors.black,
              fontSize: 15,
            ),
            onPressed: () {},
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "custom_button_golden_test");
    },
  );
}

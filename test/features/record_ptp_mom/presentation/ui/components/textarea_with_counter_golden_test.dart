import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/textarea_with_character_count.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Text Area Widget Component",
        (tester) async {
      builder
        ..addScenario(
          "Text Area with character count",
          TextAreaWithCharacterCountWidget(
            maxLines: 5,
            maxLength: 100,
            textEditingController: TextEditingController(),
          )
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "record_ptp_textarea_counter_golden_test");
    },
  );
}

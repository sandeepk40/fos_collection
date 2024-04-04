import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/bottom_sheet_dropdown_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Bottom Sheet Drop Down Widget",
    (tester) async {
      builder
        ..addScenario(
          "",
          BottomSheetDropDownWidget(
            hintText: "Text",
            openBottomSheet: () {},
          ),
        )
        ..addScenario(
          "",
          BottomSheetDropDownWidget(
            hintText: "Text",
            isMandatoryField: true,
            openBottomSheet: () {},
          ),
        )
        ..addScenario(
          "",
          BottomSheetDropDownWidget(
            hintText: "Text",
            isMandatoryField: true,
            hasError: true,
            openBottomSheet: () {},
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bottom_sheet_drop_down_golden_test");
    },
  );
}

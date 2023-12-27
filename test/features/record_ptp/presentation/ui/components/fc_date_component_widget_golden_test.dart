import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_date_component_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Date Component",
    (tester) async {
      builder
        ..addScenario(
          "",
          FcDateComponentWidget(
            dateOption: [
              DateTime(2023, 11, 23),
              DateTime(2023, 11, 24),
              DateTime(2023, 11, 25),
              DateTime(2023, 11, 26),
              DateTime(2023, 11, 27),
              DateTime(2023, 11, 28),
              DateTime(2023, 11, 29),
              DateTime(2023, 11, 30)
            ],
            title: kSelectPTPDate,
            onSelected: (value) {},
          ),
        )
        ..addScenario(
          "",
          FcDateComponentWidget(
              dateOption: [
                DateTime(2023, 11, 23),
                DateTime(2023, 11, 24),
                DateTime(2023, 11, 25),
                DateTime(2023, 11, 26),
                DateTime(2023, 11, 27),
                DateTime(2023, 11, 28),
                DateTime(2023, 11, 29),
                DateTime(2023, 11, 30)
              ],
              title: kSelectFollowUpDate,
              selectedDate: DateTime.now(),
              onSelected: (value) {}),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "fc_date_component_golden_test");
    },
  );
}

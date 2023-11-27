import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_date_component_widget.dart";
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
            title: kSelectPTPDate,
            numberOfNextCalenderDays: 8,
          ),
        )
        ..addScenario(
          "",
          FcDateComponentWidget(
            title: kSelectFollowUpDate,
            selectedDate: DateTime.now(),
            numberOfNextCalenderDays: 8,
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "fc_date_component_golden_test");
    },
  );

  testGoldens(
    "Record PTP Date Component States",
    (tester) async {
      builder
        ..addScenario(
          "Date Component Selected State",
          DateComponentCircleWidget(
            dateTime: DateTime.now(),
            isSelected: true,
          ),
        )
        ..addScenario(
          "Date Component Not Selected State",
          DateComponentCircleWidget(
            dateTime: DateTime.now(),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "fc_date_component_states_golden_test");
    },
  );
}

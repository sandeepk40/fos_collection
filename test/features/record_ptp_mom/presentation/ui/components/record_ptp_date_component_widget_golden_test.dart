import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/record_ptp_date_component_widget.dart";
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
          RecordPtpDateComponentWidget(
            numberOfNextCalenderDays: 8,
          ),
        )
        ..addScenario(
          "",
          RecordPtpDateComponentWidget(
            selectedIndex: 0,
            numberOfNextCalenderDays: 8,
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "record_ptp_date_component_golden_test");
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
      await screenMatchesGolden(
          tester, "record_ptp_date_component_states_golden_test");
    },
  );

  testGoldens("Record PTP Date Component On Tap", (tester) async {
    bool isSelected = false;
    final builder = DeviceBuilder()
      ..overrideDevicesForAllScenarios(devices: [
        Device.iphone11,
      ])
      ..addScenario(
        widget: InkWell(
          key: ValueKey("on_tap"),
          onTap: () {
            isSelected = true;
          },
          child: DateComponentCircleWidget(
            dateTime: DateTime.now(),
            isSelected: isSelected,
          ),
        ),
        onCreate: (scenarioWidgetKey) async {
          final finder = find.descendant(
            of: find.byKey(scenarioWidgetKey),
            matching: find.byKey(const Key("on_tap")),
          );
          expect(finder, findsOneWidget);
          await tester.tap(finder);
          await tester.pump();
        },
      );
    await tester.pumpDeviceBuilder(builder);
    await screenMatchesGolden(
        tester, "record_ptp_date_component_on_tap_golden_test");
  });
}

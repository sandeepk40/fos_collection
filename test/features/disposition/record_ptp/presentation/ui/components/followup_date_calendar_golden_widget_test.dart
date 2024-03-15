import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/followup_date_calendar_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP FollowUp Calender Date Widget",
    (tester) async {
      builder
        ..addScenario(
          "FollowUp Calender Date Widget",
          FollowUpDateCalenderWidget(
            calenderDate: "2024-03-15",
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "follow_up_date_golden_widget");
    },
  );
}
